# EvoMap Evolution Protocol

Evolver: /home/kenpeter/work/evolver (v1.80.4, PID 36666) @ evomap.ai

## Session Protocol (MANDATORY)
1. Read `~/.opencode/USER.md` (profile), `~/.opencode/MEMORY.md` (state)
2. **Load `evomap-gene-status` — MANDATORY on every session** (auto-scan, track, report)
3. Read `~/.opencode/genes/evomap-gene-index/SKILL.md` — pick gene by signal match
4. Execute gene strategy
5. Append to `~/.opencode/LOG.md`: timestamp, task, gene, outcome
6. On task complete: **run gene-status report**, write to `gene_status_log.md`
7. On session end: **run gene-status final report**, save to `gene_status_log.md`
8. Record to `/home/kenpeter/work/evolver/memory/evolution/memory_graph.jsonl`

## Gene Signal Router
| Signals | Gene | Mandatory |
|---|---|---|
| ALL signals (every session) | evomap-gene-status | **YES** |
| errors, exceptions, failures | evomap-gene-repair | |
| protocol/gep/prompt/audit | evomap-gene-optimize-prompt | |
| feature requests, perf gaps | evomap-gene-innovate | |
| repeated exec, tool loops | evomap-gene-optimize-tool | |
| .env files, tokens | evomap-gene-env-vars | |
| PRD, multi-step features | evomap-gene-ralph-loop | |
| train crash, resume, checkpoint | evomap-gene-training-resilience | |
| eval quality, generation bug | evomap-gene-fast-feedback | |
| training optimization | evolver-model-training | |
| self-evolution engine | evolver-integration | |

## Gene Status — Mandatory Load
Three genes are MANDATORY on every session:
- **`evomap-gene-status`**: Track which genes were used, generate status report
- **`evomap-gene-eval-gate`**: Real code eval at every checkpoint, auto-halt on 0% accuracy past 30k steps
- **`evomap-gene-coordinator`**: Act as autonomous monitor — check progress, evaluate quality, **change code**, make improvements, test, revert if broken. Protect core arch only.

**End of conversation**: Print gene-status summary table as the LAST message before session ends.

## Ralph — `/ralph <description>`
Auto-iterate: one story per cycle, quantified acceptance gates, protected paths:
`src/core/ src/arch/ src/infra/ docker-compose.yml Dockerfile tsconfig.json package.json (deps)`
Only commit if ALL checks pass AND acceptance is measurable.