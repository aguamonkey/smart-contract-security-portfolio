// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title VulnerableBank
 * @notice Reentrancy-vulnerable pattern that works under Solidity 0.8+
 * @dev DO NOT USE IN PRODUCTION
 */
contract VulnerableBank {
    mapping(address => uint256) public balances;

    function deposit() external payable {
        balances[msg.sender] += msg.value;
    }

    // VULNERABLE: external call before zeroing out the balance
    function withdrawAll() external {
        uint256 bal = balances[msg.sender];
        require(bal > 0, "Nothing to withdraw");

        // External call first (vulnerable)
        (bool ok, ) = msg.sender.call{value: bal}("");
        require(ok, "Transfer failed");

        // Effects after interactions (vulnerable)
        balances[msg.sender] = 0;
    }
}
