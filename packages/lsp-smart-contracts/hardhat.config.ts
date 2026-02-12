import hardhatToolboxMochaEthers from '@nomicfoundation/hardhat-toolbox-mocha-ethers';
import natspecDocsPlugin from '@lukso/hardhat-natspec-docs';
import { task } from 'hardhat/config';
import type { SolidityUserConfig } from 'hardhat/types/config';
import type { HardhatUserConfig } from 'hardhat/config';
import { ArgumentType } from 'hardhat/types/arguments';

// Workflow temporarily disabled
// import './scripts/ci/docs-generate';

const DEFAULT_COMPILER_SETTINGS: SolidityUserConfig = {
  version: '0.8.17',
  settings: {
    optimizer: {
      enabled: true,
      /**
       * Optimize for how many times you intend to run the code.
       * Lower values will optimize more for initial deployment cost, higher
       * values will optimize more for high-frequency usage.
       * @see https://docs.soliditylang.org/en/v0.8.6/internals/optimizer.html#opcode-based-optimizer-module
       */
      runs: 1000,
    },
    outputSelection: {
      '*': {
        '*': ['storageLayout', 'devdoc', 'userdoc'],
      },
    },
  },
};

const VIA_IR_SETTINGS: SolidityUserConfig = {
  version: '0.8.24',
  settings: {
    viaIR: true,
    optimizer: {
      enabled: true,
      /**
       * Optimize for how many times you intend to run the code.
       * Lower values will optimize more for initial deployment cost, higher
       * values will optimize more for high-frequency usage.
       * @see https://docs.soliditylang.org/en/v0.8.6/internals/optimizer.html#opcode-based-optimizer-module
       */
      runs: 1000,
    },
    outputSelection: {
      '*': {
        '*': ['storageLayout', 'devdoc', 'userdoc'],
      },
    },
  },
};

const LSP7_VIA_IR_SETTINGS: SolidityUserConfig = {
  version: '0.8.28',
  settings: {
    evmVersion: 'prague',
    optimizer: {
      enabled: true,
      /**
       * Optimize for how many times you intend to run the code.
       * Lower values will optimize more for initial deployment cost, higher
       * values will optimize more for high-frequency usage.
       * @see https://docs.soliditylang.org/en/v0.8.6/internals/optimizer.html#opcode-based-optimizer-module
       */
      runs: 20000,
    },
    outputSelection: {
      '*': {
        '*': ['storageLayout', 'devdoc', 'userdoc'],
      },
    },
  },
};

const LSP8_VIA_IR_SETTINGS: SolidityUserConfig = {
  version: '0.8.28',
  settings: {
    evmVersion: 'prague',
    optimizer: {
      enabled: true,
      /**
       * Optimize for how many times you intend to run the code.
       * Lower values will optimize more for initial deployment cost, higher
       * values will optimize more for high-frequency usage.
       * @see https://docs.soliditylang.org/en/v0.8.6/internals/optimizer.html#opcode-based-optimizer-module
       */
      runs: 20000,
    },
    outputSelection: {
      '*': {
        '*': ['storageLayout', 'devdoc', 'userdoc'],
      },
    },
  },
};

