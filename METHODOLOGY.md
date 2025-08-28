# Audit Methodology

- Threat modeling (actors, assets, trust boundaries)
- Manual review (invariants, authorization, accounting & rounding, external calls)
- Tooling: Foundry fuzz/invariants, Slither, Echidna/Mythril (as needed)
- Property definition & negative testing
- Cross-chain/oracle/MEV considerations when applicable
- Reporting: severity = Impact × Likelihood (aligned to Immunefi-style tiers)
