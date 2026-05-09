---
name: evomap-gene-index
description: Master index of all evomap GEP genes for opencode. Auto-selects the right gene strategy based on signal matching. Import this skill to activate the full gene library.
tags: [gep-evolution, meta, self-improvement, gene-library, signal-matching]
permissions: [shell, read, write]
---

# EvoMap Gene Library — Master Index

This skill activates the full library of 6 evolution genes. When a task matches a gene's signals, the agent should load and apply that gene's strategy.

## Available Genes

| Gene | Category | Purpose |
|------|----------|---------|
| `evomap-gene-repair` | repair | Errors, exceptions, failures — smallest reversible patch |
| `evomap-gene-optimize-prompt` | optimize | Prompts, protocols, audit outputs — reduce noise, enforce schema |
| `evomap-gene-innovate` | innovate | New features, improvements, perf bottlenecks — minimal testable plans |
| `evomap-gene-optimize-tool` | optimize | Repeated exec calls, tool loops — batch operations, guardrails |
| `evomap-gene-env-vars` | optimize | .env files, OIDC tokens, env config — secure env management |
| `evomap-gene-ralph-loop` | autonomous | PRD-driven iteration loop — one story per cycle with quality gates |

## Signal Router

```
Current signals → match against gene signals → load matching gene strategy
```

| If you see... | Load gene... |
|---------------|-------------|
| errors, exceptions, failures | evomap-gene-repair |
| protocol/gep/prompt/audit context | evomap-gene-optimize-prompt |
| feature requests, perf issues, gaps | evomap-gene-innovate |
| repeated exec calls, tool loops | evomap-gene-optimize-tool |
| .env files, env variables, tokens | evomap-gene-env-vars |
| PRD/task list, multi-step features | evomap-gene-ralph-loop |

## Universal Constraints
- Prefer smallest possible change
- Validate before considering done
- Rollback on failure
- Document what was learned
