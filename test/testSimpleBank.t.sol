// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;
import {Test} from "forge-std/Test.sol";
import {SimpleBank} from "../src/SimpleBank.sol";

contract TestSimpleBank is Test {
    SimpleBank bank;

    address alice = makeAddr("alice");
    address bob = makeAddr("bob");

    function setUp() public {
        bank = new SimpleBank();
    }

    function testDepositeIncreasesUserBalance() public {
        hoax(alice, 5 ether);
        bank.deposit{value: 2 ether}();

        vm.prank(alice);
        uint256 balance = bank.getBalance();
        assertEq(
            balance,
            2 ether,
            "Alice should have 2 ETH in her bank account."
        );
    }

    function testWithdrawReducesUserBalance() public {
        hoax(alice, 5 ether);
        bank.deposit{value: 3 ether}();

        vm.prank(alice);
        bank.withdraw(1 ether);

        vm.prank(alice);
        uint256 balance = bank.getBalance();
        assertEq(
            balance,
            2 ether,
            "Alice should have 2 ETH in the bank account."
        );
    }

    function testTotalBalanceMatchDeposit() public {
        hoax(alice, 5 ether);
        bank.deposit{value: 2 ether}();

        hoax(bob, 5 ether);
        bank.deposit{value: 2 ether}();

        uint256 totalBalanceInContract = bank.getBankBalance();
        assertEq(
            totalBalanceInContract,
            4 ether,
            "Total balance should equal all the deposits."
        );
    }

    function testResistZeroDeposit() public {
        hoax(alice, 5 ether);
        vm.expectRevert("Send more ETH");
        bank.deposit{value: 0}();
    }

    function testCannotWithdrawTooMuch() public {
        hoax(alice, 1 ether);
        bank.deposit{value: 1 ether}();

        vm.prank(alice);
        vm.expectRevert("Insufficient Balance");
        bank.withdraw(2 ether);
    }

    // ------------------------------------------------------------------
    //                    Fuzz Testing Time
    // ------------------------------------------------------------------
    function testFuzzDepositeWithdraw(uint256 amount) public {
        vm.deal(alice, 10 ether);
        vm.startPrank(alice);
        vm.assume(amount > 0 && amount < 8 ether);

        bank.deposit{value: amount}();

        bank.withdraw(amount);
        vm.stopPrank();
        vm.prank(alice);
        uint256 balance = bank.getBalance();
        assertEq(balance, 0, "Balance should be zero after withdrawal");
    }
}
