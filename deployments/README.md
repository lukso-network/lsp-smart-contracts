# Deploying Universal Profile smart contracts infrastructure on new EVM networks

This guide covers how to deploy the LUKSO smart contract infrastructure (**LSP23 factory, post deployment module, and base contracts**) on a new EVM-compatible network.

Deployments rely on the [Nick Factory](https://github.com/Arachnid/deterministic-deployment-proxy) and CREATE2 for deterministic address, so that each contract is deployed at the same address across chains.

All contract build artifacts (creation bytecodes, runtime bytecodes, salts, compiler settings) are stored in [`deployments/contracts.json`](./contracts.json).

Below is the step-by-step procedure for deploying each contract on a new EVM chain.

**Table of Contents**

- [Deploying Universal Profile smart contracts infrastructure on new EVM networks](#deploying-universal-profile-smart-contracts-infrastructure-on-new-evm-networks)
  - [Related documentation](#related-documentation)
  - [Supported EVM Networks](#supported-evm-networks)
  - [Contracts Overview](#contracts-overview)
    - [🏭 LSP23 Factory \& Post-Deployment Modules](#-lsp23-factory--post-deployment-modules)
    - [🆙 Universal Profile - Base Implementation Contracts](#-universal-profile---base-implementation-contracts)
    - [🪙 Tokens - Base Implementation Contracts](#-tokens---base-implementation-contracts)
  - [How the deployment flow works?](#how-the-deployment-flow-works)
  - [Pre-requisites](#pre-requisites)
    - [Verify Nick Factory is deployed on the target chain](#verify-nick-factory-is-deployed-on-the-target-chain)
    - [Setup environment](#setup-environment)
  - [Deployment Flow](#deployment-flow)
  - [Deploying the whole smart contracts infrastructure](#deploying-the-whole-smart-contracts-infrastructure)
    - [Deploy the whole Universal Profile stack (LSP23 Factory + Universal Profile implementation contracts)](#deploy-the-whole-universal-profile-stack-lsp23-factory--universal-profile-implementation-contracts)
    - [Deploy all Token Implementation contracts](#deploy-all-token-implementation-contracts)
    - [Deploy v0.12.1 of Universal Profile implementation contracts](#deploy-v0121-of-universal-profile-implementation-contracts)
  - [Deploy individual artifacts](#deploy-individual-artifacts)
    - [1 — 🗃️ Get the deployment artifact (creation bytecode + salt + address)](#1--️-get-the-deployment-artifact-creation-bytecode--salt--address)
    - [2 — 🔍 Sanity check (the input reproduces the bytecode)](#2---sanity-check-the-input-reproduces-the-bytecode)
    - [3 — 🚀 Deploy the contract](#3---deploy-the-contract)
    - [4 — ⛓️ Confirm the contract is on-chain](#4--️-confirm-the-contract-is-on-chain)
    - [5 — 📄 Verify the contract on Block explorer with the standard JSON input](#5---verify-the-contract-on-block-explorer-with-the-standard-json-input)
    - [6 — ✅ Confirm verification](#6---confirm-verification)
  - [Registry validation (CI)](#registry-validation-ci)
  - [Per-chain deployment records](#per-chain-deployment-records)
    - [Deployment Record schema](#deployment-record-schema)
    - [Save records after broadcast](#save-records-after-broadcast)
  - [Manual deployment via `cast send`](#manual-deployment-via-cast-send)
    - [Bytecode Comparison](#bytecode-comparison)
  - [Deploying the Nick Factory](#deploying-the-nick-factory)
  - [Script deployment flow](#script-deployment-flow)
  - [Notes \& caveats](#notes--caveats)
  - [Further Reading](#further-reading)

## Related documentation

- [Deploy the LSP23 factory](../packages/lsp23-contracts/README.md#deploy-the-factory-on-a-new-chain) — copy-paste `cast` commands to deploy the factory on its own.
- [SETTINGS.md](./SETTINGS.md) — deployment salts, compiler settings, initialization details, and `contracts.json` schema.
- [TUTORIAL.md](./TUTORIAL.md) — guide to learn how to deploy a Universal Profile via the LSP23 factory once the smart contract infrastructure is on-chain.

## Supported EVM Networks

See [DEPLOYED_CHAINS.md](./DEPLOYED_CHAINS.md) for the per-contract address and per-chain deployment registry.

## Contracts Overview

There are two categories of contracts:

- **LSP23 Factory & Post-Deployment Modules** — Used to deploy Universal Profiles & LSP26 Key Managers, and initialize them via the `UniversalProfileInitPostDeploymentModule`.
- **Base Implementation Contracts** — Base implementation contracts that can be used behind [ERC-1167](https://eips.ethereum.org/EIPS/eip-1167) minimal proxies.

### 🏭 LSP23 Factory & Post-Deployment Modules

The `LSP23LinkedContractsFactoryV2` is the central factory for deploying linked contract pairs. The funding sent at creation is [not part of the address](../packages/lsp23-contracts/README.md#funding-is-not-part-of-the-address). See the [LSP23 package README](../packages/lsp23-contracts/README.md#deploy-the-factory-on-a-new-chain) for the full deployment transaction data.

The `UniversalProfileInitPostDeploymentModule` is called by the LSP23 after deploying a UP + KeyManager proxy pair. Sets initial data keys via `delegatecall` on the UP, then transfers ownership to the KeyManager. See [deployment details](../packages/lsp23-contracts/contracts/modules/deployment-UP-init-module.md).

The `UniversalProfilePostDeploymentModule` is the same role as above, but for non-proxy (direct) UP deployments. See [deployment details](../packages/lsp23-contracts/contracts/modules/deployment-UP-module.md).

| Contract                                 | Address                                      | Purpose                                                                  |
| ---------------------------------------- | -------------------------------------------- | ------------------------------------------------------------------------ |
| LSP23LinkedContractsFactoryV2            | `0x2302222D55e2087a5e092E57e1D35Ed24C4123E3` | Factory for deploying linked contract pairs (UP + KeyManager)            |
| UniversalProfileInitPostDeploymentModule | `0x000000000066093407b6704B89793beFfD0D8F00` | Sets initial data keys and transfers ownership after UP proxy deployment |
| UniversalProfilePostDeploymentModule     | `0x0000005aD606bcFEF9Ea6D0BbE5b79847054BcD7` | Same as above but for non-proxy UP deployments                           |

### 🆙 Universal Profile - Base Implementation Contracts

The Universal Profile implementation contracts are base contracts used behind ERC-1167 minimal proxies. Each disables initializers in its `constructor` — only proxies should be initialized via their `initialize(...)` function.

- **UniversalProfileInit** — Proxy-deployable Universal Profile (ERC725Account + LSP1 + LSP3).
- **LSP6KeyManagerInit** — Proxy-deployable Key Manager (permission controller for ERC725Account).
- **LSP1UniversalReceiverDelegateUP** — Stateless delegate that auto-registers LSP5 ReceivedAssets and LSP10 ReceivedVaults data keys.
- **ERCTokenCallbacks** - Contract to register as handler when receiving ERC721 and ERC1155 tokens via `safeTransferFrom(...)`.

| Contract                        | Version | Address                                      | Source                                                                                                                                                                                                                |
| ------------------------------- | ------- | -------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| UniversalProfileInit            | 0.12.1  | `0x52c90985AF970D4E0DC26Cb5D052505278aF32A9` | [**Solidity source code**](https://github.com/lukso-network/lsp-smart-contracts/blob/v0.12.1/contracts/UniversalProfileInit.sol)                                                                                      |
| UniversalProfileInit            | 0.14.0  | `0x3024D38EA2434BA6635003Dc1BDC0daB5882ED4F` | [**Solidity source code**](https://github.com/lukso-network/lsp-smart-contracts/blob/lsp-smart-contracts-v0.14.0/contracts/UniversalProfileInit.sol)                                                                  |
| LSP6KeyManagerInit              | 0.12.1  | `0xa75684d7D048704a2DB851D05Ba0c3cbe226264C` | [**Solidity source code**](https://github.com/lukso-network/lsp-smart-contracts/blob/v0.12.1/contracts/LSP6KeyManager/LSP6KeyManagerInit.sol)                                                                         |
| LSP6KeyManagerInit              | 0.14.0  | `0x2Fe3AeD98684E7351aD2D408A43cE09a738BF8a4` | [**Solidity source code**](https://github.com/lukso-network/lsp-smart-contracts/blob/lsp-smart-contracts-v0.14.0/contracts/LSP6KeyManager/LSP6KeyManagerInit.sol)                                                     |
| LSP1UniversalReceiverDelegateUP | 0.12.1  | `0xA5467dfe7019bF2C7C5F7A707711B9d4cAD118c8` | [**Solidity source code**](https://github.com/lukso-network/lsp-smart-contracts/blob/v0.12.1/contracts/LSP1UniversalReceiver/LSP1UniversalReceiverDelegateUP/LSP1UniversalReceiverDelegateUP.sol)                     |
| LSP1UniversalReceiverDelegateUP | 0.14.0  | `0x7870C5B8BC9572A8001C3f96f7ff59961B23500D` | [**Solidity source code**](https://github.com/lukso-network/lsp-smart-contracts/blob/lsp-smart-contracts-v0.14.0/contracts/LSP1UniversalReceiver/LSP1UniversalReceiverDelegateUP/LSP1UniversalReceiverDelegateUP.sol) |
| ERCTokenCallbacks               | 0.17.4  | `0x082d49D8487d2ed2527440c7879C66d850daaBc5` | [**Solidity source code**](https://github.com/lukso-network/lsp-smart-contracts/blob/main/packages/lsp17-contracts/contracts/ERCTokenCallbacks.sol)                                                                   |

### 🪙 Tokens - Base Implementation Contracts

- **LSP7MintableInit / LSP8MintableInit** — Proxy-deployable mintable token implementations (fungible / non-fungible).

| Contract                                   | Version | Address                                      | Source                                                                                                                                                                                |
| ------------------------------------------ | ------- | -------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| LSP7MintableInit                           | 0.14.0  | `0x28B7CcdaD1E15cCbDf380c439Cc1F2EBe7f5B2d8` | [**Solidity source code**](https://github.com/lukso-network/lsp-smart-contracts/blob/lsp-smart-contracts-v0.14.0/contracts/LSP7DigitalAsset/presets/LSP7MintableInit.sol)             |
| LSP7MintableInit (with `disableMinting()`) | 0.17.3  | `0xf006554F96bf91616dAda3FdB73Ca213874DcFF9` | [**Solidity source code**](https://github.com/lukso-network/lsp-smart-contracts/blob/lsp7-contracts-v0.17.3/packages/lsp7-contracts/contracts/presets/LSP7MintableInit.sol)           |
| LSP7MintableInit (with `burn()`)           | 0.19.0  | `0x94430626Ad0E3b4716f7c5c2dA92A0F3A3fD63e7` | [**Solidity source code**](https://github.com/lukso-network/lsp-smart-contracts/blob/lsp7-contracts-v0.19.0/packages/lsp7-contracts/contracts/presets/LSP7MintableInit.sol)           |
| LSP7CustomizableTokenInit                  | 0.18.1  | `0x2803BA6e11Bb5fD9fDd3aFba653428f341df5A0F` | [**Solidity source code**](https://github.com/lukso-network/lsp-smart-contracts/blob/lsp7-contracts-v0.18.1/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)  |
| LSP8MintableInit                           | 0.14.0  | `0xd787a2f6B14d4dcC2fb897f40b87f2Ff63a07997` | [**Solidity source code**](https://github.com/lukso-network/lsp-smart-contracts/blob/lsp-smart-contracts-v0.14.0/contracts/LSP8IdentifiableDigitalAsset/presets/LSP8MintableInit.sol) |
| LSP8MintableInit (with `disableMinting()`) | 0.17.3  | `0xE0835D37b9b2Ed3719409B52499Af6411CEF49eB` | [**Solidity source code**](https://github.com/lukso-network/lsp-smart-contracts/blob/lsp8-contracts-v0.17.3/packages/lsp8-contracts/contracts/presets/LSP8MintableInit.sol)           |
| LSP8MintableInit (with `burn()`)           | 0.19.0  | `0xcc7e0A6900F7947Cce6B7b45AB281F6Ba2014951` | [**Solidity source code**](https://github.com/lukso-network/lsp-smart-contracts/blob/lsp8-contracts-v0.19.0/packages/lsp8-contracts/contracts/presets/LSP8MintableInit.sol)           |
| LSP8CustomizableTokenInit                  | 0.18.1  | `0xc95b5e293d6f1BfcedB803c763A5B83A6484B5b8` | [**Solidity source code**](https://github.com/lukso-network/lsp-smart-contracts/blob/lsp8-contracts-v0.18.1/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)  |

---

## How the deployment flow works?

Deployments use bytecode of each contract read from the JSON file `contracts.json`, and verification uses an
archived standard JSON input (the build file generated by `solc`).

This enables to deploy directly the contract through the Nick Factory and verify the source code easily without needing to re-compile v0.14.0 at all.

The high-level deployment flow works as follows:

1. The Foundry script `./scripts/DeployFromArtifact.s.sol` reads the artifacts of the specific contract from `contracts.json`
2. The Foundry script then grab for this artifact the salt and the creation bytecode
3. The Foundry script then **deploys the raw creation bytecode** through the
   [Nick Factory](https://github.com/Arachnid/deterministic-deployment-proxy)
   (`CREATE2`) so the contract lands at the **same address on every chain**.
4. **Verify the contracts on block explorers using the solc standard JSON input**, so the explorer shows the
   source as **multiple browsable files**.

Contract verifications works using Etherscan or Blockscout API (depending on the block explorer used by the target chain to deploy onto). Contract verification data is also submitted on Sourcify

> **Note**: deploying the raw bytecode and using Solc Standard JSON input for contract verification provides a better deployment experience. This flow leads to:
>
> - not have to checkout at the old repository tag / commit hash at which the contracts were deployed
> - not have to re-install the dependencies
> - not have to recompile the smart contracts

---

## Pre-requisites

1. **[🛠️ Foundry](https://getfoundry.sh)** installed (`forge` and `cast`). The bytecode
   sanity check (`validate-bytecode.sh`) uses `forge` to resolve and, if needed,
   download the matching `solc` version automatically (no manual `svm install`
   required, but network access is needed on first run).
2. **🐍 Python 3.12**
3. **Bash 4** (checked via `bash --version`)
4. **A funded deployer account** on the target network
5. **An RPC endpoint** for the target network
6. **The Nick Factory** contract must exist on the target network at address `0x4e59b44847b379578588920cA78FbF26c0B4956C`. To check if it exists, follow the next section.

If you do not have Python 3.12 installed, it is recommended to install it via [**mise**](https://mise.jdx.dev/getting-started.html)

```bash
mise install
```

### Verify Nick Factory is deployed on the target chain

> **Note:** the Foundry deployment scripts check automatically for this.

Confirm the Nick Factory exists on the target chain (it must, for the address
to be identical):

```bash
cast code 0x4e59b44847b379578588920cA78FbF26c0B4956C --rpc-url "$RPC_URL"
```

If it returns `0x`, deploy it first by funding `0x3fab184622dc19b6109349b94811493bf2a45362` with `0.01 ETH` (or the native token) and broadcast the [pre-signed transaction](https://github.com/Arachnid/deterministic-deployment-proxy?tab=readme-ov-file#deployment-transaction). Some networks include the Nick Factory at genesis.

### Setup environment

1. Create a new `.env` file.

```bash
cp deployments/.env.example deployments/.env
```

2. Fill in the right environment variables. Set the target chain's RPC, your funded deployer private key, and the block explorer settings used to verify the contract after deployment. Use:

- `RPC_URL` of the chain to deploy on.
- `DEPLOYER_PK`: the raw hex private key to use for deploying on the target EVM network (must hold enough native tokens to pay for gas).
- `ETHERSCAN_API_KEY` to verify deployed contracts on Etherscan-family explorers.

```
RPC_URL=
DEPLOYER_PK=

ETHERSCAN_API_KEY=
```

1. Export the environment variables into the shell.

```bash
source deployments/.env
```

---

## Deployment Flow

There are 3 different utility scripts that can be used to deploy the Universal Profile smart contract infrastructure on a new target EVM chain.

- `DeployUniversalProfileStack.s.sol`: deploy the `LSP23LinkedContractsFactory`, `LSP23LinkedContractsFactoryV2`, `UniversalProfileInitPostDeploymentModule`, `UniversalProfilePostDeploymentModule`, `ERCTokenCallbacks` and the v0.14.0 of the Universal Profile base implementation contracts (`UniversalProfileInit`, `LSP6KeyManagerInit`, and `LSP1UniversalReceiverDelegateUP`).
- `DeployTokenImplementationContracts.s.sol`: deploy `LSP7MintableInit` + `LSP8MintableInit` (v0.19.0), and `LSP7CustomizableTokenInit` + `LSP8CustomizableTokenInit` (v0.18.1).
- `DeployFromArtifact.s.sol`: use this script to deploy a single contract individually. See section **Deploy Individual artifacts** below.

Both `DeployUniversalProfileStack.s.sol` and `DeployTokenImplementationContracts.s.sol` are **idempotent** and run the same safety checks per contract:

1. they verify the Nick Factory is present
2. recompute the `CREATE2` address and abort if it does not match the canonical `address` in `contracts.json`,
3. and skip any contract already deployed with the expected bytecode (reverting on a bytecode mismatch). Contracts already on-chain are skipped, so the scripts can be safely re-run on a partially deployed chain.

## Deploying the whole smart contracts infrastructure

> Tip: drop `--broadcast` first to do a dry run (simulation only, no transaction
> sent). Both scripts are idempotent, so re-running them only deploys the
> contracts that are still missing on the target chain.

### Deploy the whole Universal Profile stack (LSP23 Factory + Universal Profile implementation contracts)

To deploy the **Universal Profile stack** in one run, use the convenience script:

```bash
FOUNDRY_PROFILE=deployments forge script deployments/scripts/DeployUniversalProfileStack.s.sol \
  --rpc-url "$RPC_URL" --broadcast --private-key "$DEPLOYER_PK"

# Save deployment records with txHash / blockNumber from the broadcast file
bash deployments/write-deployment-records.sh --chain-id <chainId> --rpc-url "$RPC_URL"
```

This script deploys the following contracts:

- `LSP23LinkedContractsFactory`
- `LSP23LinkedContractsFactoryV2`
- `UniversalProfileInitPostDeploymentModule`
- `UniversalProfilePostDeploymentModule`
- `UniversalProfileInit` (v0.14.0)
- `LSP6KeyManagerInit` (v0.14.0)
- `LSP1UniversalReceiverDelegateUP` (v0.14.0)
- `ERCTokenCallbacks`

Once deployed, all 8 contracts can be verified in one run with the `--all-up-contracts` flag of the verification script (see [step 5](#5---verify-the-contract-on-block-explorer-with-the-standard-json-input) for details):

```bash
bash deployments/verify-contract.sh --all-up-contracts --chain "<chain name>"
```

### Deploy all Token Implementation contracts

To deploy the **token base implementation contracts** in one run, use:

```bash
FOUNDRY_PROFILE=deployments forge script deployments/scripts/DeployTokenImplementationContracts.s.sol \
  --rpc-url "$RPC_URL" --broadcast --private-key "$DEPLOYER_PK"

# Save deployment records with txHash / blockNumber from the broadcast file
bash deployments/write-deployment-records.sh --chain-id <chainId> --rpc-url "$RPC_URL"
```

This script deploys the following contracts:

- `LSP7MintableInit` (v0.19.0)
- `LSP8MintableInit` (v0.19.0)
- `LSP7CustomizableTokenInit` (v0.18.1)
- `LSP8CustomizableTokenInit` (v0.18.1)

Once deployed, all 4 contracts can be verified in one run with the `--all-token-contracts` flag of the verification script (see [step 5](#5---verify-the-contract-on-block-explorer-with-the-standard-json-input) for details):

```bash
bash deployments/verify-contract.sh --all-token-contracts --chain "<chain name>"
```

### Deploy v0.12.1 of Universal Profile implementation contracts

To deploy the **legacy Universal Profile v0.12.1** in one run, use the convenience script:

```bash
FOUNDRY_PROFILE=deployments forge script deployments/scripts/DeployUniversalProfileV012Stack.s.sol \
  --rpc-url "$RPC_URL" --broadcast --private-key "$DEPLOYER_PK"

# Save deployment records with txHash / blockNumber from the broadcast file
bash deployments/write-deployment-records.sh --chain-id <chainId> --rpc-url "$RPC_URL"
```

This script will deploy the following contracts:

- `UniversalProfileInit` (v0.12.1)
- `LSP6KeyManagerInit` (v0.12.1)
- `LSP1UniversalReceiverDelegateUP` (v0.12.1)

**⚠️ DO NOT verify the Solidity source code of these smart contracts on block explorers.** As their ABI will conflict with the v0.14.0 contracts and create display errors in the `Executed` logs from ERC725X.

## Deploy individual artifacts

### 1 — 🗃️ Get the deployment artifact (creation bytecode + salt + address)

The artifacts containing the raw creation bytecode + salt for each contract are located inside the `contracts.json` file. You can deploy by pointing the script at the right contract.

Do this by using the right environment variable for the contract to deploy.

```
# Versioned implementation
CONTRACT_TO_DEPLOY=UniversalProfileInit-v0.14.0
CONTRACT_TO_DEPLOY=LSP6KeyManagerInit-v0.12.1

# Flat singleton (no version suffix)
CONTRACT_TO_DEPLOY=LSP23LinkedContractsFactory
CONTRACT_TO_DEPLOY=LSP23LinkedContractsFactoryV2
CONTRACT_TO_DEPLOY=UniversalProfileInitPostDeploymentModule
```

### 2 — 🔍 Sanity check (the input reproduces the bytecode)

Before spending gas, confirm that the **Standard JSON input** (the same file used
later for block explorer verification in step 5) compiles to the exact
`creationBytecode` recorded in `contracts.json`. A match guarantees the contract
will verify successfully after deployment.

Run the dedicated script with the same `CONTRACT_TO_DEPLOY` identifier:

```bash
# Run from the repository root
bash deployments/validate-bytecode.sh --contract LSP7MintableInit-v0.19.0
```

The Standard JSON input embeds its own source code, so this check is
**self-contained**: it does not depend on the current (or any historical) `.sol`
files in the repository. It needs the matching `solc` version from
`compilerSettings` in `contracts.json`. The script resolves the compiler via
Foundry (checking `~/.svm/` and other platform-specific svm directories) and
downloads it automatically on first use if it is not already installed.

Possible outcomes (only an exact match passes):

- ✅ **EXACT MATCH** — the input reproduces the recorded creation bytecode; verification will be a full match.
- ❌ **PARTIAL MATCH** — the executable bytecode is identical but the trailing metadata hash differs. The script exits with an error (exit code 1): the metadata hash is part of the creation bytecode, and therefore of the `CREATE2` address, so the archived input does not prove which sources produced the recorded bytecode, and verification would only be a partial match. Do **not** deploy until the Standard JSON input reproduces the bytecode exactly.
- ❌ **MISMATCH** — the input does not reproduce the bytecode; do **not** deploy until this is resolved.

### 3 — 🚀 Deploy the contract

The `DeployFromArtifact.s.sol` script performs the following checks before deploying:

1. reads the artifact
2. computes the predicted `CREATE2` address, and **reverts if it does not equal the expected `address` mentioned in the
   artifact**,
3. if the contract is already deployed on the target network, deployment is skipped
4. otherwise sends `salt ++ creationBytecode` to the Nick Factory contract address.

Then run the script.

```bash
# deploy UniversalProfileInit base contract v0.14.0
FOUNDRY_PROFILE=deployments CONTRACT_TO_DEPLOY=UniversalProfileInit-v0.14.0 \
  forge script deployments/scripts/DeployFromArtifact.s.sol \
  --rpc-url "$RPC_URL" \
  --broadcast \
  --private-key "$DEPLOYER_PK"

# Save deployment records with txHash / blockNumber from the broadcast file
bash deployments/write-deployment-records.sh --chain-id <chainId> --rpc-url "$RPC_URL"
```

> Tip: drop `--broadcast` first to do a dry run (simulation only, no transaction sent).

### 4 — ⛓️ Confirm the contract is on-chain

```bash
cast code 0x<contract-address> --rpc-url "$RPC_URL"
# non-empty bytecode == deployed
```

### 5 — 📄 Verify the contract on Block explorer with the standard JSON input

> Make sure you have the explorer hosts written correctly in the `explorers` array
> for the target chain in `chains-mainnet.json`.

Run the dedicated shell script below with the right parameters to verify the contract on the block explorers of the target chain.

> **Mainnet vs testnet:** by default the chain is looked up in `chains-mainnet.json`.
> To target a testnet chain (looked up in `chains-testnet.json`), either:
>
> - add the `--testnet` flag when running the command,
> - or set the `DEPLOY_TESTNET` environment variable.
>
> The env variable accepts **only** `true` or `false` — any other value fails.
> The `--testnet` flag takes precedence over the environment variable.

> Note that the contract verification shell script **also submits to Sourcify**
> (chain-agnostic; many wallets/explorers read from it). Sourcify runs as an
> independent step after the explorer submission, so an explorer failure does
> not prevent Sourcify from being submitted. Use `--sourcify-only` to submit to
> Sourcify without the block explorer, or `--skip-sourcify` to submit to the
> explorer only.

```bash
# Run from the repository root
# e.g: verify `UniversalProfileInit` (v0.14.0) on Etherscan for Ethereum Mainnet
# will verify on all the block explorers listed under the `explorers` entry for the chain (etherscan, blockscout)
#
# --chain = valid chain name defined in `chains-mainnet.json`
bash deployments/verify-contract.sh \
  --address "0x3024D38EA2434BA6635003Dc1BDC0daB5882ED4F" \
  --chain "Ethereum Mainnet"

# Sourcify only (no explorer API key required)
bash deployments/verify-contract.sh \
  --address "0x3024D38EA2434BA6635003Dc1BDC0daB5882ED4F" \
  --chain "Ethereum Mainnet" \
  --sourcify-only

# To verify for testnet networks
bash deployments/verify-contract.sh \
  --testnet \
  --address "0x3024D38EA2434BA6635003Dc1BDC0daB5882ED4F" \
  --chain "Ethereum Sepolia"
```

**Verifying multiple contracts at once**

Instead of `--address`, the script accepts two batch flags that verify a whole
group of contracts in one run (addresses are resolved automatically from
`contracts.json`, since CREATE2 deployments land at the same address on every
chain):

- `--all-up-contracts` — the 8 contracts of the Universal Profile stack deployed
  by `DeployUniversalProfileStack.s.sol` (`LSP23LinkedContractsFactory`, `LSP23LinkedContractsFactoryV2`,
  `UniversalProfileInitPostDeploymentModule`, `UniversalProfilePostDeploymentModule`,
  `ERCTokenCallbacks`, and the v0.14.0 `UniversalProfileInit`, `LSP6KeyManagerInit`,
  `LSP1UniversalReceiverDelegateUP`).
- `--all-token-contracts` — the 4 token base implementation contracts deployed
  by `DeployTokenImplementationContracts.s.sol` (`LSP7MintableInit` +
  `LSP8MintableInit` v0.19.0, `LSP7CustomizableTokenInit` +
  `LSP8CustomizableTokenInit` v0.18.1).

Exactly one of `--address`, `--all-up-contracts` or `--all-token-contracts` must
be provided. In batch mode, a failure on one contract does not stop the others:
the script processes every contract, prints a per-contract summary at the end,
and exits non-zero if any verification failed. Contracts already verified on an
explorer or Sourcify are reported as successful, so batch runs can be safely
re-run (e.g. after a partial failure).

```bash
# Verify the whole Universal Profile stack (8 contracts) on LUKSO Mainnet
bash deployments/verify-contract.sh \
  --all-up-contracts \
  --chain "LUKSO Mainnet"

# Verify all token implementation contracts (4 contracts), Sourcify only
bash deployments/verify-contract.sh \
  --all-token-contracts \
  --chain "LUKSO Mainnet" \
  --sourcify-only
```

**If the chain's explorer is an Etherscan-family explorer** (Etherscan,
Basescan, Arbiscan, Polygonscan, BscScan, Lineascan, …) — one API key works
across all of them via Etherscan API v2. Make sure the `ETHERSCAN_API_KEY` is set in your `.env` file.

### 6 — ✅ Confirm verification

Open the contract page on the explorer — you should see the source files
listed separately. Or check Sourcify:

```bash
curl -sS "https://sourcify.dev/server/v2/contract/$CHAIN_ID/$ADDRESS?fields=match"
```

---

## Registry validation (CI)

The [`validate-deployments-registry`](../.github/workflows/validate-deployments-registry.yml) workflow runs on every pull request that changes `deployments/`. It fails unless, for **every** entry of `contracts.json`:

1. the `CREATE2` address computed from `salt` and `creationBytecode` (deployed through the Nick Factory) equals the recorded `address`;
2. the archived Standard JSON input recompiles to **exactly** the recorded `creationBytecode` and `bytecode`. A partial match (only the metadata hash differs) is a failure.
3. `sourceCommit` is a full commit hash that exists in the repository.

The recompilation is skipped only for the older entries that have no archived Standard JSON input, listed in `ENTRIES_WITHOUT_STD_JSON_INPUT` in [`python/contracts.py`](./python/contracts.py). Any new entry must come with its Standard JSON input in [`std-json-inputs/`](./std-json-inputs/).

Run the same check locally from the repository root (needs `python3` and Foundry):

```bash
bash deployments/validate-registry.sh
```

## Per-chain deployment records

Each broadcast run of the three Foundry deploy scripts save the deployment record for the contract and chain deployed on into a machine-readable JSON file located as follows.

```
deployments/chains/<mainnet|testnet>/<chainSlug>/deploy-<Contract>[-v<version>].json
```

Examples:

- `deployments/chains/mainnet/arbitrum-one/deploy-UniversalProfileInit-v0.14.0.json`
- `deployments/chains/testnet/lukso-testnet/deploy-LSP23LinkedContractsFactory.json`

The target chain must exist in [`chains-mainnet.json`](./chains-mainnet.json) or
[`chains-testnet.json`](./chains-testnet.json) with a unique `slug` field before
deploying. The script resolves `mainnet` vs `testnet` and the folder name from
`block.chainid`.

Records are written only when using `--broadcast` (dry runs do not create files).
Both newly deployed contracts and already-on-chain contracts (skipped) produce a
record, so the folder acts as a per-chain status registry.

### Deployment Record schema

```json
{
  "chainId": 4201,
  "chainSlug": "lukso-testnet",
  "network": "testnet",
  "contract": "ERCTokenCallbacks",
  "version": null,
  "address": "0x082d49D8487d2ed2527440c7879C66d850daaBc5",
  "deployer": "0xA391Bb04ac8F7ee49Af3E996d43D80F1194d81b7",
  "status": "already-deployed",
  "runtimeBytecodeMatch": true,
  "timestamp": 1783170468,
  "rpcUrlUsed": null,
  "txHash": null,
  "blockNumber": null
}
```

| Field                                 | Description                                                             |
| ------------------------------------- | ----------------------------------------------------------------------- |
| `status`                              | `"deployed"` (broadcast this run) or `"already-deployed"` (skipped)     |
| `version`                             | `null` for flat singletons; semver string for versioned implementations |
| `runtimeBytecodeMatch`                | On-chain runtime bytecode matches `contracts.json`                      |
| `rpcUrlUsed`, `txHash`, `blockNumber` | Filled by the step below                                                |

### Save records after broadcast

> This step must be done separately from the Foundry deployment scripts as the Foundry scripts cannot access transaction receipts to save the tx hash.

After a broadcast that deployed new contracts, run the command below to save the deployment infos of the contracts for the new chain.

```bash
bash deployments/write-deployment-records.sh \
  --chain-id <chainId> \
  --rpc-url "$RPC_URL"
```

This reads `broadcast/<Script>.s.sol/<chainId>/run-latest.json` and maps each
deployed contract address to its transaction hash and block number, covering
all the shapes a Nick Factory deployment can take in the broadcast file:

- transactions recorded as `CREATE2` with a top-level `contractAddress` (forge
  special-cases the canonical CREATE2 deployer proxy),
- factory `CALL` transactions whose created contract is listed under
  `additionalContracts[]`,
- factory `CALL` transactions with no recorded address, in which case the
  CREATE2 address is recomputed from the calldata (`salt ++ creationBytecode`)
  via `cast create2`.

It then fills `txHash`, `blockNumber`, and `rpcUrlUsed` for records with
`status: "deployed"` and `txHash: null`. Records with
`status: "already-deployed"` are left unchanged.

---

## Manual deployment via `cast send`

All contracts can also be deployed manually via Foundry `cast` by sending `salt + creationBytecode` as calldata to the Nick Factory. The salt and creation bytecodes are in the [`contracts.json`](./contracts.json) file.

```bash
# Generic pattern — send (salt ++ creationBytecode) to Nick Factory
cast send 0x4e59b44847b379578588920cA78FbF26c0B4956C \
  "$(cast concat-hex $SALT $CREATION_BYTECODE)" \
  --rpc-url $RPC_URL \
  --private-key $DEPLOYER_PK
```

**Verify each deployment:**

```bash
# Should return non-empty bytecode
cast code 0x2300000A84D25dF63081feAa37ba6b62C4c89a30 --rpc-url $RPC_URL
cast code 0x2302222D55e2087a5e092E57e1D35Ed24C4123E3 --rpc-url $RPC_URL
cast code 0x000000000066093407b6704B89793beFfD0D8F00 --rpc-url $RPC_URL
cast code 0x0000005aD606bcFEF9Ea6D0BbE5b79847054BcD7 --rpc-url $RPC_URL
```

### Bytecode Comparison

After deployment, verify the on-chain bytecode matches `./contracts.json`.

For the LSP23 factories and the post-deployment modules, run the command below from the `deployments/` folder. Replace `LSP23LinkedContractsFactory` with the name of the contract to check, for example `LSP23LinkedContractsFactoryV2`.

```bash
ON_CHAIN=$(cast code $CONTRACT_ADDRESS --rpc-url $RPC_URL)
EXPECTED=$(python3 -c "import json; print(json.load(open('./contracts.json'))['LSP23LinkedContractsFactory']['bytecode'])")
[ "$ON_CHAIN" = "$EXPECTED" ] && echo "Bytecode matches" || echo "Bytecode mismatch"
```

For implementation contracts, they are nested under `['<name>']['versions'][i]['bytecode']`.

```bash
ON_CHAIN=$(cast code $CONTRACT_ADDRESS --rpc-url $RPC_URL)
EXPECTED=$(python3 -c "import json; d=json.load(open('./contracts.json')); print(next(v for v in d['UniversalProfileInit']['versions'] if v['version']=='0.14.0')['bytecode'])")
[ "$ON_CHAIN" = "$EXPECTED" ] && echo "Bytecode matches" || echo "Bytecode mismatch"
```

## Deploying the Nick Factory

The [Nick Factory](https://github.com/Arachnid/deterministic-deployment-proxy/tree/master) contract is used to deployed the Universal Profile and Token Implementation contracts. Therefore, the Nick Factory is required to be deployed at address `0x4e59b44847b379578588920ca78fbf26c0b4956c` on the target chain.

On some target chains, the Nick Factory might not be deployed. The `deploy-nick-factory.sh` script is a convenience script that can be used to deploy it. It pre-funds the signer address and broadcast the deployment transaction.

```bash
# 1. enter the private key of the address that will broadcast the transaction
# in the `.env` file
DEPLOYER_PK=0x...

# 2. export the `.env` variables in your shell
source deployments/.env

# 3. run the script from the repository root
bash deployments/deploy-nick-factory.sh
```

## Script deployment flow

The diagram below illustrate the sequence when deploying new contracts to a new EVM chain via the Foundry scripts.

1. Ensure the target chain is listed in `chains-mainnet.json` or `chains-testnet.json` with a `slug` field.
2. Run the desired deploy script with `--broadcast` (optionally dry-run first without `--broadcast`).
3. During broadcast, `DeploymentRecorder` writes one JSON record per contract under `deployments/chains/<network>/<slug>/`.
4. Foundry stores transaction receipts in `broadcast/<Script>.s.sol/<chainId>/run-latest.json`.
5. Run `write-deployment-records.sh` to fill `txHash`, `blockNumber`, and `rpcUrlUsed` from the broadcast file.
6. Verify contracts on block explorers (see [step 5](#5---verify-the-contract-on-block-explorer-with-the-standard-json-input)).

```mermaid
flowchart LR
    forgeScript["forge script --broadcast"] --> recorder["DeploymentRecorder (Solidity)"]
    recorder -->|"writes base record (txHash: null)"| recordFile["deployments/chains/mainnet/arbitrum-one/deploy-X-v0.14.0.json"]
    forgeScript -->|receipts| broadcastFile["broadcast/.../run-latest.json"]
    enrich["write-deployment-records.sh"] --> broadcastFile
    enrich -->|"fills txHash, blockNumber, rpcUrlUsed"| recordFile
```

---

## Notes & caveats

- **Editing a contract changes its address.** Any source change alters the
  metadata hash → different bytecode → different `CREATE2` address. Freeze the
  sources before deploying widely.
- **zkSync-stack chains** (zkSync Era `324`, Sophon `50104`, Lens `232`) cannot
  reproduce the same address (different derivation + zksolc). Excluded.
- **EIP-155-strict chains** may reject the Nick Factory presigned tx; if the
  factory can't be deployed there, the chain can't be supported.
- **Non-Etherscan/Blockscout/Sourcify explorers** (OKLink, Subscan, Teloscan,
  Ronin) must be verified manually.
- `forge verify-contract` is **not** used here for the legacy contracts because
  it recompiles the current project to build the payload; it cannot submit an
  archived standard JSON input. The `curl` submissions above are what let you
  verify a contract whose sources are not in this repo.

---

## Further Reading

- [LSP-23 Linked Contracts Factory spec](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-23-LinkedContractsFactory.md)
- [LSP23 modules README](../packages/lsp23-contracts/contracts/modules/README.md)
- [PostDeploymentModule (Init) deployment guide](../packages/lsp23-contracts/contracts/modules/deployment-UP-init-module.md)
- [PostDeploymentModule deployment guide](../packages/lsp23-contracts/contracts/modules/deployment-UP-module.md)
- [Nick Factory / Deterministic Deployment Proxy](https://github.com/Arachnid/deterministic-deployment-proxy)
