#!/usr/bin/env node
// Plans, packs and publishes the workspaces of this repository on npm.
//
//   node ./publish.mjs plan            list the workspaces to release (written to `$GITHUB_OUTPUT`)
//   node ./publish.mjs pack <dir>      pack the planned workspaces into <dir> (no npm credentials needed)
//   node ./publish.mjs publish <dir>   publish every tarball found in <dir> (`--dry-run` supported)
//
// Every command is safe to run again: a version that is already on npm is skipped, and a version
// is only published once its release tag exists and points to the commit the tarball was built from
// (`BUILD_COMMIT`). The list of workspaces comes from the state of the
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

// Maps each tag of the remote to the commit it points to.
async function fetchRemoteTags() {
  const { stdout } = await execFile('git', ['ls-remote', '--tags', 'origin'], {
    maxBuffer: 16 * 1024 * 1024,
  });

  const tags = new Map();
  for (const line of stdout.split('\n').filter(Boolean)) {
    const [sha, ref] = line.split('\t');
    const tag = ref.replace('refs/tags/', '');
    // An annotated tag is listed twice: the tag object, then `<tag>^{}` with the commit.
    if (tag.endsWith('^{}')) tags.set(tag.slice(0, -3), sha);
    else if (!tags.has(tag)) tags.set(tag, sha);
  }
  return tags;
}

async function isOnNpm(name, version) {
  const response = await fetch(`${REGISTRY}/${name}/${version}`);
  if (response.status === 200) return true;
  if (response.status === 404) return false;
  // Never guess on a registry error: fail, so that the run can be retried.
  throw new Error(`Unexpected response from npm for ${name}@${version}: ${response.status}`);
}

// The version a dist-tag (`latest`, `rc`) of a package currently points to, if any.
async function fetchDistTagVersion(name, distTag) {
  const response = await fetch(`${REGISTRY}/${name}`, {
    // abbreviated metadata: enough to read the dist-tags
    headers: { accept: 'application/vnd.npm.install-v1+json' },
  });
  if (response.status === 404) return undefined; // first publication of the package
  if (response.status !== 200) {
    throw new Error(`Unexpected response from npm for ${name}: ${response.status}`);
  }
  return (await response.json())['dist-tags']?.[distTag];
}

// Compares two versions (`1.2.3`, `1.2.3-rc.4`) following semver precedence.
function compareVersions(a, b) {
  const parse = (version) => {
    const [core, ...prerelease] = version.split('+')[0].split('-');
    return { core: core.split('.').map(Number), prerelease: prerelease.join('-') };
  };
  const [left, right] = [parse(a), parse(b)];

  for (let i = 0; i < 3; i++) {
    if (left.core[i] !== right.core[i]) return left.core[i] < right.core[i] ? -1 : 1;
  }
  // A version without pre-release is higher than the same version with one.
  if (left.prerelease === right.prerelease) return 0;
  if (!left.prerelease) return 1;
  if (!right.prerelease) return -1;

  const [leftIds, rightIds] = [left.prerelease.split('.'), right.prerelease.split('.')];
  for (let i = 0; i < Math.max(leftIds.length, rightIds.length); i++) {
    if (leftIds[i] === rightIds[i]) continue;
    if (leftIds[i] === undefined) return -1;
    if (rightIds[i] === undefined) return 1;
    const [leftIsNumber, rightIsNumber] = [/^\d+$/.test(leftIds[i]), /^\d+$/.test(rightIds[i])];
    if (leftIsNumber && rightIsNumber) return Number(leftIds[i]) < Number(rightIds[i]) ? -1 : 1;
    if (leftIsNumber !== rightIsNumber) return leftIsNumber ? -1 : 1;
    return leftIds[i] < rightIds[i] ? -1 : 1;
  }
  return 0;
}

/**
 * Lists the workspaces to release and the commit to build them from.
 *
 * - on `push`: the workspaces whose current version has no release tag yet, meaning the release
 *   pull request was just merged and release-please is about to create the tags and releases.
 *   A version that is already tagged is also listed when its tag points to the commit of this run:
 *   an earlier run created the tag without building anything (see the workflow). They are built
 *   from the commit of this run.
 * - on `workflow_dispatch`: the workspaces listed in `REQUESTED_PACKAGES`, to retry a publication
 *   that failed. Their release tag must already exist, and they are built from the commit of that
 *   tag, not from the latest commit of `main`, so that what is published is what was released.
 *
 * Versions that are already on npm are left out in both cases.
 */
async function plan() {
  const isRetry = process.env.GITHUB_EVENT_NAME === 'workflow_dispatch';
  const requested = (process.env.REQUESTED_PACKAGES ?? '').split(/[\s,]+/).filter(Boolean);
  if (isRetry && requested.length === 0) throw new Error('No package was requested');

  const currentCommit = process.env.GITHUB_SHA;
  if (!currentCommit) throw new Error('GITHUB_SHA is not set');

  const tags = await fetchRemoteTags();
  const planned = [];
  const releaseCommits = new Set();

  for (const workspace of isRetry ? requested : Object.keys(config.packages)) {
    assertKnownWorkspace(workspace);

    const { name, version } = await readWorkspacePackageJson(workspace);
    const taggedCommit = tags.get(releaseTag(workspace, version));

    if (isRetry && !taggedCommit) {
      throw new Error(`${name}@${version} has no release tag ${releaseTag(workspace, version)}`);
    }
    // Tagged on another commit: it was released by another run, and is never built from this commit.
    if (!isRetry && taggedCommit && taggedCommit !== currentCommit) continue;

    if (await isOnNpm(name, version)) {
      console.log(`- ${name}@${version} is already on npm, skipping`);
      continue;
    }

    console.log(`+ ${name}@${version}`);
    planned.push(workspace);
    if (isRetry) releaseCommits.add(taggedCommit);
  }

  // One run builds one commit.
  if (releaseCommits.size > 1) {
    throw new Error(
      'The requested packages were released from different commits. Retry them in separate runs.',
    );
  }
  const commit = isRetry ? ([...releaseCommits][0] ?? currentCommit) : currentCommit;
  if (planned.length > 0) console.log(`Building from commit ${commit}`);

  if (process.env.GITHUB_OUTPUT) {
    await appendFile(
      process.env.GITHUB_OUTPUT,
      `packages=${JSON.stringify(planned)}\ncommit=${commit}\n`,
    );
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

  // The commit the tarballs were built from.
  const buildCommit = process.env.BUILD_COMMIT;
  if (!buildCommit) throw new Error('BUILD_COMMIT is not set');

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

      // npm only ever receives versions that have been released (tag + GitHub release)...
      const tag = releaseTag(workspace, version);
      const taggedCommit = tags.get(tag);
      if (!taggedCommit) throw new Error(`${name}@${version} has no release tag ${tag}`);

      // ...and only the code of that release.
      if (taggedCommit !== buildCommit) {
        throw new Error(
          `${name}@${version} was built from ${buildCommit}, but ${tag} points to ${taggedCommit}. ` +
            'Start the workflow manually for this package: it is then built from its release tag.',
        );
      }

      // Never move `latest` / `rc` back to an older version (a version published late, after a
      // newer one was released): it is then published under the `recovered` tag instead.
      let distTag = version.includes('-rc') ? 'rc' : 'latest';
      const current = await fetchDistTagVersion(name, distTag);
      if (current && compareVersions(version, current) < 0) {
        console.log(`! ${name}: "${distTag}" is ${current}, publishing ${version} as "recovered"`);
        distTag = 'recovered';
      }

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
