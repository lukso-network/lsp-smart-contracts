<!-- This file is auto-generated. Do not edit! -->
<!-- Check `@lukso-network/lsp-smart-contracts/CONTRIBUTING.md#solidity-code-comments` for more information. -->

# LSP23LinkedContractsFactoryV2

:::info Standard Specifications

[`LSP-23-LinkedContractsFactory`](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-23-LinkedContractsFactory.md)

:::
:::info Solidity implementation

[`LSP23LinkedContractsFactoryV2.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp23-contracts/contracts/LSP23LinkedContractsFactory-v2.sol)

:::

Includes the primary initialization calldata in the salt used to predict and deploy ERC1167 proxies. The secondary proxy salt derives from the primary proxy address, so both addresses commit to the primary initialization calldata.

## Public Methods

Public methods are accessible externally from users, allowing interaction with this function from dApps or other smart contracts.
When marked as 'public', a method can be called both externally and internally, on the other hand, when marked as 'external', a method can only be called externally.

### computeAddresses

:::note References

- Specification details: [**LSP-23-LinkedContractsFactory**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-23-LinkedContractsFactory.md#computeaddresses)
- Solidity implementation: [`LSP23LinkedContractsFactoryV2.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp23-contracts/contracts/LSP23LinkedContractsFactory-v2.sol)
- Function signature: `computeAddresses(ILSP23LinkedContractsFactory.PrimaryContractDeployment,ILSP23LinkedContractsFactory.SecondaryContractDeployment,address,bytes)`
- Function selector: `0xdd5940f3`

:::

```solidity
function computeAddresses(
  struct ILSP23LinkedContractsFactory.PrimaryContractDeployment primaryContractDeployment,
  struct ILSP23LinkedContractsFactory.SecondaryContractDeployment secondaryContractDeployment,
  address postDeploymentModule,
  bytes postDeploymentModuleCalldata
)
  external view
  returns (address primaryContractAddress, address secondaryContractAddress);
```

Computes the addresses of a primary contract and a secondary linked contract

#### Parameters

| Name                           |                               Type                                | Description                                                                                                                                                  |
| ------------------------------ | :---------------------------------------------------------------: | ------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `primaryContractDeployment`    |  `struct ILSP23LinkedContractsFactory.PrimaryContractDeployment`  | Contains the needed parameter to deploy the primary contract. (`salt`, `fundingAmount`, `creationBytecode`)                                                  |
| `secondaryContractDeployment`  | `struct ILSP23LinkedContractsFactory.SecondaryContractDeployment` | Contains the needed parameter to deploy the secondary contract. (`fundingAmount`, `creationBytecode`, `addPrimaryContractAddress`, `extraConstructorParams`) |
| `postDeploymentModule`         |                             `address`                             | The optional module to be executed after deployment                                                                                                          |
| `postDeploymentModuleCalldata` |                              `bytes`                              | The data to be passed to the post deployment module                                                                                                          |

#### Returns

| Name                       |   Type    | Description                                     |
| -------------------------- | :-------: | ----------------------------------------------- |
| `primaryContractAddress`   | `address` | The address of the deployed primary contract.   |
| `secondaryContractAddress` | `address` | The address of the deployed secondary contract. |

<br/>

### computeERC1167Addresses

:::note References

