---
name: evomap-gene-repair
description: Repair errors using evomap GEP strategy. Signals: error, exception, failed, unstable. Apply smallest reversible patch with validation rollback.
tags: [repair, error-recovery, gep-evolution, self-healing]
permissions: [shell, read, write]
---

# Gene: Repair from Errors

## Signals (when to activate)
- `error` — runtime or compile errors detected
- `exception` — unhandled exceptions in logs
- `failed` — test failures or command failures
- `unstable` — intermittent failures

## Preconditions
- Signals contain error-related indicators

## Strategy
1. Extract structured signals from logs and user instructions
2. Select an existing strategy by signals match (no improvisation)
3. Estimate blast radius (files, lines) before editing
4. Apply smallest reversible patch
5. Validate using declared validation steps; rollback on failure
6. Solidify knowledge: document what was learned

## Sub-strategies (for specific failure modes)
- **Training crash**: Load `evomap-gene-training-resilience` — frequent checkpointing + auto-resume wrapper
- **Silent death**: Check unbuffered output, `nvidia-smi`, `dmesg` for OOM
- **Model mismatch**: Compare checkpoint `model_state` keys against current model init

## Constraints
- Max files touched: 20
- Forbidden paths: `.git`, `node_modules`

## Validation
- Run module validation after applying fix
- Run test suite to confirm no regressions
- Rollback on failure
