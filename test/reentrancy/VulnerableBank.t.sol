// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../../vulnerabilities/reentrancy/VulnerableBank.sol";
import "../../vulnerabilities/reentrancy/ReentrancyExploit.sol";

contract VulnerableBankTest is Test {
    VulnerableBank bank;
    ReentrancyExploit expl;
    address attacker = address(0xBEEF);
    address user     = address(0xCAFE);

    function setUp() public {
        bank = new VulnerableBank();

        // Seed bank with victim funds
        vm.deal(user, 10 ether);
        vm.prank(user);
        bank.deposit{value: 10 ether}();

        // Prepare attacker & exploit
        vm.deal(attacker, 1 ether);
        expl = new ReentrancyExploit(address(bank));
    }

    function test_ReentrancyDrainsBank() public {
        vm.startPrank(attacker);
        expl.attack{value: 1 ether}();
        vm.stopPrank();

        // Bank drained (10 victim + 1 attacker deposit paid out multiple times)
        assertEq(address(bank).balance, 0, "bank should be drained");
        assertGt(address(expl).balance, 1 ether, "exploit profited");
    }
}