- Specification details: [**LSP-23-LinkedContractsFactory**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-23-LinkedContractsFactory.md#computeerc1167addresses)
- Solidity implementation: [`LSP23LinkedContractsFactoryV2.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp23-contracts/contracts/LSP23LinkedContractsFactory-v2.sol)
- Function signature: `computeERC1167Addresses(ILSP23LinkedContractsFactory.PrimaryContractDeploymentInit,ILSP23LinkedContractsFactory.SecondaryContractDeploymentInit,address,bytes)`
- Function selector: `0x72b19d36`

:::

```solidity
function computeERC1167Addresses(
  struct ILSP23LinkedContractsFactory.PrimaryContractDeploymentInit primaryContractDeploymentInit,
  struct ILSP23LinkedContractsFactory.SecondaryContractDeploymentInit secondaryContractDeploymentInit,
  address postDeploymentModule,
  bytes postDeploymentModuleCalldata
)
  external view
  returns (address primaryContractAddress, address secondaryContractAddress);
```

Computes the addresses of a primary and a secondary linked contracts ERC1167 proxies to be created

#### Parameters

| Name                              |                                 Type                                  | Description                                                                                                                                                                                            |
| --------------------------------- | :-------------------------------------------------------------------: | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `primaryContractDeploymentInit`   |  `struct ILSP23LinkedContractsFactory.PrimaryContractDeploymentInit`  | Contains the needed parameters to deploy a primary proxy contract. (`salt`, `fundingAmount`, `implementationContract`, `initializationCalldata`)                                                       |
| `secondaryContractDeploymentInit` | `struct ILSP23LinkedContractsFactory.SecondaryContractDeploymentInit` | Contains the needed parameters to deploy the secondary proxy contract. (`fundingAmount`, `implementationContract`, `initializationCalldata`, `addPrimaryContractAddress`, `extraInitializationParams`) |
| `postDeploymentModule`            |                               `address`                               | The optional module to be executed after deployment.                                                                                                                                                   |
| `postDeploymentModuleCalldata`    |                                `bytes`                                | The data to be passed to the post deployment module.                                                                                                                                                   |

#### Returns

| Name                       |   Type    | Description                                          |
| -------------------------- | :-------: | ---------------------------------------------------- |
| `primaryContractAddress`   | `address` | The address of the deployed primary contract proxy   |
| `secondaryContractAddress` | `address` | The address of the deployed secondary contract proxy |

<br/>

### deployContracts

:::note References

- Specification details: [**LSP-23-LinkedContractsFactory**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-23-LinkedContractsFactory.md#deploycontracts)
- Solidity implementation: [`LSP23LinkedContractsFactoryV2.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp23-contracts/contracts/LSP23LinkedContractsFactory-v2.sol)
- Function signature: `deployContracts(ILSP23LinkedContractsFactory.PrimaryContractDeployment,ILSP23LinkedContractsFactory.SecondaryContractDeployment,address,bytes)`
- Function selector: `0x754b86b5`

:::

```solidity
function deployContracts(
  struct ILSP23LinkedContractsFactory.PrimaryContractDeployment primaryContractDeployment,
  struct ILSP23LinkedContractsFactory.SecondaryContractDeployment secondaryContractDeployment,
  address postDeploymentModule,
  bytes postDeploymentModuleCalldata
)
  external payable
  returns (address primaryContractAddress, address secondaryContractAddress);
```

_Contracts deployed. Contract Address: `primaryContractAddress`. Primary Contract Address: `primaryContractAddress`_

Deploys a primary and a secondary linked contract.

#### Parameters

| Name                           |                               Type                                | Description                                                                                                                                                  |
| ------------------------------ | :---------------------------------------------------------------: | ------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `primaryContractDeployment`    |  `struct ILSP23LinkedContractsFactory.PrimaryContractDeployment`  | Contains the needed parameter to deploy a contract. (`salt`, `fundingAmount`, `creationBytecode`)                                                            |
| `secondaryContractDeployment`  | `struct ILSP23LinkedContractsFactory.SecondaryContractDeployment` | Contains the needed parameter to deploy the secondary contract. (`fundingAmount`, `creationBytecode`, `addPrimaryContractAddress`, `extraConstructorParams`) |
| `postDeploymentModule`         |                             `address`                             | The optional module to be executed after deployment                                                                                                          |
| `postDeploymentModuleCalldata` |                              `bytes`                              | The data to be passed to the post deployment module                                                                                                          |

#### Returns

| Name                       |   Type    | Description                            |
| -------------------------- | :-------: | -------------------------------------- |
| `primaryContractAddress`   | `address` | The address of the primary contract.   |
| `secondaryContractAddress` | `address` | The address of the secondary contract. |

<br/>

### deployERC1167Proxies

:::note References

- Specification details: [**LSP-23-LinkedContractsFactory**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-23-LinkedContractsFactory.md#deployerc1167proxies)
- Solidity implementation: [`LSP23LinkedContractsFactoryV2.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp23-contracts/contracts/LSP23LinkedContractsFactory-v2.sol)
- Function signature: `deployERC1167Proxies(ILSP23LinkedContractsFactory.PrimaryContractDeploymentInit,ILSP23LinkedContractsFactory.SecondaryContractDeploymentInit,address,bytes)`
- Function selector: `0x6a66a753`

:::

```solidity
function deployERC1167Proxies(
  struct ILSP23LinkedContractsFactory.PrimaryContractDeploymentInit primaryContractDeploymentInit,
  struct ILSP23LinkedContractsFactory.SecondaryContractDeploymentInit secondaryContractDeploymentInit,
  address postDeploymentModule,
  bytes postDeploymentModuleCalldata
)
  external payable
  returns (address primaryContractAddress, address secondaryContractAddress);
```

_Contract proxies deployed. Primary Proxy Address: `primaryContractAddress`. Secondary Contract Proxy Address: `secondaryContractAddress`_

Deploys ERC1167 proxies of a primary contract and a secondary linked contract

#### Parameters

| Name                              |                                 Type                                  | Description                                                                                                                                                                                            |
| --------------------------------- | :-------------------------------------------------------------------: | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `primaryContractDeploymentInit`   |  `struct ILSP23LinkedContractsFactory.PrimaryContractDeploymentInit`  | Contains the needed parameters to deploy a proxy contract. (`salt`, `fundingAmount`, `implementationContract`, `initializationCalldata`)                                                               |
| `secondaryContractDeploymentInit` | `struct ILSP23LinkedContractsFactory.SecondaryContractDeploymentInit` | Contains the needed parameters to deploy the secondary proxy contract. (`fundingAmount`, `implementationContract`, `initializationCalldata`, `addPrimaryContractAddress`, `extraInitializationParams`) |
| `postDeploymentModule`            |                               `address`                               | The optional module to be executed after deployment.                                                                                                                                                   |
| `postDeploymentModuleCalldata`    |                                `bytes`                                | The data to be passed to the post deployment module.                                                                                                                                                   |

#### Returns

| Name                       |   Type    | Description                                          |
| -------------------------- | :-------: | ---------------------------------------------------- |
| `primaryContractAddress`   | `address` | The address of the deployed primary contract proxy   |
| `secondaryContractAddress` | `address` | The address of the deployed secondary contract proxy |

<br/>

## Internal Methods

Any method labeled as `internal` serves as utility function within the contract. They can be used when writing solidity contracts that inherit from this contract. These methods can be extended or modified by overriding their internal behavior to suit specific needs.

Internal functions cannot be called externally, whether from other smart contracts, dApp interfaces, or backend services. Their restricted accessibility ensures that they remain exclusively available within the context of the current contract, promoting controlled and encapsulated usage of these internal utilities.

### \_generatePrimaryContractProxySalt

```solidity
function _generatePrimaryContractProxySalt(
  struct ILSP23LinkedContractsFactory.PrimaryContractDeploymentInit primaryContractDeploymentInit,
  struct ILSP23LinkedContractsFactory.SecondaryContractDeploymentInit secondaryContractDeploymentInit,
  address postDeploymentModule,
  bytes postDeploymentModuleCalldata
) internal pure returns (bytes32 primaryContractProxyGeneratedSalt);
```

#### Parameters

| Name                              |                                 Type                                  | Description |
| --------------------------------- | :-------------------------------------------------------------------: | ----------- |
| `primaryContractDeploymentInit`   |  `struct ILSP23LinkedContractsFactory.PrimaryContractDeploymentInit`  | -           |
| `secondaryContractDeploymentInit` | `struct ILSP23LinkedContractsFactory.SecondaryContractDeploymentInit` | -           |
| `postDeploymentModule`            |                               `address`                               | -           |
| `postDeploymentModuleCalldata`    |                                `bytes`                                | -           |

#### Returns

| Name                                |   Type    | Description |
| ----------------------------------- | :-------: | ----------- |
| `primaryContractProxyGeneratedSalt` | `bytes32` | -           |

<br/>

### \_deployPrimaryContract

```solidity
function _deployPrimaryContract(
  struct ILSP23LinkedContractsFactory.PrimaryContractDeployment primaryContractDeployment,
  struct ILSP23LinkedContractsFactory.SecondaryContractDeployment secondaryContractDeployment,
  address postDeploymentModule,
  bytes postDeploymentModuleCalldata
) internal nonpayable returns (address primaryContractAddress);
```

#### Parameters

| Name                           |                               Type                                | Description |
| ------------------------------ | :---------------------------------------------------------------: | ----------- |
| `primaryContractDeployment`    |  `struct ILSP23LinkedContractsFactory.PrimaryContractDeployment`  | -           |
| `secondaryContractDeployment`  | `struct ILSP23LinkedContractsFactory.SecondaryContractDeployment` | -           |
| `postDeploymentModule`         |                             `address`                             | -           |
| `postDeploymentModuleCalldata` |                              `bytes`                              | -           |

#### Returns

| Name                     |   Type    | Description |
| ------------------------ | :-------: | ----------- |
| `primaryContractAddress` | `address` | -           |

<br/>

### \_deploySecondaryContract

```solidity
function _deploySecondaryContract(struct ILSP23LinkedContractsFactory.SecondaryContractDeployment secondaryContractDeployment, address primaryContractAddress) internal nonpayable returns (address secondaryContractAddress);
```

#### Parameters

| Name                          |                               Type                                | Description |
| ----------------------------- | :---------------------------------------------------------------: | ----------- |
| `secondaryContractDeployment` | `struct ILSP23LinkedContractsFactory.SecondaryContractDeployment` | -           |
| `primaryContractAddress`      |                             `address`                             | -           |

#### Returns

| Name                       |   Type    | Description |
| -------------------------- | :-------: | ----------- |
| `secondaryContractAddress` | `address` | -           |

<br/>

### \_deployAndInitializePrimaryContractProxy

```solidity
function _deployAndInitializePrimaryContractProxy(
  struct ILSP23LinkedContractsFactory.PrimaryContractDeploymentInit primaryContractDeploymentInit,
  struct ILSP23LinkedContractsFactory.SecondaryContractDeploymentInit secondaryContractDeploymentInit,
  address postDeploymentModule,
  bytes postDeploymentModuleCalldata
) internal nonpayable returns (address primaryContractAddress);
```

#### Parameters

| Name                              |                                 Type                                  | Description |
| --------------------------------- | :-------------------------------------------------------------------: | ----------- |
| `primaryContractDeploymentInit`   |  `struct ILSP23LinkedContractsFactory.PrimaryContractDeploymentInit`  | -           |
| `secondaryContractDeploymentInit` | `struct ILSP23LinkedContractsFactory.SecondaryContractDeploymentInit` | -           |
| `postDeploymentModule`            |                               `address`                               | -           |
| `postDeploymentModuleCalldata`    |                                `bytes`                                | -           |

#### Returns

| Name                     |   Type    | Description |
| ------------------------ | :-------: | ----------- |
| `primaryContractAddress` | `address` | -           |

<br/>

### \_deployAndInitializeSecondaryContractProxy

```solidity
function _deployAndInitializeSecondaryContractProxy(struct ILSP23LinkedContractsFactory.SecondaryContractDeploymentInit secondaryContractDeploymentInit, address primaryContractAddress) internal nonpayable returns (address secondaryContractAddress);
```

#### Parameters

| Name                              |                                 Type                                  | Description |
| --------------------------------- | :-------------------------------------------------------------------: | ----------- |
| `secondaryContractDeploymentInit` | `struct ILSP23LinkedContractsFactory.SecondaryContractDeploymentInit` | -           |
| `primaryContractAddress`          |                               `address`                               | -           |

#### Returns

| Name                       |   Type    | Description |
| -------------------------- | :-------: | ----------- |
| `secondaryContractAddress` | `address` | -           |

<br/>

### \_generatePrimaryContractSalt

```solidity
function _generatePrimaryContractSalt(
  struct ILSP23LinkedContractsFactory.PrimaryContractDeployment primaryContractDeployment,
  struct ILSP23LinkedContractsFactory.SecondaryContractDeployment secondaryContractDeployment,
  address postDeploymentModule,
  bytes postDeploymentModuleCalldata
) internal pure returns (bytes32 primaryContractGeneratedSalt);
```

#### Parameters

| Name                           |                               Type                                | Description |
| ------------------------------ | :---------------------------------------------------------------: | ----------- |
| `primaryContractDeployment`    |  `struct ILSP23LinkedContractsFactory.PrimaryContractDeployment`  | -           |
| `secondaryContractDeployment`  | `struct ILSP23LinkedContractsFactory.SecondaryContractDeployment` | -           |
| `postDeploymentModule`         |                             `address`                             | -           |
| `postDeploymentModuleCalldata` |                              `bytes`                              | -           |

#### Returns

| Name                           |   Type    | Description |
| ------------------------------ | :-------: | ----------- |
| `primaryContractGeneratedSalt` | `bytes32` | -           |

<br/>

## Events

### DeployedContracts

:::note References

- Specification details: [**LSP-23-LinkedContractsFactory**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-23-LinkedContractsFactory.md#deployedcontracts)
- Solidity implementation: [`LSP23LinkedContractsFactoryV2.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp23-contracts/contracts/LSP23LinkedContractsFactory-v2.sol)
- Event signature: `DeployedContracts(address,address,ILSP23LinkedContractsFactory.PrimaryContractDeployment,ILSP23LinkedContractsFactory.SecondaryContractDeployment,address,bytes)`
- Event topic hash: `0x0e20ea3d6273aab49a7dabafc15cc94971c12dd63a07185ca810e497e4e87aa6`

:::

```solidity
event DeployedContracts(
  address indexed primaryContract,
  address indexed secondaryContract,
  struct ILSP23LinkedContractsFactory.PrimaryContractDeployment primaryContractDeployment,
  struct ILSP23LinkedContractsFactory.SecondaryContractDeployment secondaryContractDeployment,
  address postDeploymentModule,
  bytes postDeploymentModuleCalldata
);
```

Emitted when a primary and secondary contract are deployed.

#### Parameters

| Name                              |                               Type                                | Description                                            |
| --------------------------------- | :---------------------------------------------------------------: | ------------------------------------------------------ |
| `primaryContract` **`indexed`**   |                             `address`                             | Address of the deployed primary contract.              |
| `secondaryContract` **`indexed`** |                             `address`                             | Address of the deployed secondary contract.            |
| `primaryContractDeployment`       |  `struct ILSP23LinkedContractsFactory.PrimaryContractDeployment`  | Parameters used for the primary contract deployment.   |
| `secondaryContractDeployment`     | `struct ILSP23LinkedContractsFactory.SecondaryContractDeployment` | Parameters used for the secondary contract deployment. |
| `postDeploymentModule`            |                             `address`                             | Address of the post-deployment module.                 |
| `postDeploymentModuleCalldata`    |                              `bytes`                              | Calldata passed to the post-deployment module.         |

<br/>

### DeployedERC1167Proxies

:::note References

- Specification details: [**LSP-23-LinkedContractsFactory**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-23-LinkedContractsFactory.md#deployederc1167proxies)
- Solidity implementation: [`LSP23LinkedContractsFactoryV2.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp23-contracts/contracts/LSP23LinkedContractsFactory-v2.sol)
- Event signature: `DeployedERC1167Proxies(address,address,ILSP23LinkedContractsFactory.PrimaryContractDeploymentInit,ILSP23LinkedContractsFactory.SecondaryContractDeploymentInit,address,bytes)`
- Event topic hash: `0xe20570ed9bda3b93eea277b4e5d975c8933fd5f85f2c824d0845ae96c55a54fe`

:::

```solidity
event DeployedERC1167Proxies(
  address indexed primaryContract,
  address indexed secondaryContract,
  struct ILSP23LinkedContractsFactory.PrimaryContractDeploymentInit primaryContractDeploymentInit,
  struct ILSP23LinkedContractsFactory.SecondaryContractDeploymentInit secondaryContractDeploymentInit,
  address postDeploymentModule,
  bytes postDeploymentModuleCalldata
);
```

Emitted when proxies of a primary and secondary contract are deployed.

#### Parameters

| Name                              |                                 Type                                  | Description                                                  |
| --------------------------------- | :-------------------------------------------------------------------: | ------------------------------------------------------------ |
| `primaryContract` **`indexed`**   |                               `address`                               | Address of the deployed primary contract proxy.              |
| `secondaryContract` **`indexed`** |                               `address`                               | Address of the deployed secondary contract proxy.            |
| `primaryContractDeploymentInit`   |  `struct ILSP23LinkedContractsFactory.PrimaryContractDeploymentInit`  | Parameters used for the primary contract proxy deployment.   |
| `secondaryContractDeploymentInit` | `struct ILSP23LinkedContractsFactory.SecondaryContractDeploymentInit` | Parameters used for the secondary contract proxy deployment. |
| `postDeploymentModule`            |                               `address`                               | Address of the post-deployment module.                       |
| `postDeploymentModuleCalldata`    |                                `bytes`                                | Calldata passed to the post-deployment module.               |

<br/>

## Errors

### InvalidValueSum

:::note References

- Specification details: [**LSP-23-LinkedContractsFactory**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-23-LinkedContractsFactory.md#invalidvaluesum)
- Solidity implementation: [`LSP23LinkedContractsFactoryV2.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp23-contracts/contracts/LSP23LinkedContractsFactory-v2.sol)
- Error signature: `InvalidValueSum()`
- Error hash: `0x2fd9ca91`

:::

```solidity
error InvalidValueSum();
```

_Invalid value sent._

Reverts when the `msg.value` sent is not equal to the sum of value used for the deployment of the contract & its owner contract.

<br/>

### PrimaryContractProxyInitFailureError

:::note References

- Specification details: [**LSP-23-LinkedContractsFactory**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-23-LinkedContractsFactory.md#primarycontractproxyinitfailureerror)
- Solidity implementation: [`LSP23LinkedContractsFactoryV2.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp23-contracts/contracts/LSP23LinkedContractsFactory-v2.sol)
- Error signature: `PrimaryContractProxyInitFailureError(bytes)`
- Error hash: `0x4364b6ee`

:::

```solidity
error PrimaryContractProxyInitFailureError(bytes errorData);
```

_Failed to deploy & initialize the Primary Contract Proxy. Error: `errorData`._

Reverts when the deployment & initialization of the contract has failed.

#### Parameters

| Name        |  Type   | Description                                                                    |
| ----------- | :-----: | ------------------------------------------------------------------------------ |
| `errorData` | `bytes` | Potentially information about why the deployment & initialization have failed. |

<br/>

### SecondaryContractProxyInitFailureError

:::note References

- Specification details: [**LSP-23-LinkedContractsFactory**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-23-LinkedContractsFactory.md#secondarycontractproxyinitfailureerror)
- Solidity implementation: [`LSP23LinkedContractsFactoryV2.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp23-contracts/contracts/LSP23LinkedContractsFactory-v2.sol)
- Error signature: `SecondaryContractProxyInitFailureError(bytes)`
- Error hash: `0x9654a854`

:::

```solidity
error SecondaryContractProxyInitFailureError(bytes errorData);
```

_Failed to deploy & initialize the Secondary Contract Proxy. Error: `errorData`._

Reverts when the deployment & initialization of the secondary contract has failed.

#### Parameters

| Name        |  Type   | Description                                                                    |
| ----------- | :-----: | ------------------------------------------------------------------------------ |
| `errorData` | `bytes` | Potentially information about why the deployment & initialization have failed. |

<br/>
