// Runs `npm audit` on the whole dependency tree (dev dependencies included) and fails when
// it reports an advisory that is not listed in `.github/audit-allowlist.json`.
//
// Usage: node .github/scripts/checkAudit.mjs [--level=low|moderate|high|critical]
//
// - Advisories at or above `--level` (default: high) fail the check unless they are allowlisted.
// - Advisories below `--level` are printed as warnings.
// - An allowlist entry only covers its own package, and only while every affected copy of
//   that package is a dev dependency. The same advisory in a runtime dependency still fails.
// - Allowlist entries that no longer match anything are reported, so they can be removed.
import { spawnSync } from 'node:child_process';
import { readFileSync } from 'node:fs';

const SEVERITIES = ['low', 'moderate', 'high', 'critical'];
const ALLOWLIST_PATH = new URL('../audit-allowlist.json', import.meta.url);
const LOCKFILE_PATH = new URL('../../package-lock.json', import.meta.url);

const levelArg = process.argv.find((arg) => arg.startsWith('--level='));
const level = levelArg ? levelArg.split('=')[1] : 'high';
if (!SEVERITIES.includes(level)) {
  console.error(`Unknown --level "${level}". Use one of: ${SEVERITIES.join(', ')}`);
  process.exit(2);
}

const allowlist = JSON.parse(readFileSync(ALLOWLIST_PATH, 'utf8')).advisories;
const lockPackages = JSON.parse(readFileSync(LOCKFILE_PATH, 'utf8')).packages;

// `npm audit` exits with a non-zero code when it finds anything, so read stdout regardless.
const audit = spawnSync('npm', ['audit', '--json'], {
  encoding: 'utf8',
  maxBuffer: 256 * 1024 * 1024,
});

let report;
try {
  report = JSON.parse(audit.stdout);
} catch {
  console.error('::error::Could not parse the output of `npm audit --json`.');
  console.error(audit.stderr || audit.stdout);
  process.exit(2);
}
if (!report.vulnerabilities) {
  console.error('::error::`npm audit` did not return a report.');
  console.error(JSON.stringify(report.error ?? report, null, 2));
  process.exit(2);
}

// `vulnerabilities` lists every affected package, including the ones that only depend on a
// vulnerable package. Keep the advisories themselves: the `via` entries that are objects.
const advisories = new Map();
for (const vulnerability of Object.values(report.vulnerabilities)) {
  for (const via of vulnerability.via) {
    if (typeof via !== 'object') continue;

    const id = via.url.split('/').pop();
    const key = `${id}:${vulnerability.name}`;
    const isDevOnly = vulnerability.nodes.every((node) => lockPackages[node]?.dev === true);

    advisories.set(key, {
      id,
      package: vulnerability.name,
      severity: via.severity,
      title: via.title,
      url: via.url,
      nodes: vulnerability.nodes,
      isDevOnly,
    });
  }
}

const usedAllowlistEntries = new Set();
const failures = [];
const warnings = [];
const accepted = [];

for (const advisory of advisories.values()) {
  const entry = allowlist.find(
    (item) => item.id === advisory.id && item.package === advisory.package,
  );

  if (entry && advisory.isDevOnly) {
    usedAllowlistEntries.add(entry);
    accepted.push(advisory);
  } else if (SEVERITIES.indexOf(advisory.severity) >= SEVERITIES.indexOf(level)) {
    failures.push({ ...advisory, allowlistedButRuntime: Boolean(entry) });
  } else {
    warnings.push(advisory);
  }
}

const describe = (advisory) =>
  `${advisory.package} (${advisory.severity}): ${advisory.title} - ${advisory.url}`;

if (accepted.length > 0) {
  console.log(`Accepted advisories (listed in .github/audit-allowlist.json): ${accepted.length}`);
  for (const advisory of accepted) console.log(`  - ${describe(advisory)}`);
}

for (const advisory of warnings) {
  console.log(`::warning::Advisory below the "${level}" level: ${describe(advisory)}`);
}

for (const entry of allowlist) {
  if (!usedAllowlistEntries.has(entry)) {
    console.log(
      `::warning::Allowlist entry ${entry.id} (${entry.package}) no longer matches an advisory. Remove it from .github/audit-allowlist.json.`,
    );
  }
}

if (failures.length > 0) {
  for (const advisory of failures) {
    const note = advisory.allowlistedButRuntime
      ? ' This advisory is allowlisted for dev dependencies only, but it now affects a runtime dependency.'
      : '';
    console.log(`::error::${describe(advisory)}.${note}`);
    for (const node of advisory.nodes) console.log(`    ${node}`);
  }
  console.log(
    `\n${failures.length} advisory(ies) at or above the "${level}" level are not allowlisted.`,
  );
  console.log(
    'Fix them (`npm audit fix`, or upgrade the dependency that brings them in). Only if no compatible fix exists, add an entry with a reason to .github/audit-allowlist.json.',
  );
  process.exit(1);
}

console.log(`\nNo advisory at or above the "${level}" level outside the allowlist.`);
