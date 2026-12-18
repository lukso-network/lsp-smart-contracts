<!-- This file is auto-generated. Do not edit! -->
<!-- Check `@lukso-network/lsp-smart-contracts/CONTRIBUTING.md#solidity-code-comments` for more information. -->

# AccessControlExtendedInitAbstract

:::info Solidity implementation

[`AccessControlExtendedInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/AccessControlExtendedInitAbstract.sol)

:::

> AccessControlExtendedInitAbstract

Proxy/initializable variant of [`AccessControlExtendedAbstract`](#accesscontrolextendedabstract). Uses `__AccessControlExtended_init` / `__AccessControlExtended_init_unchained` instead of a constructor, both guarded by `onlyInitializing`.

## Public Methods

Public methods are accessible externally from users, allowing interaction with this function from dApps or other smart contracts.
When marked as 'public', a method can be called both externally and internally, on the other hand, when marked as 'external', a method can only be called externally.

### DEFAULT_ADMIN_ROLE

:::note References

- Solidity implementation: [`AccessControlExtendedInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/AccessControlExtendedInitAbstract.sol)
- Function signature: `DEFAULT_ADMIN_ROLE()`
- Function selector: `0xa217fddf`

:::

```solidity
function DEFAULT_ADMIN_ROLE() external view returns (bytes32);
```

The default admin role. Value is `bytes32(0)` per OZ convention.

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `bytes32` | -           |

<br/>

### getRoleAdmin

:::note References

- Solidity implementation: [`AccessControlExtendedInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/AccessControlExtendedInitAbstract.sol)
- Function signature: `getRoleAdmin(bytes32)`
- Function selector: `0x248a9ca3`

:::

```solidity
function getRoleAdmin(bytes32 role) external view returns (bytes32);
```

Returns the admin role that controls `role`. See [`grantRole`](#grantrole) and [`revokeRole`](#revokerole). To change a role's admin, use [`AccessControl-_setRoleAdmin`](#accesscontrol-_setroleadmin).

#### Parameters

| Name   |   Type    | Description |
| ------ | :-------: | ----------- |
| `role` | `bytes32` | -           |

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `bytes32` | -           |

<br/>

### getRoleMember

:::note References

- Solidity implementation: [`AccessControlExtendedInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/AccessControlExtendedInitAbstract.sol)
- Function signature: `getRoleMember(bytes32,uint256)`
- Function selector: `0x9010d07c`

:::

```solidity
function getRoleMember(
  bytes32 role,
  uint256 index
) external view returns (address);
```

