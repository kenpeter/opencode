---
name: evomap-gene-innovate
description: Innovate from opportunities using evomap GEP. Signals: feature request, improvement suggestion, perf bottleneck, capability gap. Design minimal testable plans.
tags: [innovate, feature-development, gep-evolution, capability]
permissions: [shell, read, write]
---

# Gene: Innovate from Opportunity

## Signals (when to activate)
- `user_feature_request` — user asks for new capability
- `user_improvement_suggestion` — user suggests enhancement
- `perf_bottleneck` — performance issues detected
- `capability_gap` — missing functionality
- `stable_success_plateau` — system is stable, ready for new features
- `external_opportunity` — new technology or approach available
- `bounty_task` — specific task requested

## Preconditions
- At least one opportunity signal is present
- No active error signals (errors take priority)

## Strategy
1. Extract opportunity signals and identify the specific user need or system gap
2. Search existing strategies for partial matches (avoid reinventing)
3. Design a minimal, testable implementation plan (prefer small increments)
4. Estimate blast radius; innovations may touch more files but stay within constraints
5. Implement the change with clear validation criteria
6. Validate using declared validation steps; rollback on failure
7. Solidify: record what was learned, create new strategy if pattern is novel

## Constraints
- Max files touched: 25
- Forbidden paths: `.git`, `node_modules`

## Validation
- Run module validation after changes
- Run test suite to confirm no regressions
- Rollback on failure