const config: HardhatUserConfig = {
  plugins: [hardhatToolboxMochaEthers, natspecDocsPlugin],
  natspecDocs: {
    outputDir: 'docs',
    include: ['contracts/**/*'],
    exclude: ['contracts/Mocks/**/*'],
    runOnCompile: false, // Run manually via `hardhat docs`
  },
  solidity: {
    compilers: [DEFAULT_COMPILER_SETTINGS, LSP8_VIA_IR_SETTINGS, LSP7_VIA_IR_SETTINGS],
    overrides: {
      // @lukso dependencies
      // - @lukso/lsp4-contracts
      // ----------------------------------------
      '@lukso/lsp4-contracts/contracts/LSP4Utils.sol': VIA_IR_SETTINGS,
      // dependencies - @lukso/lsp7-contracts (main + presets)
      // -----------------------------------------------------
      '@lukso/lsp7-contracts/contracts/LSP7DigitalAsset.sol': LSP7_VIA_IR_SETTINGS,
      '@lukso/lsp7-contracts/contracts/LSP7DigitalAssetInitAbstract.sol': LSP7_VIA_IR_SETTINGS,
      '@lukso/lsp7-contracts/contracts/presets/LSP7Mintable.sol': LSP7_VIA_IR_SETTINGS,
      '@lukso/lsp7-contracts/contracts/presets/LSP7MintableInit.sol': LSP7_VIA_IR_SETTINGS,
      '@lukso/lsp7-contracts/contracts/presets/LSP7CustomizableToken.sol': LSP7_VIA_IR_SETTINGS,
      '@lukso/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol': LSP7_VIA_IR_SETTINGS,
      // dependencies - @lukso/lsp7-contracts (extension interfaces)
      // -----------------------------------------------------------
      '@lukso/lsp7-contracts/contracts/extensions/LSP7CappedBalance/ILSP7CappedBalance.sol':
        LSP7_VIA_IR_SETTINGS,
      '@lukso/lsp7-contracts/contracts/extensions/LSP7CappedSupply/ILSP7CappedSupply.sol':
        LSP7_VIA_IR_SETTINGS,
      '@lukso/lsp7-contracts/contracts/extensions/LSP7Mintable/ILSP7Mintable.sol':
        LSP7_VIA_IR_SETTINGS,
      '@lukso/lsp7-contracts/contracts/extensions/LSP7NonTransferable/ILSP7NonTransferable.sol':
        LSP7_VIA_IR_SETTINGS,
      '@lukso/lsp7-contracts/contracts/extensions/LSP7Revokable/ILSP7Revokable.sol':
        LSP7_VIA_IR_SETTINGS,
      // dependencies - @lukso/lsp7-contracts (extension modules)
      // -----------------------------------------------------------
      '@lukso/lsp7-contracts/contracts/extensions/LSP7Burnable/LSP7Burnable.sol':
        LSP7_VIA_IR_SETTINGS,
      '@lukso/lsp7-contracts/contracts/extensions/LSP7Burnable/LSP7BurnableInitAbstract.sol':
        LSP7_VIA_IR_SETTINGS,
      '@lukso/lsp7-contracts/contracts/extensions/LSP7CappedBalance/LSP7CappedBalanceAbstract.sol':
        LSP7_VIA_IR_SETTINGS,
      '@lukso/lsp7-contracts/contracts/extensions/LSP7CappedBalance/LSP7CappedBalanceInitAbstract.sol':
        LSP7_VIA_IR_SETTINGS,
      '@lukso/lsp7-contracts/contracts/extensions/LSP7CappedSupply/LSP7CappedSupplyAbstract.sol':
        LSP7_VIA_IR_SETTINGS,
      '@lukso/lsp7-contracts/contracts/extensions/LSP7CappedSupply/LSP7CappedSupplyInitAbstract.sol':
        LSP7_VIA_IR_SETTINGS,
      '@lukso/lsp7-contracts/contracts/extensions/LSP7Mintable/LSP7MintableAbstract.sol':
        LSP7_VIA_IR_SETTINGS,
      '@lukso/lsp7-contracts/contracts/extensions/LSP7Mintable/LSP7MintableInitAbstract.sol':
        LSP7_VIA_IR_SETTINGS,
      '@lukso/lsp7-contracts/contracts/extensions/LSP7NonTransferable/LSP7NonTransferableAbstract.sol':
        LSP7_VIA_IR_SETTINGS,
      '@lukso/lsp7-contracts/contracts/extensions/LSP7NonTransferable/LSP7NonTransferableInitAbstract.sol':
        LSP7_VIA_IR_SETTINGS,
      '@lukso/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7Votes.sol': LSP7_VIA_IR_SETTINGS,
      '@lukso/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol':
        LSP7_VIA_IR_SETTINGS,
      // dependencies - @lukso/lsp8-contracts (main + presets)
      // ------------------------------------------------------
      '@lukso/lsp8-contracts/contracts/LSP8IdentifiableDigitalAsset.sol': LSP8_VIA_IR_SETTINGS,
      '@lukso/lsp8-contracts/contracts/LSP8IdentifiableDigitalAssetInitAbstract.sol':
        LSP8_VIA_IR_SETTINGS,
      '@lukso/lsp8-contracts/contracts/presets/LSP8Mintable.sol': LSP8_VIA_IR_SETTINGS,
      '@lukso/lsp8-contracts/contracts/presets/LSP8MintableInit.sol': LSP8_VIA_IR_SETTINGS,
      '@lukso/lsp8-contracts/contracts/presets/LSP8CustomizableToken.sol': LSP8_VIA_IR_SETTINGS,
      '@lukso/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol': LSP8_VIA_IR_SETTINGS,
      // dependencies - @lukso/lsp8-contracts (extension interfaces)
      // ------------------------------------------------------------
      '@lukso/lsp8-contracts/contracts/extensions/LSP8Mintable/ILSP8Mintable.sol':
        LSP8_VIA_IR_SETTINGS,
      '@lukso/lsp8-contracts/contracts/extensions/LSP8CappedBalance/ILSP8CappedBalance.sol':
        LSP8_VIA_IR_SETTINGS,
      '@lukso/lsp8-contracts/contracts/extensions/LSP8CappedSupply/ILSP8CappedSupply.sol':
        LSP8_VIA_IR_SETTINGS,
      '@lukso/lsp8-contracts/contracts/extensions/LSP8NonTransferable/ILSP8NonTransferable.sol':
        LSP8_VIA_IR_SETTINGS,
      '@lukso/lsp8-contracts/contracts/extensions/LSP8Revokable/ILSP8Revokable.sol':
        LSP8_VIA_IR_SETTINGS,
      // dependencies - @lukso/lsp8-contracts (extension modules)
      // ------------------------------------------------------------
      '@lukso/lsp8-contracts/contracts/extensions/LSP8Burnable/LSP8Burnable.sol':
        LSP8_VIA_IR_SETTINGS,
      '@lukso/lsp8-contracts/contracts/extensions/LSP8Burnable/LSP8BurnableInitAbstract.sol':
        LSP8_VIA_IR_SETTINGS,
      '@lukso/lsp8-contracts/contracts/extensions/LSP8Mintable/LSP8MintableAbstract.sol':
        LSP8_VIA_IR_SETTINGS,
      '@lukso/lsp8-contracts/contracts/extensions/LSP8Mintable/LSP8MintableInitAbstract.sol':
        LSP8_VIA_IR_SETTINGS,
      '@lukso/lsp8-contracts/contracts/extensions/LSP8CappedBalance/LSP8CappedBalanceAbstract.sol':
        LSP8_VIA_IR_SETTINGS,
      '@lukso/lsp8-contracts/contracts/extensions/LSP8CappedBalance/LSP8CappedBalanceInitAbstract.sol':
        LSP8_VIA_IR_SETTINGS,
      '@lukso/lsp8-contracts/contracts/extensions/LSP8CappedSupply/LSP8CappedSupplyAbstract.sol':
        LSP8_VIA_IR_SETTINGS,
      '@lukso/lsp8-contracts/contracts/extensions/LSP8CappedSupply/LSP8CappedSupplyInitAbstract.sol':
        LSP8_VIA_IR_SETTINGS,
      '@lukso/lsp8-contracts/contracts/extensions/LSP8NonTransferable/LSP8NonTransferableAbstract.sol':
        LSP8_VIA_IR_SETTINGS,
      '@lukso/lsp8-contracts/contracts/extensions/LSP8NonTransferable/LSP8NonTransferableInitAbstract.sol':
        LSP8_VIA_IR_SETTINGS,
      '@lukso/lsp8-contracts/contracts/extensions/LSP8Enumerable/LSP8Enumerable.sol':
        LSP8_VIA_IR_SETTINGS,
      '@lukso/lsp8-contracts/contracts/extensions/LSP8Enumerable/LSP8EnumerableInitAbstract.sol':
        LSP8_VIA_IR_SETTINGS,
      '@lukso/lsp8-contracts/contracts/extensions/LSP8Votes/LSP8Votes.sol': LSP8_VIA_IR_SETTINGS,
      '@lukso/lsp8-contracts/contracts/extensions/LSP8Votes/LSP8VotesConstants.sol':
        LSP8_VIA_IR_SETTINGS,
      '@lukso/lsp8-contracts/contracts/extensions/LSP8Votes/LSP8VotesInitAbstract.sol':
        LSP8_VIA_IR_SETTINGS,
      // imports into lsp-smart-contracts package
      // - LSP4
      // ----------------------------------------
      'contracts/LSP4DigitalAssetMetadata/LSP4Utils.sol': VIA_IR_SETTINGS,
      // - LSP7 (main + presets)
      // ----------------------------------------
      'contracts/LSP7DigitalAsset/LSP7DigitalAsset.sol': LSP7_VIA_IR_SETTINGS,
      'contracts/LSP7DigitalAsset/LSP7DigitalAssetInitAbstract.sol': LSP7_VIA_IR_SETTINGS,
      'contracts/LSP7DigitalAsset/presets/LSP7Mintable.sol': LSP7_VIA_IR_SETTINGS,
      'contracts/LSP7DigitalAsset/presets/LSP7MintableInit.sol': LSP7_VIA_IR_SETTINGS,
      'contracts/LSP7DigitalAsset/presets/LSP7CustomizableToken.sol': LSP7_VIA_IR_SETTINGS,
      'contracts/LSP7DigitalAsset/presets/LSP7CustomizableTokenInit.sol': LSP7_VIA_IR_SETTINGS,
      // - LSP7 (extensions interfaces)
      // ----------------------------------------
      'contracts/LSP7DigitalAsset/extensions/LSP7Mintable/ILSP7Mintable.sol': LSP7_VIA_IR_SETTINGS,
      'contracts/LSP7DigitalAsset/extensions/LSP7CappedSupply/ILSP7CappedSupply.sol':
        LSP7_VIA_IR_SETTINGS,
      'contracts/LSP7DigitalAsset/extensions/LSP7CappedBalance/ILSP7CappedBalance.sol':
        LSP7_VIA_IR_SETTINGS,
      'contracts/LSP7DigitalAsset/extensions/LSP7NonTransferable/ILSP7NonTransferable.sol':
        LSP7_VIA_IR_SETTINGS,
      'contracts/LSP7DigitalAsset/extensions/LSP7Revokable/ILSP7Revokable.sol':
        // - LSP7 (extensions modules)
        // ----------------------------------------
        LSP7_VIA_IR_SETTINGS,
      'contracts/LSP7DigitalAsset/extensions/LSP7Burnable/LSP7Burnable.sol': LSP7_VIA_IR_SETTINGS,
      'contracts/LSP7DigitalAsset/extensions/LSP7Burnable/LSP7BurnableInitAbstract.sol':
        LSP7_VIA_IR_SETTINGS,
      'contracts/LSP7DigitalAsset/extensions/LSP7CappedBalance/LSP7CappedBalanceAbstract.sol':
        LSP7_VIA_IR_SETTINGS,
      'contracts/LSP7DigitalAsset/extensions/LSP7CappedBalance/LSP7CappedBalanceInitAbstract.sol':
        LSP7_VIA_IR_SETTINGS,
      'contracts/LSP7DigitalAsset/extensions/LSP7CappedSupply/LSP7CappedSupplyAbstract.sol':
        LSP7_VIA_IR_SETTINGS,
      'contracts/LSP7DigitalAsset/extensions/LSP7CappedSupply/LSP7CappedSupplyInitAbstract.sol':
        LSP7_VIA_IR_SETTINGS,
      'contracts/LSP7DigitalAsset/extensions/LSP7Mintable/LSP7MintableAbstract.sol':
        LSP7_VIA_IR_SETTINGS,
      'contracts/LSP7DigitalAsset/extensions/LSP7Mintable/LSP7MintableInitAbstract.sol':
        LSP7_VIA_IR_SETTINGS,
      'contracts/LSP7DigitalAsset/extensions/LSP7NonTransferable/LSP7NonTransferableAbstract.sol':
        LSP7_VIA_IR_SETTINGS,
      'contracts/LSP7DigitalAsset/extensions/LSP7NonTransferable/LSP7NonTransferableInitAbstract.sol':
        LSP7_VIA_IR_SETTINGS,
      'contracts/LSP7DigitalAsset/extensions/LSP7Revokable/LSP7RevokableAbstract.sol':
        LSP7_VIA_IR_SETTINGS,
      'contracts/LSP7DigitalAsset/extensions/LSP7Revokable/LSP7RevokableInitAbstract.sol':
        LSP7_VIA_IR_SETTINGS,
      'contracts/LSP7DigitalAsset/extensions/LSP7Votes/LSP7Votes.sol': LSP7_VIA_IR_SETTINGS,
      'contracts/LSP7DigitalAsset/extensions/LSP7Votes/LSP7VotesInitAbstract.sol':
        LSP7_VIA_IR_SETTINGS,
      // - LSP8 (main + presets)
      // ----------------------------------------
      'contracts/LSP8IdentifiableDigitalAsset/LSP8IdentifiableDigitalAsset.sol':
        LSP8_VIA_IR_SETTINGS,
      'contracts/LSP8IdentifiableDigitalAsset/LSP8IdentifiableDigitalAssetInitAbstract.sol':
        LSP8_VIA_IR_SETTINGS,
      'contracts/LSP8IdentifiableDigitalAsset/presets/LSP8Mintable.sol': LSP8_VIA_IR_SETTINGS,
      'contracts/LSP8IdentifiableDigitalAsset/presets/LSP8MintableInit.sol': LSP8_VIA_IR_SETTINGS,
      'contracts/LSP8IdentifiableDigitalAsset/presets/LSP8CustomizableToken.sol':
        LSP8_VIA_IR_SETTINGS,
      'contracts/LSP8IdentifiableDigitalAsset/presets/LSP8CustomizableTokenInit.sol':
        LSP8_VIA_IR_SETTINGS,
      // - LSP8 (extension interfaces)
      // ----------------------------------------
      'contracts/LSP8IdentifiableDigitalAsset/extensions/LSP8CappedBalance/ILSP8CappedBalance.sol':
        LSP8_VIA_IR_SETTINGS,
      'contracts/LSP8IdentifiableDigitalAsset/extensions/LSP8CappedSupply/ILSP8CappedSupply.sol':
        LSP8_VIA_IR_SETTINGS,
      'contracts/LSP8IdentifiableDigitalAsset/extensions/LSP8Mintable/ILSP8Mintable.sol':
        LSP8_VIA_IR_SETTINGS,
      'contracts/LSP8IdentifiableDigitalAsset/extensions/LSP8NonTransferable/ILSP8NonTransferable.sol':
        LSP8_VIA_IR_SETTINGS,
      'contracts/LSP8IdentifiableDigitalAsset/extensions/LSP8Revokable/ILSP8Revokable.sol':
        LSP8_VIA_IR_SETTINGS,
      // - LSP8 (extension modules)
      // ----------------------------------------
      'contracts/LSP8IdentifiableDigitalAsset/extensions/LSP8Burnable/LSP8Burnable.sol':
        LSP8_VIA_IR_SETTINGS,
      'contracts/LSP8IdentifiableDigitalAsset/extensions/LSP8Burnable/LSP8BurnableInitAbstract.sol':
        LSP8_VIA_IR_SETTINGS,
      'contracts/LSP8IdentifiableDigitalAsset/extensions/LSP8CappedSupply/LSP8CappedSupply.sol':
        LSP8_VIA_IR_SETTINGS,
      'contracts/LSP8IdentifiableDigitalAsset/extensions/LSP8CappedSupply/LSP8CappedSupplyInitAbstract.sol':
        LSP8_VIA_IR_SETTINGS,
      'contracts/LSP8IdentifiableDigitalAsset/extensions/LSP8CappedBalance/LSP8CappedBalance.sol':
        LSP8_VIA_IR_SETTINGS,
      'contracts/LSP8IdentifiableDigitalAsset/extensions/LSP8CappedBalance/LSP8CappedBalanceInitAbstract.sol':
        LSP8_VIA_IR_SETTINGS,
      'contracts/LSP8IdentifiableDigitalAsset/extensions/LSP8Revokable/LSP8RevokableAbstract.sol':
        LSP8_VIA_IR_SETTINGS,
      'contracts/LSP8IdentifiableDigitalAsset/extensions/LSP8Revokable/LSP8RevokableInitAbstract.sol':
        LSP8_VIA_IR_SETTINGS,
      'contracts/LSP8IdentifiableDigitalAsset/extensions/LSP8Enumerable/LSP8Enumerable.sol':
        LSP8_VIA_IR_SETTINGS,
      'contracts/LSP8IdentifiableDigitalAsset/extensions/LSP8Enumerable/LSP8EnumerableInitAbstract.sol':
        LSP8_VIA_IR_SETTINGS,
      'contracts/LSP8IdentifiableDigitalAsset/extensions/LSP8Votes/LSP8Votes.sol':
        LSP8_VIA_IR_SETTINGS,
      'contracts/LSP8IdentifiableDigitalAsset/extensions/LSP8Votes/LSP8VotesInitAbstract.sol':
        LSP8_VIA_IR_SETTINGS,
      // Mock contracts for testing
      // ----------------------------------------
      'contracts/Mocks/Tokens/LSP7CappedSupplyTester.sol': LSP7_VIA_IR_SETTINGS,
      'contracts/Mocks/Tokens/LSP7CappedSupplyInitTester.sol': LSP7_VIA_IR_SETTINGS,
      'contracts/Mocks/Tokens/LSP7Tester.sol': LSP7_VIA_IR_SETTINGS,
      'contracts/Mocks/Tokens/LSP7InitTester.sol': LSP7_VIA_IR_SETTINGS,
      'contracts/Mocks/Tokens/LSP7MintWhenDeployed.sol': LSP7_VIA_IR_SETTINGS,
      'contracts/Mocks/Tokens/LSP8BurnableInitTester.sol': LSP8_VIA_IR_SETTINGS,
      'contracts/Mocks/Tokens/LSP8BurnableTester.sol': LSP8_VIA_IR_SETTINGS,
      'contracts/Mocks/Tokens/LSP8CappedSupplyInitTester.sol': LSP8_VIA_IR_SETTINGS,
      'contracts/Mocks/Tokens/LSP8CappedSupplyTester.sol': LSP8_VIA_IR_SETTINGS,
      'contracts/Mocks/Tokens/LSP8EnumerableInitTester.sol': LSP8_VIA_IR_SETTINGS,
      'contracts/Mocks/Tokens/LSP8EnumerableTester.sol': LSP8_VIA_IR_SETTINGS,
      'contracts/Mocks/Tokens/LSP8InitTester.sol': LSP8_VIA_IR_SETTINGS,
      'contracts/Mocks/Tokens/LSP8Tester.sol': LSP8_VIA_IR_SETTINGS,
      'contracts/Mocks/Tokens/LSP8TransferOwnerChange.sol': LSP8_VIA_IR_SETTINGS,
    },
  },
  tasks: [
    task(
      'gas-benchmark',
      'Benchmark gas usage of the smart contracts based on predefined scenarios',
    )
      .addOption({
        name: 'compare',
        description:
          'The `.json` file that contains the gas costs of the currently compiled contracts (e.g: current working branch)',
        type: ArgumentType.FILE,
        defaultValue: 'gas_benchmark_after.json',
      })
      .addOption({
        name: 'against',
        description:
          'The `.json` file that contains the gas costs to compare against (e.g: the `develop` branch)',
        type: ArgumentType.FILE,
        defaultValue: 'gas_benchmark_before.json',
      })
      .setAction(() => import('./tasks/gas-benchmark.js'))
      .build(),
  ],
};

export default config;
