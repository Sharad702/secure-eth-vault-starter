// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "forge-std/Test.sol";
import "../src/Vault.sol";

contract VaultTest is Test {
    Vault public vault;
    address public owner;
    address public user1;
    address public user2;
    address public attacker;

    function setUp() public {
        owner = address(this);
        user1 = makeAddr("user1");
        user2 = makeAddr("user2");
        attacker = makeAddr("attacker");
        
        vault = new Vault();
        
        // Fund test accounts
        vm.deal(user1, 10 ether);
        vm.deal(user2, 10 ether);
        vm.deal(attacker, 1 ether);
    }

    function test_Deposit() public {
        vm.prank(user1);
        vault.deposit{value: 1 ether}();
        
        assertEq(vault.balances(user1), 1 ether);
        assertEq(vault.totalDeposits(), 1 ether);
    }

    function test_Withdraw() public {
        vm.prank(user1);
        vault.deposit{value: 1 ether}();
        
        vm.prank(user1);
        vault.withdraw(0.5 ether);
        
        assertEq(vault.balances(user1), 0.5 ether);
    }

    // TODO: Add test for reentrancy attack
    // This test should PASS on vulnerable contract, FAIL on fixed contract
    function test_ReentrancyAttack() public {
        // TODO: Deploy attacker contract
        // TODO: Attempt reentrancy attack
        // TODO: Assert attack fails on fixed contract
    }

    // TODO: Add test for access control
    function test_OnlyOwnerCanSetFee() public {
        // TODO: Test that non-owner cannot set fee
        // This should REVERT on fixed contract
    }

    // TODO: Add test for emergency withdraw access control
    function test_OnlyOwnerCanEmergencyWithdraw() public {
        // TODO: Test that non-owner cannot emergency withdraw
    }
}

/// @notice Attacker contract for reentrancy test
/// TODO: Implement this
contract ReentrancyAttacker {
    Vault public vault;
    uint256 public attackCount;
    
    constructor(address _vault) {
        vault = Vault(_vault);
    }
    
    function attack() external payable {
        // TODO: Implement attack
    }
    
    receive() external payable {
        // TODO: Implement reentrancy callback
    }
}
