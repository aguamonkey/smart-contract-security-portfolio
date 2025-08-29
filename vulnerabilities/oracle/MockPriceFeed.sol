// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MockPriceFeed {
    int256 public price; // 1e18-scaled WETH per DVT

    constructor(int256 _price) { price = _price; }

    function latestAnswer() external view returns (int256) { return price; }

    function set(int256 p) external { price = p; }
}
