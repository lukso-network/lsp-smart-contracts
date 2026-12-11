#!/usr/bin/env node
import { spawn } from 'node:child_process';
import { readFile } from 'node:fs/promises';
import { fileURLToPath } from 'node:url';

const REPO_ROOT = fileURLToPath(new URL('.', import.meta.url));
const CONTRACTS_REGISTRY_PATH = new URL('./deployments/contracts.json', import.meta.url);

const WORKSPACE_CONTRACTS = {
  'packages/lsp7-contracts': ['LSP7MintableInit', 'LSP7CustomizableTokenInit'],
  'packages/lsp8-contracts': ['LSP8MintableInit', 'LSP8CustomizableTokenInit'],
  'packages/lsp6-contracts': ['LSP6KeyManagerInit'],
  'packages/universalprofile-contracts': ['UniversalProfileInit'],
  'packages/lsp1delegate-contracts': ['LSP1UniversalReceiverDelegateUP'],
  'packages/lsp23-contracts': [
    'LSP23LinkedContractsFactory',
    'LSP23LinkedContractsFactoryV2',
    'UniversalProfileInitPostDeploymentModule',
    'UniversalProfilePostDeploymentModule',
  ],
  'packages/lsp17-contracts': ['ERCTokenCallbacks'],
};

const NETWORKS = {
  luksoMainnet: {
    rpcUrl: 'https://rpc.mainnet.lukso.network',
    verifyChain: 'LUKSO',
    testnet: false,
    privateKeyEnv: 'CONTRACT_VERIFICATION_MAINNET_PK',
  },
  luksoTestnet: {
    rpcUrl: 'https://rpc.testnet.lukso.network',
    verifyChain: 'LUKSO Testnet',
    testnet: true,
    privateKeyEnv: 'CONTRACT_VERIFICATION_TESTNET_PK',
  },
};

function parseArgs(argv) {
  let dryRun = false;
  const positional = [];

  for (const arg of argv) {
    if (arg === '--dry-run') {
      dryRun = true;
    } else if (arg.startsWith('-')) {
      throw new Error(`Unknown flag: ${arg}`);
    } else {
      positional.push(arg);
    }
  }

  if (positional.length !== 2) {
    throw new Error('Usage: node ./deploy-verify.mjs <outputs.json> <network> [--dry-run]');
  }

  return {
    outputsPath: positional[0],
    network: positional[1],
    dryRun,
  };
}

// Environment given to child processes (forge, verification script): the deployer private keys
// are removed from it. Only `forge script --broadcast` receives the key, as an argument.
const CHILD_ENV = { ...process.env };
for (const { privateKeyEnv } of Object.values(NETWORKS)) {
  delete CHILD_ENV[privateKeyEnv];
}

function runCommand(command, args, env = CHILD_ENV) {
  return new Promise((resolve, reject) => {
    const child = spawn(command, args, {
      cwd: REPO_ROOT,
      env,
      stdio: ['inherit', 'pipe', 'pipe'],
    });

    let output = '';
    child.stdout.on('data', (chunk) => {
      process.stdout.write(chunk);
      output += chunk.toString('utf-8');
    });
    child.stderr.on('data', (chunk) => {
      process.stderr.write(chunk);
      output += chunk.toString('utf-8');
    });

    child.on('error', reject);
    child.on('close', (code, signal) => {
      resolve({ code: code ?? 1, signal, output });
    });
  });
}

function hasVerificationMetadata(entry) {
  return Boolean(entry.standardJsonInputFilePath || entry.compilerVersion || entry.contractId);
}

function expandContractKey(registry, contractKey, workspace) {
  if (!Object.hasOwn(registry, contractKey) || !registry[contractKey]) {
    throw new Error(
      `Mapped contract "${contractKey}" for ${workspace} is missing from deployments/contracts.json`,
    );
  }

  const entry = registry[contractKey];

  if (Array.isArray(entry.versions)) {
    if (entry.versions.length === 0) {
      throw new Error(
        `Mapped contract "${contractKey}" has an empty versions array in deployments/contracts.json`,
      );
    }

    return entry.versions.map((versionEntry) => {
      if (!versionEntry.version || !versionEntry.address) {
        throw new Error(
          `Incomplete version entry under "${contractKey}" in deployments/contracts.json`,
        );
      }

      return {
        id: `${contractKey}-v${versionEntry.version}`,
        address: versionEntry.address,
        verifiable: hasVerificationMetadata(versionEntry),
      };
    });
  }

  if (!entry.address) {
    throw new Error(
      `Mapped contract "${contractKey}" is missing an address in deployments/contracts.json`,
    );
  }

  return [
    {
      id: contractKey,
      address: entry.address,
      verifiable: hasVerificationMetadata(entry),
    },
  ];
}

