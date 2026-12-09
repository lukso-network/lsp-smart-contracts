# LSP23 Linked Contracts Deployment Module

This folder contains modules related to the deployment of LSP23 Linked Contracts. The modules are essential for initializing and post-deploying actions for Universal Profiles.

## Modules

- **UniversalProfileInitPostDeploymentModule**: This module is responsible for the initial setup after the deployment of a Universal Profile Init contract.
  - **Standardized Address**: `0x000000000066093407b6704B89793beFfD0D8F00`
  - **Standardized Salt**: `0x12a6712f113536d8b01d99f72ce168c7e10901240d73e80eeb821d01aa4c2b1a`
  - [More Details](./deployment-UP-init-module.md)

- **UniversalProfilePostDeploymentModule**: This module is responsible for the initial setup after the deployment of a Universal Profile contract.
  - **Standardized Address**: `0x0000005aD606bcFEF9Ea6D0BbE5b79847054BcD7`
  - **Standardized Salt**: `0x42ff55d7957589c62da54a4368b10a2bc549f2038bbb6880ec6b3e0ecae2ba58`
  - [More Details](./deployment-UP-module.md)

## Additional notes

### Who can call `executePostDeployment`

`executePostDeployment(address,address,bytes)` is not restricted to a specific caller. The post-deployment modules are designed to be independent of any factory address, which is why the same modules work with every version of the LSP23 Linked Contracts Factory, on every chain.

The function relies on ownership instead of a caller check: it only takes effect while the module is the `owner()` of the Universal Profile passed as the first argument. It sets the provided data keys and values on the profile, then transfers ownership to the address passed as the second argument. From that point the module has no control over the profile, and any further call for that profile reverts.

When a profile is deployed through the LSP23 Linked Contracts Factory, the three steps happen in a single transaction: the profile is deployed with the module as its initial owner, the Key Manager is deployed, and `executePostDeployment` is called. The module only owns the profile for the duration of that transaction.

### Using the modules outside the LSP23 factory

If you use these modules from your own factory or deployment script, keep the same pattern: set the module as the owner of the profile and call `executePostDeployment` in the same transaction.

These two steps should not be split across transactions. Between them, the module owns the profile, and whoever calls `executePostDeployment` first decides the data and the new owner.

## Setup

Before deploying any of these modules, make sure that the following contracts are already deployed on the same network:

- [Nick's Factory contract](https://github.com/Arachnid/deterministic-deployment-proxy/tree/master)
- [LSP23 Linked Contracts Factory](../../README.md#deploy-the-factory-on-a-new-chain) (V2 for new profiles)
