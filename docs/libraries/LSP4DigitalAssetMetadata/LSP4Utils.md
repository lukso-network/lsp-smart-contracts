<!-- This file is auto-generated. Do not edit! -->
<!-- Check `@lukso-network/lsp-smart-contracts/CONTRIBUTING.md#solidity-code-comments` for more information. -->

# LSP4Utils

:::info Standard Specifications

[`LSP-4-DigitalAsset-Metadata`](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-4-DigitalAsset-Metadata.md)

:::
:::info Solidity implementation

[`LSP4Utils.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp4-contracts/contracts/LSP4Utils.sol)

:::

> LSP4Utils

Helpers to build LSP4 Metadata JSON on-chain. Every caller-supplied string is escaped with [`escapeJSONString`](#escapejsonstring) before being placed between quotes, so the strings cannot add, change or break JSON keys. Bytes at or above 0x80 pass through unchanged, so callers must still supply valid UTF-8.

## Internal Methods

Any method labeled as `internal` serves as utility function within the contract. They can be used when writing solidity contracts that inherit from this contract. These methods can be extended or modified by overriding their internal behavior to suit specific needs.

Internal functions cannot be called externally, whether from other smart contracts, dApp interfaces, or backend services. Their restricted accessibility ensures that they remain exclusively available within the context of the current contract, promoting controlled and encapsulated usage of these internal utilities.

### escapeJSONString

```solidity
function escapeJSONString(string input) internal pure returns (string);
```

Escape `input` so it can be safely placed between double quotes in a JSON document (RFC 8259, section 7): `"` and `\` are backslash escaped, and control characters (U+0000 to U+001F) are escaped as `\b`, `\t`, `\n`, `\f`, `\r` or `\u00XX`. Returns `input` unchanged (no allocation) when nothing needs escaping.

#### Parameters

| Name    |   Type   | Description |
| ------- | :------: | ----------- |
| `input` | `string` | -           |

#### Returns

| Name |   Type   | Description |
| ---- | :------: | ----------- |
| `0`  | `string` | -           |

<br/>

### toJSON

```solidity
function toJSON(struct Link link) internal pure returns (string);
```

#### Parameters

| Name   |     Type      | Description |
| ------ | :-----------: | ----------- |
| `link` | `struct Link` | -           |

#### Returns

| Name |   Type   | Description |
| ---- | :------: | ----------- |
| `0`  | `string` | -           |

<br/>

### toJSON

```solidity
function toJSON(struct Link[] links) internal pure returns (string object);
```

#### Parameters

| Name    |      Type       | Description |
| ------- | :-------------: | ----------- |
| `links` | `struct Link[]` | -           |

#### Returns

| Name     |   Type   | Description |
| -------- | :------: | ----------- |
| `object` | `string` | -           |

<br/>

### toJSON

```solidity
function toJSON(struct Attribute attribute) internal pure returns (string);
```

#### Parameters

| Name        |        Type        | Description |
| ----------- | :----------------: | ----------- |
| `attribute` | `struct Attribute` | -           |

#### Returns

| Name |   Type   | Description |
| ---- | :------: | ----------- |
| `0`  | `string` | -           |

<br/>

### toJSON

```solidity
function toJSON(struct Attribute[] attributes) internal pure returns (string object);
```

#### Parameters

| Name         |         Type         | Description |
| ------------ | :------------------: | ----------- |
| `attributes` | `struct Attribute[]` | -           |

#### Returns

| Name     |   Type   | Description |
| -------- | :------: | ----------- |
| `object` | `string` | -           |

<br/>

### toJSON

```solidity
function toJSON(struct Image image) internal pure returns (string);
```

#### Parameters

| Name    |      Type      | Description |
| ------- | :------------: | ----------- |
| `image` | `struct Image` | -           |

#### Returns

| Name |   Type   | Description |
| ---- | :------: | ----------- |
| `0`  | `string` | -           |

<br/>

### toJSON

```solidity
function toJSON(struct Image[] images) internal pure returns (string object);
```

#### Parameters

| Name     |       Type       | Description |
| -------- | :--------------: | ----------- |
| `images` | `struct Image[]` | -           |

#### Returns

| Name     |   Type   | Description |
| -------- | :------: | ----------- |
| `object` | `string` | -           |

<br/>

### toJSON

```solidity
function toJSON(struct Image[][] images) internal pure returns (string object);
```

#### Parameters

| Name     |        Type        | Description |
| -------- | :----------------: | ----------- |
| `images` | `struct Image[][]` | -           |

#### Returns

| Name     |   Type   | Description |
| -------- | :------: | ----------- |
| `object` | `string` | -           |

<br/>

### toJSON

```solidity
function toJSON(struct Asset asset) internal pure returns (string);
```

#### Parameters

| Name    |      Type      | Description |
| ------- | :------------: | ----------- |
| `asset` | `struct Asset` | -           |

#### Returns

| Name |   Type   | Description |
| ---- | :------: | ----------- |
| `0`  | `string` | -           |

<br/>

### toJSON

```solidity
function toJSON(struct Asset[] assets) internal pure returns (string object);
```

#### Parameters

| Name     |       Type       | Description |
| -------- | :--------------: | ----------- |
| `assets` | `struct Asset[]` | -           |

#### Returns

| Name     |   Type   | Description |
| -------- | :------: | ----------- |
| `object` | `string` | -           |

<br/>

### toJSON

```solidity
function toJSON(struct LSP7Asset asset) internal pure returns (string);
```

#### Parameters

| Name    |        Type        | Description |
| ------- | :----------------: | ----------- |
| `asset` | `struct LSP7Asset` | -           |

#### Returns

| Name |   Type   | Description |
| ---- | :------: | ----------- |
| `0`  | `string` | -           |

<br/>

### toJSON

```solidity
function toJSON(struct LSP7Asset[] assets) internal pure returns (string object);
```

#### Parameters

| Name     |         Type         | Description |
| -------- | :------------------: | ----------- |
| `assets` | `struct LSP7Asset[]` | -           |

#### Returns

| Name     |   Type   | Description |
| -------- | :------: | ----------- |
| `object` | `string` | -           |

<br/>

### toJSON

```solidity
function toJSON(struct LSP7Asset[][] assets) internal pure returns (string object);
```

#### Parameters

| Name     |          Type          | Description |
| -------- | :--------------------: | ----------- |
| `assets` | `struct LSP7Asset[][]` | -           |

#### Returns

| Name     |   Type   | Description |
| -------- | :------: | ----------- |
| `object` | `string` | -           |

<br/>

### toJSON

```solidity
function toJSON(struct LSP8Asset asset) internal pure returns (string);
```

#### Parameters

| Name    |        Type        | Description |
| ------- | :----------------: | ----------- |
| `asset` | `struct LSP8Asset` | -           |

#### Returns

| Name |   Type   | Description |
| ---- | :------: | ----------- |
| `0`  | `string` | -           |

<br/>

### toJSON

```solidity
function toJSON(struct LSP8Asset[] assets) internal pure returns (string object);
```

#### Parameters

| Name     |         Type         | Description |
| -------- | :------------------: | ----------- |
| `assets` | `struct LSP8Asset[]` | -           |

#### Returns

| Name     |   Type   | Description |
| -------- | :------: | ----------- |
| `object` | `string` | -           |

<br/>

### toJSON

```solidity
function toJSON(struct LSP8Asset[][] assets) internal pure returns (string object);
```

#### Parameters

| Name     |          Type          | Description |
| -------- | :--------------------: | ----------- |
| `assets` | `struct LSP8Asset[][]` | -           |

#### Returns

| Name     |   Type   | Description |
| -------- | :------: | ----------- |
| `object` | `string` | -           |

<br/>

### toJSON

```solidity
function toJSON(struct Icons icons) internal pure returns (string object);
```

#### Parameters

| Name    |      Type      | Description |
| ------- | :------------: | ----------- |
| `icons` | `struct Icons` | -           |

#### Returns

| Name     |   Type   | Description |
| -------- | :------: | ----------- |
| `object` | `string` | -           |

<br/>

### toJSON

```solidity
function toJSON(struct Images images) internal pure returns (string object);
```

#### Parameters

| Name     |      Type       | Description |
| -------- | :-------------: | ----------- |
| `images` | `struct Images` | -           |

#### Returns

| Name     |   Type   | Description |
| -------- | :------: | ----------- |
| `object` | `string` | -           |

<br/>

### toJSON

```solidity
function toJSON(struct Assets assets) internal pure returns (string object);
```

#### Parameters

| Name     |      Type       | Description |
| -------- | :-------------: | ----------- |
| `assets` | `struct Assets` | -           |

#### Returns

| Name     |   Type   | Description |
| -------- | :------: | ----------- |
| `object` | `string` | -           |

<br/>

### toLSP4MetadataJSONContent

```solidity
function toLSP4MetadataJSONContent(
  string name,
  string description,
  struct Link[] links,
  struct Attribute[] attributes,
  struct Icons icons,
  struct Images images,
  struct Assets assets
) internal pure returns (string);
```

Build the LSP4 Metadata JSON document `[`"LSP4Metadata":{...`](#"lsp4metadata":{...)}`. This is the content that must be hashed in a VerifiableURI.

#### Parameters

| Name          |         Type         | Description |
| ------------- | :------------------: | ----------- |
| `name`        |       `string`       | -           |
| `description` |       `string`       | -           |
| `links`       |   `struct Link[]`    | -           |
| `attributes`  | `struct Attribute[]` | -           |
| `icons`       |    `struct Icons`    | -           |
| `images`      |   `struct Images`    | -           |
| `assets`      |   `struct Assets`    | -           |

#### Returns

| Name |   Type   | Description |
| ---- | :------: | ----------- |
| `0`  | `string` | -           |

<br/>

### toLSP4MetadataJSON

:::caution Warning

To store it as a VerifiableURI, use [`toLSP4MetadataVerifiableURI`](#tolsp4metadataverifiableuri): the hash must be computed over the JSON content, not over this data URI.

:::

```solidity
function toLSP4MetadataJSON(
  string name,
  string description,
  struct Link[] links,
  struct Attribute[] attributes,
  struct Icons icons,
  struct Images images,
  struct Assets assets
) internal pure returns (string);
```

Build the LSP4 Metadata JSON and return it as a base64 encoded data URI `data:application/json;base64,<base64(JSON)>`.

#### Parameters

| Name          |         Type         | Description |
| ------------- | :------------------: | ----------- |
| `name`        |       `string`       | -           |
| `description` |       `string`       | -           |
| `links`       |   `struct Link[]`    | -           |
| `attributes`  | `struct Attribute[]` | -           |
| `icons`       |    `struct Icons`    | -           |
| `images`      |   `struct Images`    | -           |
| `assets`      |   `struct Assets`    | -           |

#### Returns

| Name |   Type   | Description |
| ---- | :------: | ----------- |
| `0`  | `string` | -           |

<br/>

### toLSP4MetadataVerifiableURI

```solidity
function toLSP4MetadataVerifiableURI(
  string name,
  string description,
  struct Link[] links,
  struct Attribute[] attributes,
  struct Icons icons,
  struct Images images,
  struct Assets assets
) internal pure returns (bytes);
```

Build the LSP4 Metadata JSON and encode it as a VerifiableURI whose hash is `keccak256(JSON)` and whose URL is the base64 data URI of that JSON. The result can be set directly as the value of the `LSP4Metadata` data key.

#### Parameters

| Name          |         Type         | Description |
| ------------- | :------------------: | ----------- |
| `name`        |       `string`       | -           |
| `description` |       `string`       | -           |
| `links`       |   `struct Link[]`    | -           |
| `attributes`  | `struct Attribute[]` | -           |
| `icons`       |    `struct Icons`    | -           |
| `images`      |   `struct Images`    | -           |
| `assets`      |   `struct Assets`    | -           |

#### Returns

| Name |  Type   | Description |
| ---- | :-----: | ----------- |
| `0`  | `bytes` | -           |

<br/>

### toJSONDataURI

```solidity
function toJSONDataURI(string json) internal pure returns (string);
```

Wrap `json` in a base64 encoded data URI `data:application/json;base64,...`.

#### Parameters

| Name   |   Type   | Description |
| ------ | :------: | ----------- |
| `json` | `string` | -           |

#### Returns

| Name |   Type   | Description |
| ---- | :------: | ----------- |
| `0`  | `string` | -           |

<br/>

### toVerifiableURI

:::caution Warning

`data` is hashed exactly as given. Clients verify the hash against the content behind the URL (for a data URI: its decoded payload), so do not pass a data URI here. Use [`toVerifiableURI(string,string)`](#toverifiableuri) or [`toLSP4MetadataVerifiableURI`](#tolsp4metadataverifiableuri) instead.

:::

```solidity
function toVerifiableURI(
  string data
) internal pure returns (bytes verifiableURI);
```

Encode a VerifiableURI with keccak256 verification, where `data` is used as both the hashed content and the URL.

#### Parameters

| Name   |   Type   | Description |
| ------ | :------: | ----------- |
| `data` | `string` | -           |

#### Returns

| Name            |  Type   | Description |
| --------------- | :-----: | ----------- |
| `verifiableURI` | `bytes` | -           |

<br/>

### toVerifiableURI

```solidity
function toVerifiableURI(
  string content,
  string url
) internal pure returns (bytes verifiableURI);
```

Encode a VerifiableURI with keccak256 verification: the hash is computed over `content` (e.g. a JSON file) and `url` is where this content can be retrieved (e.g. `ipfs://...` or a data URI from [`toJSONDataURI`](#tojsondatauri)).

#### Parameters

| Name      |   Type   | Description |
| --------- | :------: | ----------- |
| `content` | `string` | -           |
| `url`     | `string` | -           |

#### Returns

| Name            |  Type   | Description |
| --------------- | :-----: | ----------- |
| `verifiableURI` | `bytes` | -           |

<br/>
