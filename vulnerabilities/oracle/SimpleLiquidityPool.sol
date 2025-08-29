// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./MockERC20.sol";

/**
 * @dev Holds DVT (token0) and WETH (token1). Anyone can transfer tokens directly to skew balances.
 */
contract SimpleLiquidityPool {
    MockERC20 public immutable token0; // DVT
    MockERC20 public immutable token1; // WETH

    constructor(address _token0, address _token1) {
        token0 = MockERC20(_token0);
        token1 = MockERC20(_token1);
    }

    function deposit(address token, uint256 amount) external {
        require(token == address(token0) || token == address(token1), "invalid token");
        MockERC20(token).transferFrom(msg.sender, address(this), amount);
    }

    function reserves() public view returns (uint256 r0, uint256 r1) {
        r0 = token0.balanceOf(address(this));
        r1 = token1.balanceOf(address(this));
    }
}
