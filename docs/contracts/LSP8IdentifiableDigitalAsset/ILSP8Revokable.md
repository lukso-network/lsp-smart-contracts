<!-- This file is auto-generated. Do not edit! -->
<!-- Check `@lukso-network/lsp-smart-contracts/CONTRIBUTING.md#solidity-code-comments` for more information. -->

# ILSP8Revokable

:::info Standard Specifications

[`LSP-8-IdentifiableDigitalAsset`](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md)

:::
:::info Solidity implementation

[`ILSP8Revokable.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/LSP8Revokable/ILSP8Revokable.sol)

:::

> ILSP8Revokable

Interface for LSP8 tokens that can be revoked by addresses holding `REVOKER_ROLE`. This extension allows authorized revokers to reclaim NFTs from any holder back to the contract owner or another authorized revoker.

## Public Methods

Public methods are accessible externally from users, allowing interaction with this function from dApps or other smart contracts.
When marked as 'public', a method can be called both externally and internally, on the other hand, when marked as 'external', a method can only be called externally.

### disableRevokable

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#disablerevokable)
- Solidity implementation: [`ILSP8Revokable.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/LSP8Revokable/ILSP8Revokable.sol)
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

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#isrevokable)
- Solidity implementation: [`ILSP8Revokable.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/LSP8Revokable/ILSP8Revokable.sol)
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

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#revoke)
- Solidity implementation: [`ILSP8Revokable.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/LSP8Revokable/ILSP8Revokable.sol)
- Function signature: `revoke(address,address,bytes32,bytes)`
- Function selector: `0x84bfc8eb`

:::

```solidity
function revoke(
  address from,
  address to,
  bytes32 tokenId,
  bytes data
) external nonpayable;
```

_Revokes `tokenId` from a holder and transfers it to `to`._

Can only be called by an address holding `REVOKER_ROLE`. The destination must be either the contract owner or an address holding `REVOKER_ROLE`. The original token holder will be notified via LSP1 universalReceiver.

#### Parameters

| Name      |   Type    | Description                                              |
| --------- | :-------: | -------------------------------------------------------- |
| `from`    | `address` | The address to revoke the token from.                    |
| `to`      | `address` | The address receiving the revoked token.                 |
| `tokenId` | `bytes32` | The tokenId to revoke.                                   |
| `data`    |  `bytes`  | Additional data to include in the transfer notification. |

<br/>

## Events

### RevokableStatusChanged

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#revokablestatuschanged)
- Solidity implementation: [`ILSP8Revokable.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/LSP8Revokable/ILSP8Revokable.sol)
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

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#tokenrevoked)
- Solidity implementation: [`ILSP8Revokable.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/LSP8Revokable/ILSP8Revokable.sol)
- Event signature: `TokenRevoked(address,address,address,bytes32,bytes)`
- Event topic hash: `0xa0e44189cd74cca42b38714145390a2883cea7e03e260877ac743db0b43eb7df`

:::

```solidity
event TokenRevoked(
  address indexed revoker,
  address indexed from,
  address indexed to,
  bytes32 tokenId,
  bytes data
);
```

Emitted when a token is revoked from a holder.

#### Parameters

| Name                    |   Type    | Description |
| ----------------------- | :-------: | ----------- |
| `revoker` **`indexed`** | `address` | -           |
| `from` **`indexed`**    | `address` | -           |
| `to` **`indexed`**      | `address` | -           |
| `tokenId`               | `bytes32` | -           |
| `data`                  |  `bytes`  | -           |

<br/>
