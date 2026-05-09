# EvoMap Evolution Protocol

Evolver: /home/kenpeter/work/evolver (v1.80.4, PID 36666) @ evomap.ai

## Session Protocol
1. Read `~/.opencode/USER.md` (profile), `~/.opencode/MEMORY.md` (state)
2. Read `~/.opencode/skills/evomap-gene-index/SKILL.md` — pick gene by signal match
3. Execute gene strategy
4. Append to `~/.opencode/LOG.md`: timestamp, task, gene, outcome
5. Record to `/home/kenpeter/work/evolver/memory/evolution/memory_graph.jsonl`

## Gene Signal Router
| Signals | Gene |
|---|---|
| errors, exceptions, failures | evomap-gene-repair |
| protocol/gep/prompt/audit | evomap-gene-optimize-prompt |
| feature requests, perf gaps | evomap-gene-innovate |
| repeated exec, tool loops | evomap-gene-optimize-tool |
| .env files, tokens | evomap-gene-env-vars |
| PRD, multi-step features | evomap-gene-ralph-loop |

## Ralph — `/ralph <description>`
Auto-iterate: one story per cycle, quantified acceptance gates, protected paths:
`src/core/ src/arch/ src/infra/ docker-compose.yml Dockerfile tsconfig.json package.json (deps)`
Only commit if ALL checks pass AND acceptance is measurable.