Returns one of the accounts that have `role`. `index` must be a value between 0 and [`getRoleMemberCount`](#getrolemembercount), non-inclusive. Role bearers are not sorted in any particular way, and their ordering may change at any point. WARNING: When using [`getRoleMember`](#getrolemember) and [`getRoleMemberCount`](#getrolemembercount), make sure you perform all queries on the same block. See the [**following**](https://forum.openzeppelin.com/t/iterating-over-elements-on-enumerableset-in-openzeppelin-contracts/2296[forum) post] for more information.

#### Parameters

| Name    |   Type    | Description |
| ------- | :-------: | ----------- |
| `role`  | `bytes32` | -           |
| `index` | `uint256` | -           |

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `address` | -           |

<br/>

### getRoleMemberCount

:::note References

- Solidity implementation: [`AccessControlExtendedInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/AccessControlExtendedInitAbstract.sol)
- Function signature: `getRoleMemberCount(bytes32)`
- Function selector: `0xca15c873`

:::

```solidity
function getRoleMemberCount(bytes32 role) external view returns (uint256);
```

Returns the number of accounts that have `role`. Can be used together with [`getRoleMember`](#getrolemember) to enumerate all bearers of a role.

#### Parameters

| Name   |   Type    | Description |
| ------ | :-------: | ----------- |
| `role` | `bytes32` | -           |

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `uint256` | -           |

<br/>

### getRoleMembers

:::note References

- Solidity implementation: [`AccessControlExtendedInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/AccessControlExtendedInitAbstract.sol)
- Function signature: `getRoleMembers(bytes32)`
- Function selector: `0xa3246ad3`

:::

:::caution Warning

This function copies the entire role membership set into memory. For roles with a large number of members, this may consume a significant amount of gas. If calling this function on-chain, consider calling `[`getRoleMember`](#getrolemember)` repeatedly, using `getRoleMemberCount` to know as max index. This function is primarily intended for off-chain usage.

:::

```solidity
function getRoleMembers(bytes32 role) external view returns (address[]);
```

_Returns all members that hold `role`._

Convenience function that returns the full membership array in a single call. Equivalent to calling [`getRoleMember`](#getrolemember) for each index from `0` to `getRoleMemberCount(role)

- 1`.

#### Parameters

| Name   |   Type    | Description                               |
| ------ | :-------: | ----------------------------------------- |
| `role` | `bytes32` | The role identifier to query members for. |

#### Returns

| Name |    Type     | Description                                                   |
| ---- | :---------: | ------------------------------------------------------------- |
| `0`  | `address[]` | An array of addresses that currently hold the specified role. |

<br/>

### grantRole

:::note References

- Solidity implementation: [`AccessControlExtendedInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/AccessControlExtendedInitAbstract.sol)
- Function signature: `grantRole(bytes32,address)`
- Function selector: `0x2f2ff15d`

:::

```solidity
function grantRole(bytes32 role, address account) external nonpayable;
```

Grants `role` to `account`.

<blockquote>

**Requirements:**

- The caller must hold the admin role for `role`.

</blockquote>

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `role`    | `bytes32` | -           |
| `account` | `address` | -           |

<br/>

### hasRole

:::note References

- Solidity implementation: [`AccessControlExtendedInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/AccessControlExtendedInitAbstract.sol)
- Function signature: `hasRole(bytes32,address)`
- Function selector: `0x91d14854`

:::

```solidity
function hasRole(bytes32 role, address account) external view returns (bool);
```

Returns `true` if `account` has been granted `role`.

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `role`    | `bytes32` | -           |
| `account` | `address` | -           |

#### Returns

| Name |  Type  | Description |
| ---- | :----: | ----------- |
| `0`  | `bool` | -           |

<br/>

### owner

:::note References

- Solidity implementation: [`AccessControlExtendedInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/AccessControlExtendedInitAbstract.sol)
- Function signature: `owner()`
- Function selector: `0x8da5cb5b`

:::

```solidity
function owner() external view returns (address);
```

Returns the address of the current owner.

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `address` | -           |

<br/>

### renounceOwnership

:::note References

- Solidity implementation: [`AccessControlExtendedInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/AccessControlExtendedInitAbstract.sol)
- Function signature: `renounceOwnership()`
- Function selector: `0x715018a6`

:::

```solidity
function renounceOwnership() external nonpayable;
```

Leaves the contract without owner. It will not be possible to call `onlyOwner` functions. Can only be called by the current owner. NOTE: Renouncing ownership will leave the contract without an owner, thereby disabling any functionality that is only available to the owner.

<br/>

### renounceRole

:::note References

- Solidity implementation: [`AccessControlExtendedInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/AccessControlExtendedInitAbstract.sol)
- Function signature: `renounceRole(bytes32,address)`
- Function selector: `0x36568abe`

:::

:::caution Warning

The current owner cannot renounce `DEFAULT_ADMIN_ROLE` to prevent locking the contract out of role administration.

:::

```solidity
function renounceRole(
  bytes32 role,
  address callerConfirmation
) external nonpayable;
```

Allows `msg.sender` to renounce their own `role`. The `callerConfirmation` parameter must equal `msg.sender` to prevent accidental renouncement (OZ pattern). Renouncing triggers data cleanup.

<blockquote>

**Emitted events:**

- Emits [`RoleRevoked`](#rolerevoked) if `msg.sender` currently holds `role` and successfully revokes it for itself.

</blockquote>

#### Parameters

| Name                 |   Type    | Description |
| -------------------- | :-------: | ----------- |
| `role`               | `bytes32` | -           |
| `callerConfirmation` | `address` | -           |

<br/>

### revokeRole

:::note References

- Solidity implementation: [`AccessControlExtendedInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/AccessControlExtendedInitAbstract.sol)
- Function signature: `revokeRole(bytes32,address)`
- Function selector: `0xd547741f`

:::

:::caution Warning

`DEFAULT_ADMIN_ROLE` cannot be removed from the current owner to prevent lockout.

:::

```solidity
function revokeRole(bytes32 role, address account) external nonpayable;
```

Revokes `role` from `account`. The caller must hold the admin role for `role`.

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `role`    | `bytes32` | -           |
| `account` | `address` | -           |

<br/>

### rolesOf

:::note References

- Solidity implementation: [`AccessControlExtendedInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/AccessControlExtendedInitAbstract.sol)
- Function signature: `rolesOf(address)`
- Function selector: `0x2de94807`

:::

```solidity
function rolesOf(address account) external view returns (bytes32[]);
```

_Returns all roles assigned to `account`._

Uses a reverse lookup to enumerate all roles held by a given address.

#### Parameters

| Name      |   Type    | Description                     |
| --------- | :-------: | ------------------------------- |
| `account` | `address` | The address to query roles for. |

#### Returns

| Name |    Type     | Description                                           |
| ---- | :---------: | ----------------------------------------------------- |
| `0`  | `bytes32[]` | An array of role identifiers assigned to the account. |

<br/>

### setRoleAdmin

:::note References

- Solidity implementation: [`AccessControlExtendedInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/AccessControlExtendedInitAbstract.sol)
- Function signature: `setRoleAdmin(bytes32,bytes32)`
- Function selector: `0x1e4e0091`

:::

:::caution Warning

- DO NOT expose this function without `onlyOwner` or `onlyRole(DEFAULT_ADMIN_ROLE)` access control.
- Be aware that calling `setRoleAdmin(X, X)` creates a self-admin where nobody can grant role `X` unless someone already holds role `X`.

:::

```solidity
function setRoleAdmin(bytes32 role, bytes32 adminRole) external nonpayable;
```

_Sets a new admin role for `role`._

Sets `adminRole` as the admin of `role`. Available for extensions to configure custom admin hierarchies.

<blockquote>

**Requirements:**

- `role` cannot be the `DEFAULT_ADMIN_ROLE`.
- The caller must hold the `DEFAULT_ADMIN_ROLE`.

</blockquote>

<blockquote>

**Emitted events:**

- [`RoleAdminChanged`](#roleadminchanged) with the previous and new admin roles.

</blockquote>

#### Parameters

| Name        |   Type    | Description                                        |
| ----------- | :-------: | -------------------------------------------------- |
| `role`      | `bytes32` | The role identifier being configured.              |
| `adminRole` | `bytes32` | The role that will become the new admin of `role`. |

<br/>

### supportsInterface

:::note References

- Solidity implementation: [`AccessControlExtendedInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/AccessControlExtendedInitAbstract.sol)
- Function signature: `supportsInterface(bytes4)`
- Function selector: `0x01ffc9a7`

:::

```solidity
function supportsInterface(bytes4 interfaceId) external view returns (bool);
```

Returns true for [`IAccessControl`](#iaccesscontrol), [`IAccessControlEnumerable`](#iaccesscontrolenumerable) and [`IAccessControlExtended`](#iaccesscontrolextended).

#### Parameters

| Name          |   Type   | Description |
| ------------- | :------: | ----------- |
| `interfaceId` | `bytes4` | -           |

#### Returns

| Name |  Type  | Description |
| ---- | :----: | ----------- |
| `0`  | `bool` | -           |

<br/>

### transferOwnership

:::note References

- Solidity implementation: [`AccessControlExtendedInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/AccessControlExtendedInitAbstract.sol)
- Function signature: `transferOwnership(address)`
- Function selector: `0xf2fde38b`

:::

```solidity
function transferOwnership(address newOwner) external nonpayable;
```

Transfers ownership of the contract to a new account (`newOwner`). Can only be called by the current owner.

#### Parameters

| Name       |   Type    | Description |
| ---------- | :-------: | ----------- |
| `newOwner` | `address` | -           |

<br/>

## Internal Methods

Any method labeled as `internal` serves as utility function within the contract. They can be used when writing solidity contracts that inherit from this contract. These methods can be extended or modified by overriding their internal behavior to suit specific needs.

Internal functions cannot be called externally, whether from other smart contracts, dApp interfaces, or backend services. Their restricted accessibility ensures that they remain exclusively available within the context of the current contract, promoting controlled and encapsulated usage of these internal utilities.

### \_\_AccessControlExtended_init

```solidity
function __AccessControlExtended_init() internal nonpayable;
```

Chained initializer that grants DEFAULT_ADMIN_ROLE to the initial owner, so they appear in enumeration (getRoleMember, rolesOf) and can administer roles from initialization.

<br/>

### \_\_AccessControlExtended_init_unchained

```solidity
function __AccessControlExtended_init_unchained() internal nonpayable;
```

Standalone initializer. Only grants DEFAULT_ADMIN_ROLE to the contract owner. Use when the LSP8 base is already initialized through another path.

<br/>

### \_grantRole

```solidity
function _grantRole(bytes32 role, address account) internal nonpayable;
```

Grants `role` to `account`. No-op if the account already holds the role (matching OZ behavior). Updates both forward and reverse lookups.

<blockquote>

**Emitted events:**

- [`RoleGranted`](#rolegranted) if the role was newly granted.

</blockquote>

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `role`    | `bytes32` | -           |
| `account` | `address` | -           |

<br/>

### \_revokeRole

```solidity
function _revokeRole(bytes32 role, address account) internal nonpayable;
```

Revokes `role` from `account`. No-op if the account does not hold the role. Auto-clears auxiliary data if any exists.

<blockquote>

**Emitted events:**

- Emits [`RoleRevoked`](#rolerevoked) if the role was revoked.

</blockquote>

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `role`    | `bytes32` | -           |
| `account` | `address` | -           |

<br/>

### \_checkRole

:::caution Warning

Overriding this function changes the behavior of the [`onlyRole`](#onlyrole) modifier.

:::

```solidity
function _checkRole(bytes32 role) internal view;
```

Checks that `msg.sender` has `role`. Reverts with [`AccessControlUnauthorizedAccount`](#accesscontrolunauthorizedaccount) if the check fails.

#### Parameters

| Name   |   Type    | Description |
| ------ | :-------: | ----------- |
| `role` | `bytes32` | -           |

<br/>

### \_checkRole

```solidity
function _checkRole(bytes32 role, address account) internal view;
```

Checks that `account` has `role`. Reverts with [`AccessControlUnauthorizedAccount`](#accesscontrolunauthorizedaccount) if the account does not explicitly hold the role.

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `role`    | `bytes32` | -           |
| `account` | `address` | -           |

<br/>

### \_hasRole

```solidity
function _hasRole(bytes32 role, address account) internal view returns (bool);
```

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `role`    | `bytes32` | -           |
| `account` | `address` | -           |

#### Returns

| Name |  Type  | Description |
| ---- | :----: | ----------- |
| `0`  | `bool` | -           |

<br/>

### \_setRoleAdmin

```solidity
function _setRoleAdmin(bytes32 role, bytes32 adminRole) internal nonpayable;
```

#### Parameters

| Name        |   Type    | Description |
| ----------- | :-------: | ----------- |
| `role`      | `bytes32` | -           |
| `adminRole` | `bytes32` | -           |

<br/>

### \_transferOwnership

:::info

When renouncing ownership, roles are only removed from the old owner. Roles are not passed to `address(0)` (being the `newOwner` in the case of renounce ownership).

:::

:::caution Warning

- Gas cost scales linearly with the number of roles the old owner holds.
- Auxiliary role data set on the old owner is transferred to the new owner if ownership is transferred.
- Transferring ownership to self will still clear then restore the old owner's auxiliary role data.
- If the old owner holds a large number of roles, the transaction may approach or exceed the block gas limit and fail. Avoid assigning too many roles to the owner to ensure ownership transfers remain callable.

:::

```solidity
function _transferOwnership(address newOwner) internal nonpayable;
```

Overrides `_transferOwnership` to automatically transfer ALL roles held by the old owner to the new owner. This includes `DEFAULT_ADMIN_ROLE` and any other custom roles the old owner was assigned. For each role held by the old owner:

1. The role is revoked from the old owner (including clearing auxiliary data).

2. The role is granted to the new owner (if not already held).

#### Parameters

| Name       |   Type    | Description |
| ---------- | :-------: | ----------- |
| `newOwner` | `address` | -           |

<br/>

### \_\_Ownable_init

```solidity
function __Ownable_init() internal nonpayable;
```

Initializes the contract setting the deployer as the initial owner.

<br/>

### \_\_Ownable_init_unchained

```solidity
function __Ownable_init_unchained() internal nonpayable;
```

<br/>

### \_checkOwner

```solidity
function _checkOwner() internal view;
```

Throws if the sender is not the owner.

<br/>

### \_\_Context_init

```solidity
function __Context_init() internal nonpayable;
```

<br/>

### \_\_Context_init_unchained

```solidity
function __Context_init_unchained() internal nonpayable;
```

<br/>

### \_msgSender

```solidity
function _msgSender() internal view returns (address);
```

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `address` | -           |

<br/>

### \_msgData

```solidity
function _msgData() internal view returns (bytes);
```

#### Returns

| Name |  Type   | Description |
| ---- | :-----: | ----------- |
| `0`  | `bytes` | -           |

<br/>

### \_contextSuffixLength

```solidity
function _contextSuffixLength() internal view returns (uint256);
```

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `uint256` | -           |

<br/>

### \_disableInitializers

```solidity
function _disableInitializers() internal nonpayable;
```

Locks the contract, preventing any future reinitialization. This cannot be part of an initializer call. Calling this in the constructor of a contract will prevent that contract from being initialized or reinitialized to any version. It is recommended to use this to lock implementation contracts that are designed to be called through proxies. Emits an [`Initialized`](#initialized) event the first time it is successfully executed.

<br/>

### \_getInitializedVersion

```solidity
function _getInitializedVersion() internal view returns (uint8);
```

Returns the highest version that has been initialized. See [`reinitializer`](#reinitializer).

#### Returns

| Name |  Type   | Description |
| ---- | :-----: | ----------- |
| `0`  | `uint8` | -           |

<br/>

### \_isInitializing

```solidity
function _isInitializing() internal view returns (bool);
```

Returns `true` if the contract is currently initializing. See [`onlyInitializing`](#onlyinitializing).

#### Returns

| Name |  Type  | Description |
| ---- | :----: | ----------- |
| `0`  | `bool` | -           |

<br/>

## Events

### Initialized

:::note References

- Solidity implementation: [`AccessControlExtendedInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/AccessControlExtendedInitAbstract.sol)
- Event signature: `Initialized(uint8)`
- Event topic hash: `0x7f26b83ff96e1f2b6a682f133852f6798a09c465da95921460cefb3847402498`

:::

```solidity
event Initialized(uint8 version);
```

Triggered when the contract has been initialized or reinitialized.

#### Parameters

| Name      |  Type   | Description |
| --------- | :-----: | ----------- |
| `version` | `uint8` | -           |

<br/>

### OwnershipTransferred

:::note References

- Solidity implementation: [`AccessControlExtendedInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/AccessControlExtendedInitAbstract.sol)
- Event signature: `OwnershipTransferred(address,address)`
- Event topic hash: `0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0`

:::

```solidity
event OwnershipTransferred(
  address indexed previousOwner,
  address indexed newOwner
);
```

#### Parameters

| Name                          |   Type    | Description |
| ----------------------------- | :-------: | ----------- |
| `previousOwner` **`indexed`** | `address` | -           |
| `newOwner` **`indexed`**      | `address` | -           |

<br/>

### RoleAdminChanged

:::note References

- Solidity implementation: [`AccessControlExtendedInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/AccessControlExtendedInitAbstract.sol)
- Event signature: `RoleAdminChanged(bytes32,bytes32,bytes32)`
- Event topic hash: `0xbd79b86ffe0ab8e8776151514217cd7cacd52c909f66475c3af44e129f0b00ff`

:::

```solidity
event RoleAdminChanged(
  bytes32 indexed role,
  bytes32 indexed previousAdminRole,
  bytes32 indexed newAdminRole
);
```

Emitted when `newAdminRole` is set as `role`'s admin role, replacing `previousAdminRole` `DEFAULT_ADMIN_ROLE` is the starting admin for all roles, despite [`RoleAdminChanged`](#roleadminchanged) not being emitted signaling this. _Available since v3.1._

#### Parameters

| Name                              |   Type    | Description |
| --------------------------------- | :-------: | ----------- |
| `role` **`indexed`**              | `bytes32` | -           |
| `previousAdminRole` **`indexed`** | `bytes32` | -           |
| `newAdminRole` **`indexed`**      | `bytes32` | -           |

<br/>

### RoleGranted

:::note References

- Solidity implementation: [`AccessControlExtendedInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/AccessControlExtendedInitAbstract.sol)
- Event signature: `RoleGranted(bytes32,address,address)`
- Event topic hash: `0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d`

:::

```solidity
event RoleGranted(
  bytes32 indexed role,
  address indexed account,
  address indexed sender
);
```

Emitted when `account` is granted `role`. `sender` is the account that originated the contract call, an admin role bearer except when using [`AccessControl-_setupRole`](#accesscontrol-_setuprole).

#### Parameters

| Name                    |   Type    | Description |
| ----------------------- | :-------: | ----------- |
| `role` **`indexed`**    | `bytes32` | -           |
| `account` **`indexed`** | `address` | -           |
| `sender` **`indexed`**  | `address` | -           |

<br/>

### RoleRevoked

:::note References

- Solidity implementation: [`AccessControlExtendedInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/AccessControlExtendedInitAbstract.sol)
- Event signature: `RoleRevoked(bytes32,address,address)`
- Event topic hash: `0xf6391f5c32d9c69d2a47ea670b442974b53935d1edc7fd64eb21e047a839171b`

:::

```solidity
event RoleRevoked(
  bytes32 indexed role,
  address indexed account,
  address indexed sender
);
```

Emitted when `account` is revoked `role`. `sender` is the account that originated the contract call:

- if using `revokeRole`, it is the admin role bearer

- if using `renounceRole`, it is the role bearer (i.e. `account`)

#### Parameters

| Name                    |   Type    | Description |
| ----------------------- | :-------: | ----------- |
| `role` **`indexed`**    | `bytes32` | -           |
| `account` **`indexed`** | `address` | -           |
| `sender` **`indexed`**  | `address` | -           |

<br/>

## Errors

### AccessControlBadConfirmation

:::note References

- Solidity implementation: [`AccessControlExtendedInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/AccessControlExtendedInitAbstract.sol)
- Error signature: `AccessControlBadConfirmation()`
- Error hash: `0x6697b232`

:::

```solidity
error AccessControlBadConfirmation();
```

Reverts error when the caller of the `renounceRole` function is not the expected one. NOTE: Do not confuse with [`AccessControlUnauthorizedAccount`](#accesscontrolunauthorizedaccount).

<br/>

### AccessControlCannotSetAdminForDefaultAdminRole

:::note References

- Solidity implementation: [`AccessControlExtendedInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/AccessControlExtendedInitAbstract.sol)
- Error signature: `AccessControlCannotSetAdminForDefaultAdminRole()`
- Error hash: `0xd0dc904b`

:::

```solidity
error AccessControlCannotSetAdminForDefaultAdminRole();
```

Reverts when trying to change the admin of the `DEFAULT_ADMIN_ROLE`. The `DEFAULT_ADMIN_ROLE` is its own admin, meaning only accounts with the `DEFAULT_ADMIN_ROLE` can grant or revoke it. This hierarchy cannot be changed.

<br/>

### AccessControlUnauthorizedAccount

:::note References

- Solidity implementation: [`AccessControlExtendedInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/AccessControlExtendedInitAbstract.sol)
- Error signature: `AccessControlUnauthorizedAccount(address,bytes32)`
- Error hash: `0xe2517d3f`

:::

```solidity
error AccessControlUnauthorizedAccount(address account, bytes32 neededRole);
```

Reverts when an address attempts a role-gated action and is missing the `neededRole`.

#### Parameters

| Name         |   Type    | Description                            |
| ------------ | :-------: | -------------------------------------- |
| `account`    | `address` | The address that attempted the action. |
| `neededRole` | `bytes32` | The role that was required.            |

<br/>
