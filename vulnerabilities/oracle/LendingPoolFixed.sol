// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./MockERC20.sol";
import "./NaiveOracleFixed.sol";

contract LendingPoolFixed {
    MockERC20 public immutable dvt;
    MockERC20 public immutable weth;
    NaiveOracleFixed public immutable oracle;

    uint256 public constant COLLATERAL_FACTOR_BPS = 10_000; // 100%

    mapping(address => uint256) public collateralWETH;

    constructor(address _dvt, address _weth, address _oracle) {
        dvt = MockERC20(_dvt);
        weth = MockERC20(_weth);
        oracle = NaiveOracleFixed(_oracle);
    }

    function fundDVT(uint256 amount) external {
        dvt.transferFrom(msg.sender, address(this), amount);
    }

    function depositCollateral(uint256 amountWeth) external {
        weth.transferFrom(msg.sender, address(this), amountWeth);
        collateralWETH[msg.sender] += amountWeth;
    }

    function borrow(uint256 amountDvt) external {
        uint256 price = oracle.priceDVTinWETH(); // trusted price
        uint256 required = (amountDvt * price) / 1e18;
        required = (required * COLLATERAL_FACTOR_BPS) / 10_000;
        require(collateralWETH[msg.sender] >= required, "insufficient collateral");
        dvt.transfer(msg.sender, amountDvt);
    }
}
