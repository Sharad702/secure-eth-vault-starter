// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title ETH Vault
/// @notice A simple vault for depositing and withdrawing ETH
/// @dev ⚠️ THIS CONTRACT HAS VULNERABILITIES - FIX THEM!
contract Vault {
    mapping(address => uint256) public balances;
    uint256 public fee;
    uint256 public totalDeposits;
    
    event Deposit(address indexed user, uint256 amount);
    event Withdraw(address indexed user, uint256 amount);
    event FeeUpdated(uint256 newFee);

    /// @notice Deposit ETH into the vault
    function deposit() external payable {
        require(msg.value > 0, "Must deposit something");
        balances[msg.sender] += msg.value;
        totalDeposits += msg.value;
        emit Deposit(msg.sender, msg.value);
    }

    /// @notice Withdraw ETH from the vault
    /// @param amount Amount to withdraw
    /// @dev ⚠️ VULNERABLE: Reentrancy attack possible!
    function withdraw(uint256 amount) external {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        
        // ⚠️ BUG: External call before state update
        (bool success, ) = msg.sender.call{value: amount}("");
        require(success, "Transfer failed");
        
        // ⚠️ BUG: State updated AFTER external call
        balances[msg.sender] -= amount;
        totalDeposits -= amount;
        
        emit Withdraw(msg.sender, amount);
    }

    /// @notice Set the withdrawal fee
    /// @param _fee New fee amount
    /// @dev ⚠️ VULNERABLE: No access control!
    function setFee(uint256 _fee) external {
        // ⚠️ BUG: Anyone can call this!
        fee = _fee;
        emit FeeUpdated(_fee);
    }

    /// @notice Emergency withdraw all funds
    /// @dev ⚠️ VULNERABLE: No access control!
    function emergencyWithdraw() external {
        // ⚠️ BUG: Anyone can drain the contract!
        uint256 balance = address(this).balance;
        (bool success, ) = msg.sender.call{value: balance}("");
        require(success, "Transfer failed");
    }

    /// @notice Get vault balance
    function getBalance() external view returns (uint256) {
        return address(this).balance;
    }
}
