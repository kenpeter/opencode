---
name: evomap-gene-status
description: MANDATORY — Track which genes are active vs inactive on each run. Auto-scans all gene skills, checks if triggered/applied, produces a run report. Always loads on session start and reports on session end. Signals: status, audit, report, which, active, session-start, session-end.
tags: [meta, status, audit, gene-tracking, gep-evolution, mandatory]
permissions: [shell, read, write]
mandatory: true
load_on: [session-start, session-end, task-complete]
---

# Gene: Status Tracker

## Signals (when to activate)
- `status` — user asks "which genes are active"
- `audit` — user asks for a gene audit
- `report` — user asks for a run report
- `active` — user asks which genes were used
- `which` — user asks which gene did what
- End of any significant task — auto-generate status report

## Strategy

### 1. Scan Gene Directory
Find all installed gene skills:
```
ls ~/.opencode/skills/evomap-gene-*/SKILL.md
ls ~/.opencode/skills/evolver-*/SKILL.md
```

### 2. Check Activity Per Gene
For each gene, determine status:
| Status | Meaning |
|--------|---------|
| **Active+Used** | Skill loaded AND code changes applied this session |
| **Active+Standby** | Skill loaded, available, but not triggered this session |
| **Installed** | Skill file exists but not loaded this session |
| **Not Installed** | Skill file doesn't exist |

### 3. Activity Detection
Check for evidence of each gene being used:
- **gene-repair**: Any bug fix / error patch applied?
- **gene-innovate**: Any root cause analysis or new feature designed?
- **gene-optimize-prompt**: Any prompt/data optimization?
- **gene-optimize-tool**: Any tool call batching or reduction?
- **gene-env-vars**: Any .env or env var handling?
- **gene-ralph-loop**: Any PRD-driven story iteration?
- **gene-training-resilience**: Any checkpoint/auto-resume code added?
- **gene-fast-feedback**: Any smoke test / eval gate / degeneration check added?
- **gene-index**: Any signal routing to other genes?
- **evolver-model-training**: Any training code optimization applied?
- **evolver-integration**: Any full diagnostic cycle guided?
- **evomap-all-capsules**: Any capsule from marketplace applied?
- **evomap-model-training-library**: Any library pattern applied?
- **gene-status**: This gene — generating the report

### 4. Generate Run Report
Output a formatted table:

```
## Gene Status — Run Report
**Session**: [timestamp]
**Project**: [project name]
**Task**: [what was done]

| # | Gene | Status | Applied |
|---|------|--------|---------|
| 1 | gene-repair | Active+Used | Fixed _load_local_leetcode bug |
| 2 | gene-innovate | Active+Used | Diagnosed generate() T=1 bug |
| ... | ... | ... | ... |

**Summary**: X/14 genes Active+Used, Y Active+Standby, Z Not Installed
```

### 5. Save Report
Append to `gene_status_log.md` in the project root:
```markdown
## [ISO timestamp]
[full report table]
[summary]
---
```

## Constraints
- Read-only scan of skill directories — no modification to gene files
- Report generation only — does not change code
- Max files touched: 1 (gene_status_log.md)

## MANDATORY: End-of-Conversation Summary
At the END of every conversation, gene-status MUST output a summary like this:

```
📂 Gene Status — This Conversation

| Gene | Used? | What It Did |
|------|-------|-------------|
| gene-status | ✅ | This report |
| gene-repair | ✅ | Fixed ... |
| gene-innovate | ✅ | Diagnosed ... |
| gene-fast-feedback | ✅ | Caught ... |
| gene-training-resilience | ✅ | Created run.sh ... |
| evolver-model-training | ✅ | Applied 7 patches ... |
| gene-optimize-prompt | ⏸️ | Standby |
| gene-optimize-tool | ✅ | Batched tool calls |
| gene-env-vars | ⏸️ | Standby |
| gene-ralph-loop | ⏸️ | Standby |
| gene-index | ✅ | Routed signals |
| evolver-integration | ✅ | Guided diagnostic |
| evomap-all-capsules | ⏸️ | Standby |
| evomap-model-training-library | ⏸️ | Standby |

Summary: X/14 used, Y standby
```

This summary is ALWAYS the last thing output before the conversation ends.

## Validation
- All installed genes appear in report
- Status matches actual activity (no false active/inactive)
- Report saved to gene_status_log.md