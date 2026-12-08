#!/usr/bin/env node
// Plans, packs and publishes the workspaces of this repository on npm.
//
//   node ./publish.mjs plan            list the workspaces to release (written to `$GITHUB_OUTPUT`)
//   node ./publish.mjs pack <dir>      pack the planned workspaces into <dir> (no npm credentials needed)
//   node ./publish.mjs publish <dir>   publish every tarball found in <dir> (`--dry-run` supported)
//
// Every command is safe to run again: a version that is already on npm is skipped, and a version
// is only published once its release tag exists. The list of workspaces comes from the state of the
// repository (versions, tags, npm registry), not from the outputs of release-please, which contain
// release notes built from commit subjects. Nothing is ever passed through a shell here.
import { execFile as execFileCallback, spawn } from 'node:child_process';
import { appendFile, mkdir, readdir, readFile } from 'node:fs/promises';
import { join } from 'node:path';
import { promisify } from 'node:util';

const execFile = promisify(execFileCallback);

const REGISTRY = 'https://registry.npmjs.org';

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

// Only accept workspaces declared in `release-please-config.json`.
function assertKnownWorkspace(workspace) {
  if (!Object.hasOwn(config.packages, workspace)) {
    throw new Error(`Unknown workspace: ${workspace}`);
  }
}

async function readWorkspacePackageJson(workspace) {
  const path = new URL(`./${workspace}/package.json`, import.meta.url);
  return JSON.parse(await readFile(path, 'utf-8'));
}

// The tag created by release-please for a release, e.g. `lsp7-contracts-v0.19.1`.
function releaseTag(workspace, version) {
  return `${config.packages[workspace].component}-v${version}`;
}

async function fetchRemoteTags() {
  const { stdout } = await execFile('git', ['ls-remote', '--tags', '--refs', 'origin'], {
    maxBuffer: 16 * 1024 * 1024,
  });
  return new Set(stdout.split('\n').map((line) => line.split('refs/tags/')[1]));
}

async function isOnNpm(name, version) {
  const response = await fetch(`${REGISTRY}/${name}/${version}`);
  if (response.status === 200) return true;
  if (response.status === 404) return false;
  // Never guess on a registry error: fail, so that the run can be retried.
  throw new Error(`Unexpected response from npm for ${name}@${version}: ${response.status}`);
}

/**
 * - on `push`: the workspaces whose current version has no release tag yet, meaning the release
 *   pull request was just merged and release-please is about to create the tags and releases.
 * - on `workflow_dispatch`: the workspaces listed in `REQUESTED_PACKAGES`, to retry a publication
 *   that failed. Their release tag must already exist.
 *
 * Versions that are already on npm are left out in both cases.
 */
async function plan() {
  const isRetry = process.env.GITHUB_EVENT_NAME === 'workflow_dispatch';
  const requested = (process.env.REQUESTED_PACKAGES ?? '').split(/[\s,]+/).filter(Boolean);
  if (isRetry && requested.length === 0) throw new Error('No package was requested');

  const tags = await fetchRemoteTags();
  const planned = [];

  for (const workspace of isRetry ? requested : Object.keys(config.packages)) {
    assertKnownWorkspace(workspace);

    const { name, version } = await readWorkspacePackageJson(workspace);
    const isTagged = tags.has(releaseTag(workspace, version));

    if (isRetry && !isTagged) {
      throw new Error(`${name}@${version} has no release tag ${releaseTag(workspace, version)}`);
    }
    if (!isRetry && isTagged) continue;

    if (await isOnNpm(name, version)) {
      console.log(`- ${name}@${version} is already on npm, skipping`);
      continue;
    }

    console.log(`+ ${name}@${version}`);
    planned.push(workspace);
  }

  if (process.env.GITHUB_OUTPUT) {
    await appendFile(process.env.GITHUB_OUTPUT, `packages=${JSON.stringify(planned)}\n`);
  }
}

async function pack(dir) {
  const workspaces = JSON.parse(process.env.RELEASE_PACKAGES ?? '');
  workspaces.forEach(assertKnownWorkspace);

  await mkdir(dir, { recursive: true });

  for (const workspace of workspaces) {
    await run('npm', ['pack', `--workspace=./${workspace}`, `--pack-destination=${dir}`]);
  }
}

async function readTarballPackageJson(tarball) {
  const { stdout } = await execFile('tar', ['-xOzf', tarball, 'package/package.json']);
  return JSON.parse(stdout);
}

async function publish(dir, { dryRun }) {
  const tarballs = (await readdir(dir)).filter((file) => file.endsWith('.tgz')).sort();
  if (tarballs.length === 0) throw new Error(`No tarballs found in ${dir}`);

  const tags = await fetchRemoteTags();
  const failures = [];

  // Each package is handled on its own: a failure does not prevent the next ones from being
  // published, and running the command again only publishes what is still missing.
  for (const file of tarballs) {
    try {
      const tarball = join(dir, file);
      const { name, version } = await readTarballPackageJson(tarball);

      const workspace = Object.keys(config.packages).find(
        (key) => config.packages[key]['package-name'] === name,
      );
      if (!workspace) throw new Error(`${name} is not a package of this repository`);

      if (await isOnNpm(name, version)) {
        console.log(`- ${name}@${version} is already on npm, skipping`);
        continue;
      }

      // npm only ever receives versions that have been released (tag + GitHub release).
      if (!tags.has(releaseTag(workspace, version))) {
        throw new Error(`${name}@${version} has no release tag ${releaseTag(workspace, version)}`);
      }

      const distTag = version.includes('-rc') ? 'rc' : 'latest';
      const args = ['publish', tarball, '--tag', distTag, '--access', 'public'];
      // Publishing a tarball never runs lifecycle scripts; `--ignore-scripts` makes that explicit.
      args.push('--ignore-scripts');
      if (dryRun) args.push('--dry-run');

      await run('npm', args);
      console.log(`+ ${name}@${version} published with tag "${distTag}"`);
    } catch (error) {
      console.error(`x ${file}: ${error.message}`);
      failures.push(file);
    }
  }

  if (failures.length > 0) {
    throw new Error(`${failures.length} package(s) not published: ${failures.join(', ')}`);
  }
}

const args = process.argv.slice(2);
const dryRun = args.includes('--dry-run');
const [command, dir] = args.filter((arg) => arg !== '--dry-run');

try {
  if (command === 'plan') {
    await plan();
  } else if (command === 'pack' && dir) {
    await pack(dir);
  } else if (command === 'publish' && dir) {
    await publish(dir, { dryRun });
  } else {
    throw new Error('Usage: node ./publish.mjs <plan | pack <dir> | publish <dir> [--dry-run]>');
  }
} catch (error) {
  console.error(error.message);
  process.exit(1);
}
