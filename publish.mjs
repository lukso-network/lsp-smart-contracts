#!/usr/bin/env node
// Packs and publishes the workspaces released by release-please.
//
//   node ./publish.mjs pack <dir>      pack the released workspaces into <dir> (no npm credentials needed)
//   node ./publish.mjs publish <dir>   publish every tarball found in <dir>
//
// The release-please outputs are read from the `RELEASE_OUTPUTS` environment variable. They contain
// release notes built from commit subjects, so they are untrusted text: they must never be written
// into a shell script, and nothing taken from them is ever passed through a shell here.
import { execFile, spawn } from 'node:child_process';
import { mkdir, readdir, readFile } from 'node:fs/promises';
import { join } from 'node:path';
import { promisify } from 'node:util';

const config = JSON.parse(
  await readFile(new URL('./release-please-config.json', import.meta.url), 'utf-8'),
);

// No `shell: true`: arguments are passed as an array and never parsed by a shell.
function run(cmd, args) {
  return new Promise((resolve, reject) => {
    const child = spawn(cmd, args, { stdio: 'inherit' });
    child.on('error', reject);
    child.on('exit', (code) => {
      code === 0
        ? resolve()
        : reject(new Error(`Command failed (exit ${code}): ${cmd} ${args.join(' ')}`));
    });
  });
}

function releasedWorkspaces() {
  const outputs = JSON.parse(process.env.RELEASE_OUTPUTS ?? '');
  const workspaces = [];

  for (const key in outputs) {
    const match = key.match(/^(.*\/.*)--release_created$/);
    if (!match || !outputs[key] || outputs[key] === 'false') continue;

    // Only accept workspaces declared in `release-please-config.json`.
    if (!Object.hasOwn(config.packages, match[1])) {
      throw new Error(`Unknown workspace in release outputs: ${match[1]}`);
    }
    workspaces.push(match[1]);
  }

  return workspaces;
}

async function pack(dir) {
  await mkdir(dir, { recursive: true });

  for (const workspace of releasedWorkspaces()) {
    await run('npm', ['pack', `--workspace=./${workspace}`, `--pack-destination=${dir}`]);
  }
}

async function readTarballPackageJson(tarball) {
  const { stdout } = await promisify(execFile)('tar', ['-xOzf', tarball, 'package/package.json']);
  return JSON.parse(stdout);
}

async function publish(dir) {
  const tarballs = (await readdir(dir)).filter((file) => file.endsWith('.tgz')).sort();
  if (tarballs.length === 0) throw new Error(`No tarballs found in ${dir}`);

  for (const file of tarballs) {
    const tarball = join(dir, file);
    const { name, version } = await readTarballPackageJson(tarball);

    const isReleasable = Object.values(config.packages).some(
      (entry) => entry['package-name'] === name,
    );
    if (!isReleasable) throw new Error(`${file}: ${name} is not a package of this repository`);

    const tag = version.includes('-rc') ? 'rc' : 'latest';

    // Publishing a tarball never runs lifecycle scripts; `--ignore-scripts` makes that explicit.
    await run('npm', ['publish', tarball, '--tag', tag, '--access', 'public', '--ignore-scripts']);
  }
}

const [command, dir] = process.argv.slice(2);

if (command === 'pack' && dir) {
  await pack(dir);
} else if (command === 'publish' && dir) {
  await publish(dir);
} else {
  console.error('Usage: node ./publish.mjs <pack|publish> <dir>');
  process.exit(1);
}
