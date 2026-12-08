// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.27;

/// @notice Index `index` is out of bounds. Total supply is `totalSupply`.
/// @dev Reverts when querying {tokenAt} with an `index` that is not strictly below the {totalSupply}.
error LSP8EnumerableIndexOutOfBounds(uint256 index, uint256 totalSupply);
