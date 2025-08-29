// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./SimpleLiquidityPool.sol";
import "./MockERC20.sol";

/**
 * @dev Vulnerable: spot price = WETH_reserve / DVT_reserve. Anyone can donate tokens to pool to skew reserves.
 */
contract NaiveOracle {
    SimpleLiquidityPool public immutable pool;

    constructor(address _pool) {
        pool = SimpleLiquidityPool(_pool);
    }

    /// @return price in WETH per 1 DVT, scaled by 1e18
    function priceDVTinWETH() public view returns (uint256) {
        (uint256 dvtRes, uint256 wethRes) = pool.reserves();
        require(dvtRes > 0 && wethRes > 0, "no reserves");
        return (wethRes * 1e18) / dvtRes;
    }
}
