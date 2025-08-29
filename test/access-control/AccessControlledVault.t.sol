// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../../vulnerabilities/access-control/AccessControlledVault.sol";
import "../../vulnerabilities/access-control/AccessControlledVaultFixed.sol";

contract AccessControlTest is Test {
    AccessControlledVault vault;
    address attacker = address(0xBEEF);
    address victim   = address(0xCAFE);

    function setUp() public {
        vault = new AccessControlledVault();

        vm.deal(victim, 10 ether);
        vm.prank(victim);
        vault.deposit{value: 10 ether}();

        vm.deal(attacker, 1 ether);
    }

    function test_AttackerStealsVictimFunds() public {
        vm.startPrank(attacker);
        vault.setWithdrawer(attacker);               // exploit missing onlyOwner
        vault.withdrawFrom(victim, 10 ether);        // steal victim funds
        vm.stopPrank();

        assertEq(address(vault).balance, 0, "vault should be drained");
        assertEq(vault.balances(victim), 0, "victim balance zeroed");
        assertEq(attacker.balance, 11 ether, "attacker profited 10 ETH");
    }

    function testFixed_AttackerCannotSetWithdrawer() public {
        AccessControlledVaultFixed fixedVault = new AccessControlledVaultFixed();

        vm.prank(attacker);
        vm.expectRevert("not owner");
        fixedVault.setWithdrawer(attacker);
    }
}
