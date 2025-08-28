# Smart Contract Security Checklist

## Before Audit

- [ ] All tests passing
- [ ] 100% line coverage
- [ ] Slither analysis clean
- [ ] Mythril scan complete
- [ ] Documentation complete

## Common Vulnerabilities

### High Severity

- [ ] Reentrancy attacks
- [ ] Integer overflow/underflow (pre-0.8.0)
- [ ] Unprotected selfdestruct
- [ ] Delegatecall to untrusted contracts
- [ ] Uninitialized storage pointers

### Medium Severity

- [ ] Front-running vulnerabilities
- [ ] Timestamp dependence
- [ ] Weak randomness
- [ ] DOS with block gas limit
- [ ] Unchecked return values

### Low Severity

- [ ] Floating pragma
- [ ] Outdated compiler
- [ ] Missing events
- [ ] Magic numbers
- [ ] Code style inconsistencies

## Best Practices

- [ ] CEI (Checks-Effects-Interactions) pattern
- [ ] Pull over push payments
- [ ] Circuit breakers/pause functionality
- [ ] Rate limiting
- [ ] Proper access controls
- [ ] Input validation
- [ ] Use established libraries (OpenZeppelin)

## Testing Requirements

- [ ] Unit tests for all functions
- [ ] Integration tests
- [ ] Fuzzing campaigns
- [ ] Mainnet fork testing
- [ ] Gas optimization tests
- [ ] Stress testing

## Audit Preparation

- [ ] Clean code comments
- [ ] NatSpec documentation
- [ ] Architectural diagrams
- [ ] Threat model document
- [ ] Previous audit responses (if any)
