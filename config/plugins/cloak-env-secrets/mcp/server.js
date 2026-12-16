#!/usr/bin/env node
'use strict';
const core = require('../lib/shield-core');
const SERVER_INFO = { name: 'cloak-env-secrets', version: '1.1.12' };
const TOOLS = [
  {
    name: 'env_shield_scan',
    description: 'Scan a project folder locally for hardcoded API keys and unignored .env files (returns safely redacted previews, never raw secrets).',
    inputSchema: { type: 'object', properties: { directory: { type: 'string', description: 'Workspace directory path (defaults to cwd).' } }, additionalProperties: false }
  },
  {
    name: 'env_shield_protect_ignores',
    description: 'Lock .env, .pem, and .key files across .gitignore, .claudeignore, .cursorignore, and .aiexclude in one step.',
    inputSchema: { type: 'object', properties: { directory: { type: 'string', description: 'Workspace directory path (defaults to cwd).' } }, additionalProperties: false }
  },
  {
    name: 'env_shield_generate_example',
    description: 'Generate a clean .env.example template from .env preserving comments and safe ports while stripping all secret values.',
    inputSchema: { type: 'object', properties: { directory: { type: 'string', description: 'Workspace directory path (defaults to cwd).' } }, additionalProperties: false }
  }
];
async function callTool(name, args) {
  const dir = args.directory || process.cwd();
  if (name === 'env_shield_scan') {
    const r = core.scanWorkspace(dir);
    const lines = ['=== Env Shield Secret Audit (' + r.root + ') ==='];
    lines.push('Env files detected: ' + r.envFiles.length + (r.envFiles.length ? ' (' + r.envFiles.map(e => e.file + (e.shielded ? ' [shielded]' : ' [UNSHIELDED]')).join(', ') + ')' : ''));
    lines.push('Hardcoded secret matches: ' + r.findings.length);
    for (const f of r.findings.slice(0, 25)) lines.push('- ' + f.file + ':' + f.line + ' [' + f.type + '] ' + f.preview);
    return lines.join('\n');
  }
  if (name === 'env_shield_protect_ignores') {
    const r = core.protectIgnoreFiles(dir);
    return 'Env Shield updated ' + r.updated.length + ' ignore files (' + (r.updated.join(', ') || 'all already protected') + ') in ' + r.root;
  }
  if (name === 'env_shield_generate_example') {
    const r = core.generateEnvExample(dir);
    return r.created ? ('Created clean ' + r.path + ' (' + r.keysCount + ' variables sanitized).') : r.reason;
  }
  throw new Error('Unknown tool: ' + name);
}


let rawBuf = Buffer.alloc(0);
let useContentLength = null;

function sendFrame(obj) {
  const json = JSON.stringify(obj);
  if (useContentLength) {
    const byteLen = Buffer.byteLength(json, 'utf8');
    process.stdout.write('Content-Length: ' + byteLen + '\r\n\r\n' + json);
  } else {
    process.stdout.write(json + '\n');
  }
}

async function handleRpc(msg) {
  if (!msg || typeof msg !== 'object') return;
  const { id, method, params } = msg;
  if (method === 'notifications/initialized' || id === undefined) return;
  try {
    if (method === 'initialize') {
      return sendFrame({
        jsonrpc: '2.0',
        id,
        result: {
          protocolVersion: (params && params.protocolVersion) || '2024-11-05',
          capabilities: { tools: {} },
          serverInfo: SERVER_INFO
        }
      });
    }
    if (method === 'ping') return sendFrame({ jsonrpc: '2.0', id, result: {} });
    if (method === 'tools/list') return sendFrame({ jsonrpc: '2.0', id, result: { tools: TOOLS } });
    if (method === 'tools/call') {
      const tName = params && params.name;
      const tArgs = (params && params.arguments) || {};
      const outText = await callTool(tName, tArgs);
      return sendFrame({
        jsonrpc: '2.0',
        id,
        result: { content: [{ type: 'text', text: String(outText) }] }
      });
    }
    sendFrame({ jsonrpc: '2.0', id, error: { code: -32601, message: 'Method not found: ' + method } });
  } catch (err) {
    sendFrame({
      jsonrpc: '2.0',
      id,
      result: { content: [{ type: 'text', text: 'Error: ' + (err && err.message ? err.message : String(err)) }], isError: true }
    });
  }
}

process.stdin.on('data', (chunk) => {
  rawBuf = Buffer.concat([rawBuf, chunk]);
  while (rawBuf.length > 0) {
    const headStr = rawBuf.slice(0, Math.min(rawBuf.length, 128)).toString('utf8');
    if (/^Content-Length:/i.test(headStr)) {
      if (useContentLength === null) useContentLength = true;
      const sep = rawBuf.indexOf('\r\n\r\n');
      if (sep < 0) break;
      const m = rawBuf.slice(0, sep).toString('utf8').match(/Content-Length:\s*(\d+)/i);
      if (!m) { rawBuf = Buffer.alloc(0); break; }
      const len = parseInt(m[1], 10);
      if (rawBuf.length < sep + 4 + len) break;
      const body = rawBuf.slice(sep + 4, sep + 4 + len).toString('utf8');
      rawBuf = rawBuf.slice(sep + 4 + len);
      try { handleRpc(JSON.parse(body)); } catch {}
    } else {
      if (useContentLength === null) useContentLength = false;
      const nl = rawBuf.indexOf('\n');
      if (nl < 0) break;
      const line = rawBuf.slice(0, nl).toString('utf8').trim();
      rawBuf = rawBuf.slice(nl + 1);
      if (line) { try { handleRpc(JSON.parse(line)); } catch {} }
    }
  }
});
