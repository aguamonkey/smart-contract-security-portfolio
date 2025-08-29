// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IPriceFeed {
    function latestAnswer() external view returns (int256);
}

contract NaiveOracleFixed {
    IPriceFeed public immutable feed; // e.g., Chainlink-style aggregator

    constructor(address _feed) { feed = IPriceFeed(_feed); }

    function priceDVTinWETH() external view returns (uint256) {
        int256 p = feed.latestAnswer();
        require(p > 0, "bad feed");
        return uint256(p); // assume 1e18-scaled WETH per DVT
    }
}
