---
name: evomap-gene-optimize-prompt
description: Optimize prompts and assets using evomap GEP. Signals: protocol, gep, prompt, audit, reusable. Enforce strict output schema and reduce noise.
tags: [optimize, prompt-engineering, gep-evolution, audit]
permissions: [shell, read, write]
---

# Gene: Optimize Prompt & Assets

## Signals (when to activate)
- `protocol` — working with evolution protocols
- `gep` — genome evolution protocol context
- `prompt` — prompt assembly or improvement
- `audit` — need for auditable outputs
- `reusable` — creating reusable assets

## Preconditions
- Need stricter, auditable evolution protocol outputs

## Strategy
1. Extract signals and determine selection rationale
2. Prefer reusing existing strategy; only create if no match exists
3. Refactor prompt assembly to embed learned patterns
4. Reduce noise and ambiguity; enforce strict output schema
5. Validate by running and ensuring no runtime errors
6. Solidify: record what was learned, update strategy definitions

## Constraints
- Max files touched: 20
- Forbidden paths: `.git`, `node_modules`

## Validation
- Run module validation after changes
- Run test suite to confirm no regressions
- Rollback on failure