function classifyDeployResult(result, dryRun) {
  if (result.code !== 0) {
    return 'failed';
  }
  if (result.output.includes('Contract already deployed, skipping')) {
    return 'already deployed, skipping';
  }
  if (result.output.includes('Successfully deployed at:')) {
    return dryRun ? 'would deploy (dry-run)' : 'deployed';
  }
  return 'ok';
}

async function main() {
  const { outputsPath, network, dryRun } = parseArgs(process.argv.slice(2));

  if (!Object.hasOwn(NETWORKS, network)) {
    const valid = Object.keys(NETWORKS).join(', ');
    throw new Error(`Unknown network "${network}". Expected one of: ${valid}`);
  }

  const networkConfig = NETWORKS[network];
  const privateKey = process.env[networkConfig.privateKeyEnv]?.trim();
  if (!dryRun && !privateKey) {
    throw new Error(`Missing required environment variable: ${networkConfig.privateKeyEnv}`);
  }

  const outputs = JSON.parse(await readFile(outputsPath, 'utf-8'));
  const registry = JSON.parse(await readFile(CONTRACTS_REGISTRY_PATH, 'utf-8'));

  const targets = [];
  const seenIds = new Set();

  for (const key in outputs) {
    const value = outputs[key];
    const match = key.match(/^(.*\/.*)--release_created$/);

    if (!match || (value !== true && value !== 'true')) continue;

    const workspace = match[1];
    if (!Object.hasOwn(WORKSPACE_CONTRACTS, workspace)) {
      console.log(
        `Skipping ${workspace}: no base contracts registered in deployments/contracts.json`,
      );
      continue;
    }

    for (const contractKey of WORKSPACE_CONTRACTS[workspace]) {
      const expanded = expandContractKey(registry, contractKey, workspace);
      for (const target of expanded) {
        if (!seenIds.has(target.id)) {
          seenIds.add(target.id);
          targets.push(target);
        }
      }
    }
  }

  const results = [];
  let hadDeployFailure = false;
  let hadVerifyFailure = false;

  for (const target of targets) {
    const action = dryRun ? 'Dry-run' : 'Deploying';
    console.log(`\n==> [${target.id}] ${action} on ${network} (${target.address})`);

    const forgeArgs = [
      'script',
      'deployments/scripts/DeployFromArtifact.s.sol',
      '--rpc-url',
      networkConfig.rpcUrl,
    ];
    if (!dryRun) {
      forgeArgs.push('--broadcast', '--private-key', privateKey);
    }

    const deployRes = await runCommand('forge', forgeArgs, {
      ...CHILD_ENV,
      FOUNDRY_PROFILE: 'deployments',
      CONTRACT_TO_DEPLOY: target.id,
    });
    const deployStatus = classifyDeployResult(deployRes, dryRun);

    let verifyStatus;
    if (deployRes.code !== 0) {
      hadDeployFailure = true;
      verifyStatus = 'skipped (deploy failed)';
    } else if (dryRun) {
      verifyStatus = 'skipped (dry-run)';
    } else if (!target.verifiable) {
      console.log(
        `Skipping verification for ${target.id}: no verification metadata in deployments/contracts.json`,
      );
      verifyStatus = 'skipped (no metadata)';
    } else {
      console.log(`==> [${target.id}] Verifying ${target.address} on ${networkConfig.verifyChain}`);
      const verifyArgs = [
        'deployments/verify-contract.sh',
        '--address',
        target.address,
        '--chain',
        networkConfig.verifyChain,
      ];
      if (networkConfig.testnet) {
        verifyArgs.push('--testnet');
      }

      const verifyRes = await runCommand('bash', verifyArgs);
      if (verifyRes.code !== 0) {
        hadVerifyFailure = true;
        verifyStatus = 'failed';
      } else {
        verifyStatus = 'ok';
      }
    }

    results.push({
      id: target.id,
      address: target.address,
      deploy: deployStatus,
      verify: verifyStatus,
    });
  }

  const mode = dryRun ? ', dry-run' : '';
  console.log(`\n===== Deploy & Verify Summary (${network}${mode}) =====`);
  if (results.length === 0) {
    console.log('No registered base contracts to process.');
  } else {
    for (const row of results) {
      console.log(`- ${row.id} (${row.address}): deploy=${row.deploy}, verify=${row.verify}`);
    }
  }

  if (hadDeployFailure || hadVerifyFailure) {
    process.exit(1);
  }
}

main().catch((err) => {
  console.error(err instanceof Error ? err.message : String(err));
  process.exit(1);
});
