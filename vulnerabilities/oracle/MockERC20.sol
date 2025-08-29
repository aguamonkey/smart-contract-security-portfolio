// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MockERC20 {
    string public name;
    string public symbol;
    uint8 public constant decimals = 18;

    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;
    address public owner;

    constructor(string memory n, string memory s) {
        name = n; symbol = s; owner = msg.sender;
    }

    function approve(address sp, uint256 v) external returns (bool) {
        allowance[msg.sender][sp] = v; return true;
    }

    function transfer(address to, uint256 v) external returns (bool) {
        require(balanceOf[msg.sender] >= v, "bal");
        unchecked { balanceOf[msg.sender] -= v; }
        balanceOf[to] += v; return true;
    }

    function transferFrom(address f, address to, uint256 v) external returns (bool) {
        uint256 a = allowance[f][msg.sender];
        require(a >= v, "allow");
        require(balanceOf[f] >= v, "bal");
        unchecked { allowance[f][msg.sender] = a - v; balanceOf[f] -= v; }
        balanceOf[to] += v; return true;
    }

    function mint(address to, uint256 v) external {
        require(msg.sender == owner, "not owner");
        balanceOf[to] += v;
    }
}
