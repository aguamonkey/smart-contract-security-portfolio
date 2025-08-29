// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./MockERC20.sol";
import "./NaiveOracle.sol";

/**
 * @dev Collateralized borrowing of DVT against WETH using spot price from NaiveOracle.
 */
contract LendingPool {
    MockERC20 public immutable dvt;
    MockERC20 public immutable weth;
    NaiveOracle public immutable oracle;

    // 100% collateral (for clarity)
    uint256 public constant COLLATERAL_FACTOR_BPS = 10_000;

    mapping(address => uint256) public collateralWETH;

    constructor(address _dvt, address _weth, address _oracle) {
        dvt = MockERC20(_dvt);
        weth = MockERC20(_weth);
        oracle = NaiveOracle(_oracle);
    }

    function fundDVT(uint256 amount) external {
        dvt.transferFrom(msg.sender, address(this), amount);
    }

    function depositCollateral(uint256 amountWeth) external {
        weth.transferFrom(msg.sender, address(this), amountWeth);
        collateralWETH[msg.sender] += amountWeth;
    }

    function borrow(uint256 amountDvt) external {
        uint256 price = oracle.priceDVTinWETH(); // WETH per DVT (1e18 scale)
        uint256 required = (amountDvt * price) / 1e18;
        required = (required * COLLATERAL_FACTOR_BPS) / 10_000;
        require(collateralWETH[msg.sender] >= required, "insufficient collateral");
        dvt.transfer(msg.sender, amountDvt);
    }
}
