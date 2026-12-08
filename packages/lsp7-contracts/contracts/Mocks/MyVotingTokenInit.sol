// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.27;

import {LSP7VotesInitAbstract} from "../extensions/LSP7Votes/LSP7VotesInitAbstract.sol";

/**
 * @dev Initializable mock of {LSP7VotesInitAbstract}.
 * Used to execute `delegateBySig` on the proxy variant of the votes extension.
 */
contract MyVotingTokenInit is LSP7VotesInitAbstract {
    function initialize(
        string calldata name_,
        string calldata symbol_,
        address newOwner_,
        uint256 lsp4TokenType_,
        bool isNonDivisible_,
        string calldata version_
    ) external initializer {
        _initialize(
            name_,
            symbol_,
            newOwner_,
            lsp4TokenType_,
            isNonDivisible_,
            version_
        );
    }

    function mint(address rec, uint256 amount) public {
        _mint(rec, amount, true, "");
    }
}
