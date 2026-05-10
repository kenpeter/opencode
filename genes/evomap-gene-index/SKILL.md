---
name: evomap-gene-index
description: Master index of all evomap GEP genes for opencode. Auto-selects the right gene strategy based on signal matching. Import this skill to activate the full gene library.
tags: [gep-evolution, meta, self-improvement, gene-library, signal-matching]
permissions: [shell, read, write]
---

# EvoMap Gene Library — Master Index

This skill activates the full library of 9 evolution genes. When a task matches a gene's signals, the agent should load and apply that gene's strategy.

## Available Genes

| Gene | Category | Purpose |
|------|----------|---------|
| `evomap-gene-repair` | repair | Errors, exceptions, failures — smallest reversible patch |
| `evomap-gene-optimize-prompt` | optimize | Prompts, protocols, audit outputs — reduce noise, enforce schema |
| `evomap-gene-innovate` | innovate | New features, improvements, perf bottlenecks — minimal testable plans |
| `evomap-gene-optimize-tool` | optimize | Repeated exec calls, tool loops — batch operations, guardrails |
| `evomap-gene-env-vars` | optimize | .env files, env variables, env config — secure env management |
| `evomap-gene-ralph-loop` | autonomous | PRD-driven iteration loop — one story per cycle with quality gates |
| `evomap-gene-training-resilience` | resilience | Crash-proof training loops — auto-resume, frequent checkpoints |
| `evomap-gene-fast-feedback` | feedback | Rapid eval at checkpoints, quality gates, degeneration detection |
| `evomap-gene-status` | meta | **MANDATORY** — Track which genes active/used per run, generate status reports |
| `evomap-gene-eval-gate` | eval | **MANDATORY** — Real code eval at checkpoints, quality gates, auto-halt on 0% |
| `evomap-gene-coordinator` | coord | **MANDATORY** — Autonomous monitor, decides improvements, protects core arch |

## Mandatory Gene

`evomap-gene-status` is **always loaded** on every session. It runs automatically:
- **On session start**: Scans all installed genes, records available genes
- **On every task complete**: Updates which genes were triggered/applied
- **On session end**: Generates full status report to `gene_status_log.md`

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
| training crash, resume, checkpoint | evomap-gene-training-resilience |
| eval quality, generation bug, plateau | evomap-gene-fast-feedback |
| every N steps, code eval, quality gate, halt | evomap-gene-eval-gate |
| progress, improve, monitor, coordinate, any project | evomap-gene-coordinator |
| PRD/task list, multi-step features | evomap-gene-ralph-loop |

## Universal Constraints
- Prefer smallest possible change
- Validate before considering done
- Rollback on failure
- Document what was learned
