# Reentrancy Vulnerability Analysis

## Vulnerability Details
**Type**: Reentrancy  
**Severity**: Critical  
**CVSS Score**: 9.8

## Attack Vector
The `withdraw()` function violates the Checks-Effects-Interactions pattern by:
1. Making an external call before updating state
2. Using `call()` which forwards all gas
3. Not implementing a reentrancy guard

## Exploit Mechanism
1. Attacker deploys exploit contract
2. Deposits initial amount
3. Calls withdraw, triggering receive()
4. receive() recursively calls withdraw
5. Drains contract balance

## Mitigation
```solidity
// FIXED: CEI Pattern
function withdraw(uint256 _amount) public {
    require(balances[msg.sender] >= _amount, "Insufficient balance");
    
    // Update state BEFORE external call
    balances[msg.sender] -= _amount;
    
    // External call last
    (bool success, ) = msg.sender.call{value: _amount}("");
    require(success, "Transfer failed");
}
```

## Additional Protections
- Use OpenZeppelin's ReentrancyGuard
- Implement pull payment pattern
- Consider using transfer() for simple ETH sends (gas limited)

## Real-World Examples
- The DAO Hack (2016): $60M loss
- Cream Finance (2021): $18.8M loss
- Siren Protocol (2021): $3.5M loss
