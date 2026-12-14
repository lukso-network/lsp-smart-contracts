<!-- This file is auto-generated. Do not edit! -->
<!-- Check `@lukso-network/lsp-smart-contracts/CONTRIBUTING.md#solidity-code-comments` for more information. -->

# ILSP8Mintable

:::info Standard Specifications

[`LSP-8-IdentifiableDigitalAsset`](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md)

:::
:::info Solidity implementation

[`ILSP8Mintable.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/LSP8Mintable/ILSP8Mintable.sol)

:::

> ILSP8Mintable

Interface for a mintable LSP8 token extension, allowing the owner to mint new tokens and disable minting.

## Public Methods

Public methods are accessible externally from users, allowing interaction with this function from dApps or other smart contracts.
When marked as 'public', a method can be called both externally and internally, on the other hand, when marked as 'external', a method can only be called externally.

### disableMinting

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#disableminting)
- Solidity implementation: [`ILSP8Mintable.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/LSP8Mintable/ILSP8Mintable.sol)
- Function signature: `disableMinting()`
- Function selector: `0x7e5cd5c1`

:::

```solidity
function disableMinting() external nonpayable;
```

_Disables minting of new tokens permanently._

Can only be called by the contract owner. Prevents further calls to mint after invocation.

<blockquote>

**Emitted events:**

- [`MintingDisabled`](#mintingdisabled) event.

</blockquote>

<br/>

### mint

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#mint)
- Solidity implementation: [`ILSP8Mintable.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/LSP8Mintable/ILSP8Mintable.sol)
- Function signature: `mint(address,bytes32,bool,bytes)`
- Function selector: `0xaf255b61`

:::

```solidity
function mint(
  address to,
  bytes32 tokenId,
  bool force,
  bytes data
) external nonpayable;
```

_Mints a new token with the specified tokenId to a given address._

Mints a token with `tokenId` to `to`, callable only by the contract owner. Emits a Transfer event as defined in ILSP8IdentifiableDigitalAsset. Reverts if `to` is the zero address, if minting is disabled, or if the tokenId already exists.

#### Parameters

| Name      |   Type    | Description                                                                                              |
| --------- | :-------: | -------------------------------------------------------------------------------------------------------- |
| `to`      | `address` | The address to receive the minted token.                                                                 |
| `tokenId` | `bytes32` | The unique identifier for the token to mint.                                                             |
| `force`   |  `bool`   | When true, allows minting to any address; when false, requires `to` to support LSP1 UniversalReceiver.   |
| `data`    |  `bytes`  | Additional data included in the Transfer event and sent to `to`'s UniversalReceiver hook, if applicable. |

<br/>

## Events

### MintingStatusChanged

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#mintingstatuschanged)
- Solidity implementation: [`ILSP8Mintable.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/LSP8Mintable/ILSP8Mintable.sol)
- Event signature: `MintingStatusChanged(bool)`
- Event topic hash: `0x41f386d449eec03c1c3b75bbba9c18df70aa19779ff47f68eab4b6a66fb399d4`

:::

```solidity
event MintingStatusChanged(bool indexed enabled);
```

Emitted when minting status is changed.

#### Parameters

| Name                    |  Type  | Description |
| ----------------------- | :----: | ----------- |
| `enabled` **`indexed`** | `bool` | -           |

<br/>
