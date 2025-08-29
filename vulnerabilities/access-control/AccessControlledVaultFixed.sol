// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract AccessControlledVaultFixed {
    address public owner;
    address public withdrawer;
    mapping(address => uint256) public balances;

    modifier onlyOwner() {
        require(msg.sender == owner, "not owner");
        _;
    }

    constructor() {
        owner = msg.sender;
        withdrawer = msg.sender;
    }

    function deposit() external payable {
        balances[msg.sender] += msg.value;
    }

    function setWithdrawer(address _w) external onlyOwner {
        withdrawer = _w;
    }

    function withdraw(uint256 amount) external {
        require(balances[msg.sender] >= amount, "insufficient");
        balances[msg.sender] -= amount;
        (bool ok, ) = msg.sender.call{value: amount}("");
        require(ok, "xfer fail");
    }

    function withdrawFrom(address user, uint256 amount) external {
        require(msg.sender == withdrawer, "not withdrawer");
        require(balances[user] >= amount, "insufficient");
        balances[user] -= amount;
        (bool ok, ) = msg.sender.call{value: amount}("");
        require(ok, "xfer fail");
    }
}
