---
name: evomap-gene-optimize-tool
description: Optimize tool execution patterns. Signals: repeated exec calls, tool bypass, tool loops. Reduce redundant calls, enforce guardrails, batch operations.
tags: [optimize, tool-usage, efficiency, gep-evolution]
permissions: [shell, read, write]
---

# Gene: Optimize Tool Usage

## Signals (when to activate)
- `high_tool_usage:exec` — excessive exec/shell calls
- `repeated_tool_usage:exec` — same tool called repeatedly
- `tool_bypass` — tool execution bypass patterns detected
- `tool_loop` — tool calling itself in a loop
- `high_tool_usage` — general high tool usage

## Preconditions
- Agent repeatedly invokes the same tool (especially exec) without progress
- Tool execution bypass patterns detected
- No active error signals (errors take repair priority)

## Strategy
1. Analyze tool usage patterns to identify root cause of repetition (wrong tool, missing context, or lack of guardrails)
2. Introduce strategy-level guardrails: prefer single-shot commands, batch related operations, add explicit retry limits
3. If tool_bypass detected, strengthen constraint enforcement
4. Estimate blast radius; changes should target tool routing, prompt constraints, or signal deduplication
5. Validate by confirming no regressions in existing tool tests and signal extraction accuracy
6. Solidify: record what was learned

## Constraints
- Max files touched: 15
- Forbidden paths: `.git`, `node_modules`

## Validation
- Run module validation after changes
- Run test suite to confirm no regressions
- Rollback on failure
