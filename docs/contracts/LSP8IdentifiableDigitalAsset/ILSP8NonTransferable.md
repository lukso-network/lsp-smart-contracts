<!-- This file is auto-generated. Do not edit! -->
<!-- Check `@lukso-network/lsp-smart-contracts/CONTRIBUTING.md#solidity-code-comments` for more information. -->

# ILSP8NonTransferable

:::info Standard Specifications

[`LSP-8-IdentifiableDigitalAsset`](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md)

:::
:::info Solidity implementation

[`ILSP8NonTransferable.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/LSP8NonTransferable/ILSP8NonTransferable.sol)

:::

> ILSP8NonTransferable

Interface for a non-transferable LSP8 token, enabling control over transferability, lock periods, and role-based exemptions.

## Public Methods

Public methods are accessible externally from users, allowing interaction with this function from dApps or other smart contracts.
When marked as 'public', a method can be called both externally and internally, on the other hand, when marked as 'external', a method can only be called externally.

### isTransferable

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#istransferable)
- Solidity implementation: [`ILSP8NonTransferable.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/LSP8NonTransferable/ILSP8NonTransferable.sol)
- Function signature: `isTransferable()`
- Function selector: `0x2121dc75`

:::

```solidity
function isTransferable() external view returns (bool);
```

_Checks if the token is currently transferable._

Returns true if the token is transferable (based on the lock period). Note that transfers from addresses holding the bypass role and burning (transfers to address(0)) is always allowed, regardless of transferability status.

#### Returns

| Name |  Type  | Description                                         |
| ---- | :----: | --------------------------------------------------- |
| `0`  | `bool` | True if the token is transferable, false otherwise. |

<br/>

### makeTransferable

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#maketransferable)
- Solidity implementation: [`ILSP8NonTransferable.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/LSP8NonTransferable/ILSP8NonTransferable.sol)
- Function signature: `makeTransferable()`
- Function selector: `0x696fd68c`

:::

```solidity
function makeTransferable() external nonpayable;
```

_Removes all transfer lock, enabling token transfers for all addresses._

Can only be called by the contract owner. Sets both lock periods to 0.

<br/>

### nonTransferabilityEnabled

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#nontransferabilityenabled)
- Solidity implementation: [`ILSP8NonTransferable.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/LSP8NonTransferable/ILSP8NonTransferable.sol)
- Function signature: `nonTransferabilityEnabled()`
- Function selector: `0x34ac6823`

:::

```solidity
function nonTransferabilityEnabled() external view returns (bool);
```

_Returns whether the transfer lock feature is still enabled._

When this returns `false`, the token has been permanently made transferable and the lock period can no longer be updated.

#### Returns

| Name |  Type  | Description |
| ---- | :----: | ----------- |
| `0`  | `bool` | -           |

<br/>

### transferLockEnd

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#transferlockend)
- Solidity implementation: [`ILSP8NonTransferable.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/LSP8NonTransferable/ILSP8NonTransferable.sol)
- Function signature: `transferLockEnd()`
- Function selector: `0x8fb05730`

:::

```solidity
function transferLockEnd() external view returns (uint256);
```

_The end timestamp of the transfer lock period, at which point the token becomes transferable again._

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `uint256` | -           |

<br/>

### transferLockStart

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#transferlockstart)
- Solidity implementation: [`ILSP8NonTransferable.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/LSP8NonTransferable/ILSP8NonTransferable.sol)
- Function signature: `transferLockStart()`
- Function selector: `0xe6fc6098`

:::

```solidity
function transferLockStart() external view returns (uint256);
```

_The start timestamp of the transfer lock period, at which point the token becomes non-transferable._

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `uint256` | -           |

<br/>

### updateTransferLockPeriod

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#updatetransferlockperiod)
- Solidity implementation: [`ILSP8NonTransferable.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/LSP8NonTransferable/ILSP8NonTransferable.sol)
- Function signature: `updateTransferLockPeriod(uint256,uint256)`
- Function selector: `0x45e14c46`

:::

```solidity
function updateTransferLockPeriod(
  uint256 newTransferLockStart,
  uint256 newTransferLockEnd
) external nonpayable;
```

\*Updates the transfer lock period with new start and end timestamps.

- When `transferLockStart` is 0 and `transferLockEnd` is set to a non-zero value, it means no start time is set. The token is non-transferable immediately until `transferLockEnd`.

- When `transferLockStart` is set to a value and `transferLockEnd` is 0, it means the tokens becomes non-transferable at a certain point in time and indefinitely (no end time).

- To make the token always non-transferable, set `transferLockStart` to 0 and `transferLockEnd` to type(uint256).max.

- To remove the active lock while keeping the non-transferability feature configurable, set both `newTransferLockStart` and `newTransferLockEnd` to

0. In this state, transfers are currently unrestricted, but the owner can still configure a new lock period later.

- To permanently disable the non-transferability feature and prevent future lock-period updates, use the [`makeTransferable`](#maketransferable) function.\*

Can only be called by the contract owner. Reverts once [`makeTransferable`](#maketransferable) has been called.

#### Parameters

| Name                   |   Type    | Description                                           |
| ---------------------- | :-------: | ----------------------------------------------------- |
| `newTransferLockStart` | `uint256` | The new start timestamp for the transfer lock period. |
| `newTransferLockEnd`   | `uint256` | The new end timestamp for the transfer lock period.   |

<br/>

## Events

### TransferLockPeriodChanged

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#transferlockperiodchanged)
- Solidity implementation: [`ILSP8NonTransferable.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/LSP8NonTransferable/ILSP8NonTransferable.sol)
- Event signature: `TransferLockPeriodChanged(bool,uint256,uint256)`
- Event topic hash: `0x425e44dd36676a155d17433393a65b24c8fbb83d07ee2fa66bb951209797ff86`

:::

```solidity
event TransferLockPeriodChanged(
  bool indexed nonTransferabilityEnabled,
  uint256 indexed start,
  uint256 indexed end
);
```

Emitted when the transfer lock period is updated.

#### Parameters

| Name                                      |   Type    | Description                                                |
| ----------------------------------------- | :-------: | ---------------------------------------------------------- |
| `nonTransferabilityEnabled` **`indexed`** |  `bool`   | Whether the non-transferability feature is enabled or not. |
| `start` **`indexed`**                     | `uint256` | The new start timestamp of the transfer lock period.       |
| `end` **`indexed`**                       | `uint256` | The new end timestamp of the transfer lock period.         |

<br/>
