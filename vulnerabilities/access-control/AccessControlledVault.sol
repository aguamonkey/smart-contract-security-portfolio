// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title AccessControlledVault (VULNERABLE)
 * @notice Missing ownership check on setWithdrawer lets an attacker become the withdrawer
 *         and steal other users' deposits via withdrawFrom().
 */
contract AccessControlledVault {
    address public owner;
    address public withdrawer;
    mapping(address => uint256) public balances;

    constructor() {
        owner = msg.sender;
        withdrawer = msg.sender;
    }

    function deposit() external payable {
        balances[msg.sender] += msg.value;
    }

    // VULNERABLE: should be onlyOwner
    function setWithdrawer(address _w) external {
        withdrawer = _w;
    }

    function withdraw(uint256 amount) external {
        require(balances[msg.sender] >= amount, "insufficient");
        balances[msg.sender] -= amount;
        (bool ok, ) = msg.sender.call{value: amount}("");
        require(ok, "xfer fail");
    }

    // Intended for an off-chain service; guarded only by `withdrawer`
    function withdrawFrom(address user, uint256 amount) external {
        require(msg.sender == withdrawer, "not withdrawer");
        require(balances[user] >= amount, "insufficient");
        balances[user] -= amount;
        (bool ok, ) = msg.sender.call{value: amount}("");
        require(ok, "xfer fail");
    }
}
