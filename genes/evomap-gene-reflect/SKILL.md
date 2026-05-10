---
name: evomap-gene-reflect
description: MANDATORY — After-action review gene. Every difficult problem solved or improvement made must trigger a reflection: what was the problem, root cause, fix, what worked, what didn't, patterns learned. Builds a knowledge base over time. Signals: reflect, review, learn, difficult, problem, improvement, fix, done.
tags: [reflect, review, learning, knowledge, mandatory, gep-evolution]
permissions: [shell, read, write]
mandatory: true
load_on: [after-fix, after-improvement, task-complete, session-end, difficult-problem]
---

# Gene: Reflect — After-Action Review

## Signals (when to activate)
- `difficult` — a hard problem was encountered
- `problem` — something went wrong
- `improvement` — something was made better
- `fix` — a bug was patched
- `done` — a task completed
- `reflect` — explicit request to reflect
- ANY time code was changed to fix something non-trivial

## MANDATORY: Reflect After Every Non-Trivial Change

Every time you solve a problem or make an improvement, you MUST write a reflection entry to `reflect_log.md` in the project root.

## Reflection Template

```markdown
## [YYYY-MM-DD HH:MM] — [Short Title]

### What Happened
[Describe the problem or situation in 1-2 sentences]

### Root Cause
[What was the actual underlying reason? Why did it happen?]

### Fix Applied
[What change was made? File:line — what changed]

### Before vs After
| Metric | Before | After |
|--------|--------|-------|
| [metric1] | X | Y |
| [metric2] | X | Y |

### What Worked
- [thing that worked well]
- [another good approach]

### What Didn't Work / Gotchas
- [thing that failed or was misleading]
- [dead end you explored]

### Pattern Learned
**Pattern name**: [ONE sentence pattern title]
**When to apply**: [signal to trigger this pattern]
**How to apply**: [1-2 sentence instruction]

### Core Safe?
- [ ] Core architecture unchanged (dim, heads, layers, etc.)
- [ ] Verified with test

### Related Genes
- [which genes were used to solve this]

---
```

## Example Reflection (Real)

```markdown
## 2026-05-10 10:00 — Model generated spaces forever

### What Happened
Model trained for 45k steps with 0% code accuracy. Generated output was just repeating spaces.

### Root Cause
The `generate()` method fed only the last token (T=1) to the model on steps 2+, so attention had zero context from previous tokens. No KV-cache existed.

### Fix Applied
Removed the `start_pos` optimization in generate(). Now reprocesses the full sequence each step.

### Before vs After
| Metric | Before | After |
|--------|--------|-------|
| code_acc | 0.00 | 0.00 (but generates def signatures) |
| output | "     " (spaces) | "def fibonacci(n):\n    \"\"\"Return..." |
| compile_acc | 0% | 100% at S75k |

### What Worked
- Manual greedy token-by-token generation revealed the issue
- Removing start_pos optimization was the simplest fix

### What Didn't Work / Gotchas
- KV-cache would be faster but requires architectural changes (core)
- Temperature 0.3 gives better structure than 0.7

### Pattern Learned
**Pattern name**: Generate() must process full sequence when no KV-cache exists
**When to apply**: When model outputs degenerate tokens after first 2-3
**How to apply**: Remove start_pos optimization in generate(), feed full input_ids each step

### Core Safe?
- [x] Core architecture unchanged (dim, heads, layers unchanged)
- [x] Verified with test

### Related Genes
- gene-repair: patched the bug
- gene-innovate: diagnosed root cause
- gene-fast-feedback: smoke test would have caught this earlier
- gene-eval-gate: compile_acc=100% proves fix worked

---
```

## Where Reflections Go
Save to `reflect_log.md` in the project root. Append new entries at the top.

## Reflection Types

| Type | Trigger | Minimum Content |
|------|---------|-----------------|
| Bug fix | Any bug patched | Root cause + before/after |
| Improvement | Any enhancement | What improved + by how much |
| Dead end | Something you tried that failed | What you tried + why it failed |
| Discovery | Learned something new | Pattern + when to apply |
| Decision | Chose A over B | Both options + reasoning |

## Constraints
- ONE reflection per problem/improvement
- Must include root cause (not just symptoms)
- Must include at least one pattern learned
- Must verify core safe if relevant
- Must list related genes used
- Max 10 minutes to write a reflection

## Knowledge Compounding
Over time, `reflect_log.md` becomes your personal knowledge base:
- Search for similar problems: `grep "Root Cause" reflect_log.md`
- Find patterns: `grep "Pattern name" reflect_log.md`
- Review decisions: `grep "Decision" reflect_log.md`