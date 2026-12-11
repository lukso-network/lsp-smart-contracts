import { AsyncFunctionArguments } from '@actions/github-script';
import { execFile } from 'child_process';
import { existsSync, readdirSync, readFileSync } from 'fs';
import { join } from 'path';
import { promisify } from 'util';

const execFileAsync = promisify(execFile);

const REPORT_TITLE = '# 📝 Solidity Lint Report';
const SOLIDITY_FILES_GLOB = 'contracts/**/*.sol';

// GitHub rejects comments above 65,536 characters. Keep some margin.
const MAX_COMMENT_LENGTH = 60_000;

// GitHub only keeps the first 10 annotations of each level created by a single step.
const MAX_ANNOTATIONS_PER_LEVEL = 10;

// Number of packages linted in parallel
const CONCURRENCY = 4;

export interface Issue {
  /** Path of the file, relative to the root of the repository */
  file: string;
  /** Not set for issues that apply to the whole file (e.g: formatting) */
  line?: number;
  column?: number;
  severity: 'error' | 'warning';
  rule: string;
  message: string;
}

export interface PackageResult {
  name: string;
  issues: Issue[];
  /** Output of the linters that crashed, or failed without reporting any issue */
  failures: string[];
  /** `true` if any of the linters exited with a non-zero exit code */
  failed: boolean;
}

interface CommandResult {
  exitCode: number;
  stdout: string;
  stderr: string;
}

async function run(command: string, args: string[], cwd: string): Promise<CommandResult> {
  try {
    const { stdout, stderr } = await execFileAsync(command, args, {
      cwd,
      maxBuffer: 64 * 1024 * 1024,
    });
    return { exitCode: 0, stdout, stderr };
  } catch (err: any) {
    return {
      exitCode: typeof err.code === 'number' ? err.code : 1,
      stdout: err.stdout ?? '',
      stderr: err.stderr || String(err),
    };
  }
}

/** Find the workspace packages that define a `lint:solidity` script. */
function findPackages(rootDir: string) {
  const packagesDir = join(rootDir, 'packages');

  return readdirSync(packagesDir)
    .sort()
    .flatMap((dir) => {
      const packageJsonPath = join(packagesDir, dir, 'package.json');
      if (!existsSync(packageJsonPath)) return [];

      const packageJson = JSON.parse(readFileSync(packageJsonPath, 'utf8'));
      if (!packageJson.scripts?.['lint:solidity']) return [];

      return [{ name: packageJson.name as string, dir: `packages/${dir}` }];
    });
}

/**
 * Run the same linters as the `lint:solidity` script of the packages (solhint + prettier),
 * but with formatters that can be parsed reliably.
 */
async function lintPackage(rootDir: string, pkg: { name: string; dir: string }) {
  const cwd = join(rootDir, pkg.dir);
  const result: PackageResult = { name: pkg.name, issues: [], failures: [], failed: false };

  const [solhint, prettier] = await Promise.all([
    run(
      'npx',
      [
        '--no-install',
        'solhint',
        '--formatter',
        'json',
        '--disc',
        '--noPoster',
        SOLIDITY_FILES_GLOB,
      ],
      cwd,
    ),
    run('npx', ['--no-install', 'prettier', '--list-different', SOLIDITY_FILES_GLOB], cwd),
  ]);

  // 1. solhint: prints a JSON array of issues, that ends with a `{ conclusion }` entry
  let solhintErrors = 0;
  try {
    const json = solhint.stdout.slice(
      solhint.stdout.indexOf('['),
      solhint.stdout.lastIndexOf(']') + 1,
    );

    for (const entry of JSON.parse(json)) {
      if (!entry.filePath) continue;

      const severity = String(entry.severity).toLowerCase() === 'error' ? 'error' : 'warning';
      if (severity === 'error') solhintErrors++;

      result.issues.push({
        file: `${pkg.dir}/${entry.filePath}`,
        line: entry.line,
        column: entry.column,
        severity,
        rule: entry.ruleId || 'solhint',
        message: entry.message,
      });
    }
  } catch {
    // not a JSON output: handled below, as solhint must then have exited with an error
    if (solhint.exitCode === 0) solhint.exitCode = 1;
  }

  if (solhint.exitCode !== 0) {
    result.failed = true;
    if (solhintErrors === 0) {
      result.failures.push(
        `solhint exited with code ${solhint.exitCode}\n${solhint.stdout}\n${solhint.stderr}`.trim(),
      );
    }
  }

  // 2. prettier: prints the path of the files that are not formatted (exit code 1)
  const unformattedFiles = prettier.stdout
    .split('\n')
    .map((line) => line.trim())
    .filter((line) => line.endsWith('.sol'));

  for (const file of unformattedFiles) {
    result.issues.push({
      file: `${pkg.dir}/${file}`,
      severity: 'error',
      rule: 'prettier',
      message: `Code style issues found. Run \`npx prettier --write ${pkg.dir}/${file}\` to fix.`,
    });
  }

  if (prettier.exitCode !== 0) {
    result.failed = true;
    if (unformattedFiles.length === 0 || prettier.exitCode !== 1) {
      result.failures.push(
        `prettier exited with code ${prettier.exitCode}\n${prettier.stdout}\n${prettier.stderr}`.trim(),
      );
    }
  }

  // errors first, then by file and line
  result.issues.sort(
    (a, b) =>
      a.severity.localeCompare(b.severity) ||
      a.file.localeCompare(b.file) ||
      (a.line ?? 0) - (b.line ?? 0),
  );

  return result;
}

