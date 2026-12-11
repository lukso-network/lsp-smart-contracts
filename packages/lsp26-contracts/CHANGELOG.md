# Changelog

## [0.2.4](https://github.com/lukso-network/lsp-smart-contracts/compare/lsp26-contracts-v0.2.3...lsp26-contracts-v0.2.4) (2026-12-11)


### Bug Fixes

* remove `truffle-hdwallet` from dependency tree, cleanup and upgrade dependencies ([#1165](https://github.com/lukso-network/lsp-smart-contracts/issues/1165)) ([cf36bce](https://github.com/lukso-network/lsp-smart-contracts/commit/cf36bce37f4eb9b9dfcfdaf4b3803a9ef7845b21))

## [0.2.3](https://github.com/lukso-network/lsp-smart-contracts/compare/lsp26-contracts-v0.2.2...lsp26-contracts-v0.2.3) (2026-05-25)


### Bug Fixes

* add repository field to all child package.json files ([6d1265e](https://github.com/lukso-network/lsp-smart-contracts/commit/6d1265e772eae52aa321fa06e9e0a6863e6ea91d))

## [0.2.2](https://github.com/lukso-network/lsp-smart-contracts/compare/lsp26-contracts-v0.2.1...lsp26-contracts-v0.2.2) (2026-05-25)


### Bug Fixes

* repair broken imports in release scripts ([4b4c931](https://github.com/lukso-network/lsp-smart-contracts/commit/4b4c931dda5eb0d1b2b8d286c916484abdeade2e))

## [0.2.1](https://github.com/lukso-network/lsp-smart-contracts/compare/lsp26-contracts-v0.2.0...lsp26-contracts-v0.2.1) (2026-05-25)


### Bug Fixes

* bump intra-workspace @lukso/* deps to current versions ([89e8341](https://github.com/lukso-network/lsp-smart-contracts/commit/89e83416a077d24cc76b55ade11ecc0d98bd76b4))

## [0.2.0](https://github.com/lukso-network/lsp-smart-contracts/compare/lsp26-contracts-v0.1.7...lsp26-contracts-v0.2.0) (2026-05-21)


### Features

* create hardhat-packager plugin ([21ba47c](https://github.com/lukso-network/lsp-smart-contracts/commit/21ba47c0490b36cf3dadc29f174138e247b477f5))
* upgrade dependencies and Hardhat version to v3 ([32cbc59](https://github.com/lukso-network/lsp-smart-contracts/commit/32cbc5929774bcf58b48414c697325a6ee7c6b39))


### Bug Fixes

* resolve `solidity-bytes-utils` dependency to `0.8.4` to remove trufflehd-wallet and other vulnerabilities in dependencies ([cbe21e9](https://github.com/lukso-network/lsp-smart-contracts/commit/cbe21e99ec3b6a74136c17cc364f3d00f6ddd37b))

## [0.1.7](https://github.com/lukso-network/lsp-smart-contracts/compare/lsp26-contracts-v0.1.6...lsp26-contracts-v0.1.7) (2025-06-19)

### Bug Fixes

- upgrade nodejs to v22 to fix failed release CI ([93e19e6](https://github.com/lukso-network/lsp-smart-contracts/commit/93e19e6849e7587822fa353ec3c8dac5632039b5))

## [0.1.6](https://github.com/lukso-network/lsp-smart-contracts/compare/lsp26-contracts-v0.1.5...lsp26-contracts-v0.1.6) (2025-06-19)

### Bug Fixes

- order of exports to allow exporting constants + abi from CJS and ESM ([823a24f](https://github.com/lukso-network/lsp-smart-contracts/commit/823a24f433312250b3116054b3bfbe9dc8ad314d))

## [0.1.5](https://github.com/lukso-network/lsp-smart-contracts/compare/lsp26-contracts-v0.1.4...lsp26-contracts-v0.1.5) (2025-06-19)

### Bug Fixes

- fix release process to include `artifacts/*.json` folder ([ab58e3d](https://github.com/lukso-network/lsp-smart-contracts/commit/ab58e3da2300bb6032cc90a51fe6a7762b3ae068))

## [0.1.4](https://github.com/lukso-network/lsp-smart-contracts/compare/lsp26-contracts-v0.1.3...lsp26-contracts-v0.1.4) (2025-06-18)

### Bug Fixes

- abi exports for up, lsp16 & lsp23 packages ([4486fdb](https://github.com/lukso-network/lsp-smart-contracts/commit/4486fdb59bc7b460919a8c751a1ff718abcde926))

## [0.1.3](https://github.com/lukso-network/lsp-smart-contracts/compare/lsp26-contracts-v0.1.2...lsp26-contracts-v0.1.3) (2025-04-19)

### Bug Fixes

- adjust build to export without errors Typescript typed ABIs from `@lukso/lsp26-contracts` package ([9365fb1](https://github.com/lukso-network/lsp-smart-contracts/commit/9365fb183e191d5427f313e715834f700fe21eb7))
- error when importing `/types` folder from packages ([a4ac079](https://github.com/lukso-network/lsp-smart-contracts/commit/a4ac079e8ee06d14f0a2c2b042c5cf9c178c32fb))

## [0.1.2](https://github.com/lukso-network/lsp-smart-contracts/compare/lsp26-contracts-v0.1.1...lsp26-contracts-v0.1.2) (2025-01-14)

### Bug Fixes

- installation instructions in README ([3390a6f](https://github.com/lukso-network/lsp-smart-contracts/commit/3390a6fe659efecb0c6c12e88263c1996d714fae))

## [0.1.1](https://github.com/lukso-network/lsp-smart-contracts/compare/lsp26-contracts-v0.1.0...lsp26-contracts-v0.1.1) (2025-01-13)

### Bug Fixes

- dependencies and build to trigger 0.16.1 patch release ([ce2e962](https://github.com/lukso-network/lsp-smart-contracts/commit/ce2e962741f8e18cabd15f786fffd2229ff41ab0))

## [0.1.0](https://github.com/lukso-network/lsp-smart-contracts/compare/lsp26-contracts-v0.1.0...lsp26-contracts-v0.1.0) (2025-01-13)

### Features

- create and test `LSP26FollowingSystem` ([6c7b4cf](https://github.com/lukso-network/lsp-smart-contracts/commit/6c7b4cf7bcd042d6b2dd693bfe5fdbbc8b867516))

### Miscellaneous Chores

- release 0.12.0 ([fbbec61](https://github.com/lukso-network/lsp-smart-contracts/commit/fbbec6199c6351721acedb35110fc1cc7bbb65ad))
- release 0.13.0 ([#817](https://github.com/lukso-network/lsp-smart-contracts/issues/817)) ([1bd2f5f](https://github.com/lukso-network/lsp-smart-contracts/commit/1bd2f5f699ecdbef857527cdac50df50dc051002))
- release lsp-smart-contracts 0.15.0 ([fbbd048](https://github.com/lukso-network/lsp-smart-contracts/commit/fbbd0484aa8208fec06d639e44d864c66650edbd))
- release lsp-smart-contracts 0.15.0-rc.1 ([1ac4013](https://github.com/lukso-network/lsp-smart-contracts/commit/1ac4013b943d0d316005511e3c70cb2751864de7))
- release lsp-smart-contracts 0.15.0-rc.2 ([138f2bb](https://github.com/lukso-network/lsp-smart-contracts/commit/138f2bb132bd98d600f3bd408acf8eca3b978402))
- release lsp-smart-contracts 0.15.0-rc.3 ([83584f2](https://github.com/lukso-network/lsp-smart-contracts/commit/83584f2b62e1b317ca3687adff85e53ce0b90f42))
- release lsp-smart-contracts 0.15.0-rc.4 ([adac8fe](https://github.com/lukso-network/lsp-smart-contracts/commit/adac8fe1df9b962dbb648d40c5c70de561fe7f88))
- release lsp-smart-contracts 0.15.0-rc.5 ([a314f08](https://github.com/lukso-network/lsp-smart-contracts/commit/a314f08fbabf7b166aca4d2212a69ae444405155))
