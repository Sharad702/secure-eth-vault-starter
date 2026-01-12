# Secure ETH Vault Challenge

> Web3Proof Challenge — Prove you can protect user funds

## 🎯 Objective

Fix the security vulnerabilities in this ETH vault contract.

## ⚠️ The Problem

This vault contract has **critical vulnerabilities**:
1. Reentrancy in withdraw function
2. Missing access control on admin functions
3. No input validation

Your job: **Fix them before attackers exploit them.**

## 📋 Requirements

- [ ] Fix the reentrancy vulnerability
- [ ] Add proper access control (Ownable or AccessControl)
- [ ] Add input validation
- [ ] Write tests proving vulnerabilities are fixed
- [ ] Maintain the same external interface
- [ ] Gas cost should not increase significantly

## 🛠 Setup

```bash
# Install Foundry if needed
curl -L https://foundry.paradigm.xyz | bash
foundryup

# Clone and setup
git clone https://github.com/YOUR_USERNAME/secure-eth-vault-starter
cd secure-eth-vault-starter
forge install
forge build
```

## 📁 Structure

```
├── src/
│   └── Vault.sol           # VULNERABLE - Fix this!
├── test/
│   └── Vault.t.sol         # Add your tests here
├── script/
│   └── Deploy.s.sol
└── foundry.toml
```

## 🔍 Known Vulnerabilities

### 1. Reentrancy
```solidity
// VULNERABLE: State updated after external call
function withdraw(uint256 amount) external {
    require(balances[msg.sender] >= amount);
    (bool success, ) = msg.sender.call{value: amount}("");  // External call
    balances[msg.sender] -= amount;  // State update AFTER call = BAD
}
```

### 2. Missing Access Control
```solidity
// VULNERABLE: Anyone can call admin functions
function setFee(uint256 _fee) external {
    fee = _fee;  // No onlyOwner modifier!
}
```

## ✅ Evaluation Criteria

| Criteria | Points |
|----------|--------|
| Reentrancy fixed | 25 |
| Access control added | 20 |
| Input validation | 10 |
| Tests for reentrancy | 15 |
| Tests for access control | 15 |
| Code quality | 10 |
| Gas efficiency | 5 |

**Pass threshold: 60/100**

## 📤 Submission

1. Fork this repository
2. Fix all vulnerabilities
3. Write comprehensive tests
4. Push to your fork
5. Submit on [Web3Proof](https://web3proof.dev)

## 💡 Tips

- Use OpenZeppelin's `ReentrancyGuard`
- Follow Checks-Effects-Interactions pattern
- Use `Ownable` or `AccessControl` for permissions
- Write attack tests that FAIL on the fixed contract

## 📚 Resources

- [Reentrancy Attacks](https://solidity-by-example.org/hacks/re-entrancy/)
- [OpenZeppelin Contracts](https://docs.openzeppelin.com/contracts)
- [Foundry Book](https://book.getfoundry.sh/)

---

Good luck! 🛡️