export async function lintPackages(rootDir: string) {
  const packages = findPackages(rootDir);
  const results: PackageResult[] = new Array(packages.length);

  let next = 0;
  const worker = async () => {
    while (next < packages.length) {
      const index = next++;
      results[index] = await lintPackage(rootDir, packages[index]);
    }
  };
  await Promise.all(Array.from({ length: CONCURRENCY }, worker));

  return results;
}

const count = (issues: Issue[], severity: Issue['severity']) =>
  issues.filter((issue) => issue.severity === severity).length;

const plural = (amount: number, word: string) => `${amount} ${word}${amount === 1 ? '' : 's'}`;

const location = ({ file, line, column }: Issue) =>
  line ? `${file}:${line}${column ? `:${column}` : ''}` : file;

/**
 * Build the Markdown report: a summary, followed by one toggle per package that has issues.
 *
 * @param fileUrl Base URL to link to the files (e.g: `https://github.com/<owner>/<repo>/blob/<sha>`)
 * @param maxLength The list of issues of the packages that do not fit under this length are left out
 */
export function renderReport(results: PackageResult[], fileUrl?: string, maxLength = Infinity) {
  const allIssues = results.flatMap(({ issues }) => issues);
  const errors = count(allIssues, 'error');
  const warnings = count(allIssues, 'warning');
  const failed = results.some((result) => result.failed);
  const reported = results.filter(({ issues, failures }) => issues.length + failures.length > 0);

  let body = `${REPORT_TITLE}\n\n`;

  if (failed) {
    body += `❌ **Solidity linter failed:** ${plural(errors, 'error')} and ${plural(warnings, 'warning')}`;
    body += ` in ${plural(reported.length, 'package')}. Please fix the errors before merging.\n`;
  } else if (warnings > 0) {
    body += `✅ **Solidity linter passed** with ${plural(warnings, 'warning')}`;
    body += ` in ${plural(reported.length, 'package')}.\n`;
  } else {
    body += '✅ No lint issues found! 🎉\n';
  }

  const omitted: string[] = [];

  // packages with errors first, so that they are the last ones to be left out
  const sorted = [...reported].sort((a, b) => Number(b.failed) - Number(a.failed));

  for (const { name, issues, failures, failed } of sorted) {
    const packageErrors = count(issues, 'error') + failures.length;
    const packageWarnings = count(issues, 'warning');

    const counts = [
      packageErrors > 0 && `❌ ${plural(packageErrors, 'error')}`,
      packageWarnings > 0 && `⚠️ ${plural(packageWarnings, 'warning')}`,
    ].filter(Boolean);

    let section = `\n<details>\n<summary>📦 <b>${name}</b> — ${counts.join(', ')}</summary>\n\n`;

    for (const failure of failures) {
      section += `\`\`\`\n${failure.slice(0, 2_000)}\n\`\`\`\n\n`;
    }

    if (issues.length > 0) {
      section += '| | Location | Rule | Message |\n| --- | --- | --- | --- |\n';

      for (const issue of issues) {
        const emoji = issue.severity === 'error' ? '❌' : '⚠️';
        // strip the package folder, as the package is already named in the toggle
        const label = `\`${location(issue).split('/').slice(2).join('/')}\``;
        const link = fileUrl
          ? `[${label}](${fileUrl}/${issue.file}${issue.line ? `#L${issue.line}` : ''})`
          : label;
        const message = issue.message.replace(/\|/g, '\\|').replace(/\s+/g, ' ');

        section += `| ${emoji} | ${link} | \`${issue.rule}\` | ${message} |\n`;
      }
    }

    section += '\n</details>\n';

    if (body.length + section.length > maxLength) {
      omitted.push(`- 📦 **${name}** — ${counts.join(', ')}${failed ? ' (failed)' : ''}`);
    } else {
      body += section;
    }
  }

  if (omitted.length > 0) {
    body += '\n**Report too long.** See the job summary for the issues of these packages:\n';
    body += `${omitted.join('\n')}\n`;
  }

  return body;
}

