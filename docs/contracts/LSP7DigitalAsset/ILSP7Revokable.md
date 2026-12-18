<!-- This file is auto-generated. Do not edit! -->
<!-- Check `@lukso-network/lsp-smart-contracts/CONTRIBUTING.md#solidity-code-comments` for more information. -->

# ILSP7Revokable

:::info Standard Specifications

[`LSP-7-DigitalAsset`](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md)

:::
:::info Solidity implementation

[`ILSP7Revokable.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Revokable/ILSP7Revokable.sol)

:::

> ILSP7Revokable

Interface for LSP7 tokens that can be revoked by addresses holding `REVOKER_ROLE`. This extension allows authorized revokers to reclaim tokens from any holder back to the contract owner or another authorized revoker.

## Public Methods

Public methods are accessible externally from users, allowing interaction with this function from dApps or other smart contracts.
When marked as 'public', a method can be called both externally and internally, on the other hand, when marked as 'external', a method can only be called externally.

### disableRevokable

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#disablerevokable)
- Solidity implementation: [`ILSP7Revokable.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Revokable/ILSP7Revokable.sol)
- Function signature: `disableRevokable()`
- Function selector: `0xc282ca78`

:::

```solidity
function disableRevokable() external nonpayable;
```

_Disables token revocation permanently._

Can only be called by the contract owner. Prevents further calls to revoke after invocation.

<br/>

### isRevokable

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#isrevokable)
- Solidity implementation: [`ILSP7Revokable.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Revokable/ILSP7Revokable.sol)
- Function signature: `isRevokable()`
- Function selector: `0x9e045773`

:::

```solidity
function isRevokable() external view returns (bool);
```

_Returns whether the feature to revoke tokens from users is enabled or not._

#### Returns

| Name |  Type  | Description |
| ---- | :----: | ----------- |
| `0`  | `bool` | -           |

<br/>

### revoke

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#revoke)
- Solidity implementation: [`ILSP7Revokable.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Revokable/ILSP7Revokable.sol)
- Function signature: `revoke(address,address,uint256,bytes)`
- Function selector: `0xf5fb0b0c`

:::

```solidity
function revoke(
  address from,
  address to,
  uint256 amount,
  bytes data
) external nonpayable;
```

_Revokes tokens from a holder and transfers them to `to`._

Can only be called by an address holding `REVOKER_ROLE`. The destination must be either the contract owner or an address holding `REVOKER_ROLE`. The original token holder will be notified via LSP1 universalReceiver.

#### Parameters

| Name     |   Type    | Description                                              |
| -------- | :-------: | -------------------------------------------------------- |
| `from`   | `address` | The address to revoke tokens from.                       |
| `to`     | `address` | The address receiving the revoked tokens.                |
| `amount` | `uint256` | The amount of tokens to revoke.                          |
| `data`   |  `bytes`  | Additional data to include in the transfer notification. |

<br/>

## Events

### RevokableStatusChanged

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#revokablestatuschanged)
- Solidity implementation: [`ILSP7Revokable.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Revokable/ILSP7Revokable.sol)
- Event signature: `RevokableStatusChanged(bool)`
- Event topic hash: `0x67e25b3c9018f015458c04997debf5769d7c1727a0918c43acfe4daf80ac7017`

:::

```solidity
event RevokableStatusChanged(bool indexed enabled);
```

Emitted when revokable status is changed.

#### Parameters

| Name                    |  Type  | Description |
| ----------------------- | :----: | ----------- |
| `enabled` **`indexed`** | `bool` | -           |

<br/>

### TokenRevoked

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#tokenrevoked)
- Solidity implementation: [`ILSP7Revokable.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Revokable/ILSP7Revokable.sol)
- Event signature: `TokenRevoked(address,address,address,uint256,bytes)`
- Event topic hash: `0xc79ed966fe53e80f30edef56e9886c915a5998e4d6657f8bce72164709670388`

:::

```solidity
event TokenRevoked(
  address indexed revoker,
  address indexed from,
  address indexed to,
  uint256 amount,
  bytes data
);
```

Emitted when tokens are revoked from a holder.

#### Parameters

| Name                    |   Type    | Description |
| ----------------------- | :-------: | ----------- |
| `revoker` **`indexed`** | `address` | -           |
| `from` **`indexed`**    | `address` | -           |
| `to` **`indexed`**      | `address` | -           |
| `amount`                | `uint256` | -           |
| `data`                  |  `bytes`  | -           |

<br/>
