'use strict';
const fs = require('fs');
const path = require('path');

const SKIP_DIRS = new Set(['.git', 'node_modules', 'dist', 'build', 'out', '.next', 'coverage', 'OLD_АРХИВ', '.venv', 'venv']);
const CODE_EXT = /\.(js|ts|jsx|tsx|mjs|cjs|py|rb|go|rs|java|kt|php|cs|sh|ps1|yaml|yml|json|toml|ini|conf)$/i;
const SECRET_PATTERNS = [
  { label: 'OpenAI / API Secret', re: /\bsk-(?:proj-|live-|test-)?[A-Za-z0-9_\-]{20,}\b/g },
  { label: 'Google / Gemini API Key', re: /\bAIza[0-9A-Za-z_\-]{31,}\b/g },
  { label: 'GitHub PAT', re: /\bgh[pousr]_[A-Za-z0-9]{30,}\b/g },
  { label: 'AWS Access Key', re: /\bAKIA[0-9A-Z]{16}\b/g },
  { label: 'Slack Token', re: /\bxox[baprs]-[0-9A-Za-z\-]{20,}\b/g },
  { label: 'Database URI Password', re: /\b(?:postgres|postgresql|mysql|mongodb(?:\+srv)?|redis):\/\/[^:\s/]+:[^@\s]+@[^\s"']+/gi }
];

function redact(val) {
  const s = String(val);
  if (s.length <= 8) return '••••••••';
  return s.slice(0, 4) + '••••' + s.slice(-3);
}

function scanWorkspace(rootDir) {
  const root = path.resolve(rootDir || process.cwd());
  const findings = [];
  const envFiles = [];
  const ignoreContent = ['gitignore', 'claudeignore', 'cursorignore', 'aiexclude'].map(n => {
    const p = path.join(root, '.' + n);
    return fs.existsSync(p) ? fs.readFileSync(p, 'utf8') : '';
  }).join('\n');

  function walk(dir, depth) {
    if (depth > 6 || findings.length > 100) return;
    let entries = [];
    try { entries = fs.readdirSync(dir, { withFileTypes: true }); } catch { return; }
    for (const ent of entries) {
      if (SKIP_DIRS.has(ent.name)) continue;
      const full = path.join(dir, ent.name);
      const rel = path.relative(root, full).replace(/\\/g, '/');
      if (ent.isDirectory()) { walk(full, depth + 1); continue; }
      if (/^\.env(\.|$)/i.test(ent.name) && !/\.(example|sample|template)$/i.test(ent.name)) {
        const shielded = ignoreContent.includes('.env');
        envFiles.push({ file: rel, shielded });
        continue;
      }
      if (!CODE_EXT.test(ent.name)) continue;
      let stat;
      try { stat = fs.statSync(full); } catch { continue; }
      if (stat.size > 512 * 1024) continue;
      let txt = '';
      try { txt = fs.readFileSync(full, 'utf8'); } catch { continue; }
      const lines = txt.split(/\r?\n/);
      for (let i = 0; i < lines.length; i++) {
        for (const pat of SECRET_PATTERNS) {
          pat.re.lastIndex = 0;
          const m = pat.re.exec(lines[i]);
          if (m) findings.push({ file: rel, line: i + 1, type: pat.label, preview: redact(m[0]) });
        }
      }
    }
  }
  walk(root, 0);
  return { root, envFiles, findings };
}

function protectIgnoreFiles(rootDir, targets) {
  const root = path.resolve(rootDir || process.cwd());
  const files = targets && targets.length ? targets : ['.gitignore', '.claudeignore', '.cursorignore', '.aiexclude'];
  const rules = ['.env', '.env.*', '!.env.example', '!.env.sample', '*.pem', '*.key'];
  const updated = [];
  for (const name of files) {
    const p = path.join(root, name);
    let cur = fs.existsSync(p) ? fs.readFileSync(p, 'utf8') : '';
    const missing = rules.filter(r => !cur.split(/\r?\n/).some(l => l.trim() === r));
    if (missing.length > 0) {
      const prefix = cur.length > 0 && !cur.endsWith('\n') ? '\n' : '';
      const header = cur.includes('# Env Shield') ? '' : '# Env Shield (secret leak protection)\n';
      fs.writeFileSync(p, cur + prefix + header + missing.join('\n') + '\n', 'utf8');
      updated.push(name);
    }
  }
  return { root, updated, totalChecked: files.length };
}

function generateEnvExample(rootDir) {
  const root = path.resolve(rootDir || process.cwd());
  const src = path.join(root, '.env');
  if (!fs.existsSync(src)) return { created: false, reason: 'No .env file found in ' + root };
  const raw = fs.readFileSync(src, 'utf8');
  let keysCount = 0;
  const outLines = raw.split(/\r?\n/).map(line => {
    const trimmed = line.trim();
    if (!trimmed || trimmed.startsWith('#')) return line;
    const eq = line.indexOf('=');
    if (eq < 0) return line;
    keysCount++;
    const key = line.slice(0, eq).trim();
    const val = line.slice(eq + 1).trim();
    if (/^(true|false|development|production|test|\d{2,5})$/i.test(val) && /PORT|NODE_ENV|DEBUG|HOST/i.test(key)) {
      return key + '=' + val;
    }
    return key + '=';
  });
  const dst = path.join(root, '.env.example');
  fs.writeFileSync(dst, outLines.join('\n'), 'utf8');
  return { created: true, path: dst, keysCount };
}

module.exports = { scanWorkspace, protectIgnoreFiles, generateEnvExample };