export async function githubScript({ github, context, core }: AsyncFunctionArguments) {
  const rootDir = process.env.GITHUB_WORKSPACE || process.cwd();
  const pullRequest = context.payload.pull_request;
  const { owner, repo } = context.repo;

  const results = await lintPackages(rootDir);
  const failed = results.some((result) => result.failed);

  // The job is failed by a later step, so that the build and the tests still run
  core.setOutput('exit-code', failed ? '1' : '0');

  // 1. Job logs
  for (const { name, issues, failures } of results) {
    core.startGroup(`${name}: ${plural(issues.length + failures.length, 'problem')}`);
    for (const failure of failures) core.info(failure);
    for (const issue of issues) {
      core.info(`${location(issue)}  ${issue.severity}  ${issue.message}  ${issue.rule}`);
    }
    core.endGroup();
  }

  // 2. Annotations, displayed in the "Files changed" tab of the PR.
  // Only for the files changed in the PR, as the number of annotations is limited.
  let changedFiles: Set<string> | undefined;
  if (pullRequest) {
    try {
      const files = await github.paginate(github.rest.pulls.listFiles, {
        owner,
        repo,
        pull_number: pullRequest.number,
        per_page: 100,
      });
      changedFiles = new Set(files.map(({ filename }) => filename));
    } catch (err: any) {
      core.warning(`Could not list the files changed in the PR: ${err?.message ?? err}`);
    }
  }

  const annotated = { error: 0, warning: 0 };
  let notAnnotated = 0;

  for (const issue of results.flatMap(({ issues }) => issues)) {
    if (changedFiles && !changedFiles.has(issue.file)) continue;

    if (annotated[issue.severity] >= MAX_ANNOTATIONS_PER_LEVEL) {
      notAnnotated++;
      continue;
    }
    annotated[issue.severity]++;

    const annotate = issue.severity === 'error' ? core.error : core.warning;
    annotate(issue.message, {
      title: issue.rule === 'prettier' ? 'prettier' : `solhint (${issue.rule})`,
      file: issue.file,
      startLine: issue.line ?? 1,
      startColumn: issue.column,
    });
  }

  if (notAnnotated > 0) {
    core.info(
      `${plural(notAnnotated, 'issue')} in the files changed could not be annotated (limit reached). See the report.`,
    );
  }

  // 3. Job summary. Always added, as a PR comment cannot be written for every PR
  const headRepo = pullRequest?.head?.repo?.full_name ?? `${owner}/${repo}`;
  const headSha = pullRequest?.head?.sha ?? context.sha;
  const fileUrl = `${context.serverUrl}/${headRepo}/blob/${headSha}`;

  await core.summary.addRaw(renderReport(results, fileUrl)).write();

  // 4. PR comment
  if (!pullRequest) {
    core.info('Not a pull request: skipping PR comment.');
    return;
  }

  // PRs opened from forks only get a read-only `GITHUB_TOKEN`, that cannot create or update comments
  if (headRepo !== `${owner}/${repo}`) {
    core.info(`Skipping PR comment for PR opened from fork \`${headRepo}\`. See the job summary.`);
    return;
  }

  const body = renderReport(results, fileUrl, MAX_COMMENT_LENGTH);

  try {
    const comments = await github.paginate(github.rest.issues.listComments, {
      owner,
      repo,
      issue_number: pullRequest.number,
      per_page: 100,
    });
    const existing = comments.find((comment) => comment.body?.includes(REPORT_TITLE));

    if (existing) {
      await github.rest.issues.updateComment({ owner, repo, comment_id: existing.id, body });
      core.info('✅ Updated existing lint comment.');
    } else {
      const { data } = await github.rest.issues.createComment({
        owner,
        repo,
        issue_number: pullRequest.number,
        body,
      });
      core.info(`✅ Created new lint comment (ID: ${data.id}).`);
    }
  } catch (err: any) {
    // The report is in the job summary, and the linter result is checked by a later step
    core.warning(`Could not write the PR comment: ${err?.message ?? err}`);
  }
}
