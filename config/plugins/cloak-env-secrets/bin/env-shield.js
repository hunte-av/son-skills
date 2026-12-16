#!/usr/bin/env node
'use strict';
const core = require('../lib/shield-core');
const cmd = process.argv[2] || 'scan';
const dir = process.argv[3] || process.cwd();
if (cmd === 'protect') {
  console.log(JSON.stringify(core.protectIgnoreFiles(dir), null, 2));
} else if (cmd === 'example') {
  console.log(JSON.stringify(core.generateEnvExample(dir), null, 2));
} else {
  console.log(JSON.stringify(core.scanWorkspace(dir), null, 2));
}
