#!/usr/bin/env node
import { spawn } from 'node:child_process';
import { readFile } from 'node:fs/promises';

// Both scripts are needed to deploy a package. Packages without them
// (e.g. the umbrella `lsp-smart-contracts` package or interface-only packages)
// have nothing to deploy and are skipped.
const REQUIRED_SCRIPTS = ['verify-balance', 'deploy:base'];

function run(cmd) {
  return new Promise((resolve, reject) => {
    const child = spawn(cmd, { shell: true, stdio: 'inherit' });
    child.on('error', reject);
    child.on('exit', (code) => {
      code === 0
        ? resolve()
        : reject(new Error(`Command failed (exit ${code}): ${cmd}`));
    });
  });
}

const outputs = JSON.parse(await readFile(process.argv[2], 'utf-8'));
const network = process.argv[3];
for (const key in outputs) {
  const value = outputs[key];
  const match = key.match(/^(.*\/.*)--release_created$/);

  if (!match || !value) continue;

  const workspace = match[1];

  const { scripts = {} } = JSON.parse(
    await readFile(`./${workspace}/package.json`, 'utf-8'),
  );
  const missing = REQUIRED_SCRIPTS.filter((script) => !(script in scripts));
  if (missing.length > 0) {
    console.log(
      `Skipping ${workspace} on ${network}: no ${missing.join(' / ')} script`,
    );
    continue;
  }

  await run(
    `npm run verify-balance --workspace=./${workspace} -- --network ${network}`,
  );
  await run(
    `npm run deploy:base --workspace=./${workspace} -- --network ${network}`,
  );
}
