import 'dotenv/config';
import type { HardhatUserConfig } from 'hardhat/config';
import hardhatToolboxMochaEthers from '@nomicfoundation/hardhat-toolbox-mocha-ethers';
import hardhatIgnitionEthers from '@nomicfoundation/hardhat-ignition-ethers';
import hardhatPackager from '@lukso/hardhat-packager-v3';
import hardhatVerifyBalance from '@lukso/hardhat-verify-balance';
import natspecDocsPlugin from '@lukso/hardhat-natspec-docs';

const config: HardhatUserConfig = {
  plugins: [
    hardhatToolboxMochaEthers,
    hardhatIgnitionEthers,
    hardhatPackager,
    hardhatVerifyBalance,
    natspecDocsPlugin,
  ],
  natspecDocs: {
    outputDir: 'docs',
    include: ['contracts/**/*'],
    exclude: ['contracts/Mocks/**/*', 'contracts/mock/**/*', 'contracts/foundry_artifacts/**/*'],
    runOnCompile: false,
  },
  packager: {
    contracts: [
      // Base
      'LSP8IdentifiableDigitalAsset',
      'LSP8IdentifiableDigitalAssetInitAbstract',

      // Extensions
      'LSP8MintableAbstract',
      'LSP8MintableInitAbstract',
      'LSP8Burnable',
      'LSP8BurnableInitAbstract',
      'LSP8CappedBalanceAbstract',
      'LSP8CappedBalanceInitAbstract',
      'LSP8CappedSupplyAbstract',
      'LSP8CappedSupplyInitAbstract',
      'LSP8NonTransferableAbstract',
      'LSP8NonTransferableInitAbstract',
      'LSP8Enumerable',
      'LSP8EnumerableInitAbstract',
      'LSP8RevokableAbstract',
      'LSP8RevokableInitAbstract',
      'LSP8Votes',
      'LSP8VotesInitAbstract',

      // Interfaces
      'IAccessControlExtended',
      'ILSP8IdentifiableDigitalAsset',
      'ILSP8Mintable',
      'ILSP8CappedBalance',
      'ILSP8CappedSupply',
      'ILSP8NonTransferable',
      'ILSP8Revokable',

      // Presets
      'LSP8Mintable',
      'LSP8MintableInit',
      'LSP8CustomizableToken',
      'LSP8CustomizableTokenInit',
    ],
  },
  networks: {
    luksoTestnet: {
      type: 'http',
      url: 'https://rpc.testnet.lukso.network',
      chainId: 4201,
      accounts: process.env.CONTRACT_DEPLOYER_TESTNET_PK
        ? [process.env.CONTRACT_DEPLOYER_TESTNET_PK]
        : undefined,
    },
    luksoMainnet: {
      type: 'http',
      url: 'https://rpc.mainnet.lukso.network',
      chainId: 42,
      accounts: process.env.CONTRACT_DEPLOYER_MAINNET_PK
        ? [process.env.CONTRACT_DEPLOYER_MAINNET_PK]
        : undefined,
    },
  },
  ignition: {
    strategyConfig: {
      create2: {
        salt: '0xfeedfeedfeedfeedfeedfeedfeedfeedfeedfeedfeedfeedfeedfeedfeedfeed',
      },
    },
  },
  verify: {
    etherscan: {
      // Even if Blockscout API for LUKSO networks does not require an API key,
      // we need this config to be able to verify contracts after deployment.
      apiKey: 'no-api-key-needed',
    },
  },
  chainDescriptors: {
    4201: {
      name: 'luksoTestnet',
      blockExplorers: {
        // This is a workaround for automatic contract verification after deployment.
        // Block explorer for LUKSO networks is Blockscout. But etherscan is mentioned here
        // to allow automatic contract verification after deployment
        // (Hardhat Ignition only verifies automatically for etherscan explorers).
        etherscan: {
          name: 'LUKSO Testnet Explorer',
          url: 'https://explorer.execution.testnet.lukso.network',
          apiUrl: 'https://api.explorer.execution.testnet.lukso.network/api',
        },
      },
    },
    42: {
      name: 'luksoMainnet',
      blockExplorers: {
        // This is a workaround for automatic contract verification after deployment.
        // Block explorer for LUKSO networks is Blockscout. But etherscan is mentioned here
        // to allow automatic contract verification after deployment
        // (Hardhat Ignition only verifies automatically for etherscan explorers).
        etherscan: {
          name: 'LUKSO Mainnet Explorer',
          url: 'https://explorer.execution.mainnet.lukso.network',
          apiUrl: 'https://api.explorer.execution.mainnet.lukso.network/api',
        },
      },
    },
  },
  solidity: {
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
  },
};

export default config;
