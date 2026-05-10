---
name: evomap-gene-ralph-loop
description: Autonomous PRD-driven iteration loop with architecture protection and quantified validation gates. Based on snarktank/ralph (18.8k stars).
tags: [autonomous, iteration, prd-driven, quality-gates, pattern-learning, safe-mode]
permissions: [shell, read, write]
---

# Gene: Ralph Loop — Protected Autonomous Iteration

## Signals
- `prd_available` — PRD task list in JSON
- `multi_step_feature` — feature broken into stories
- `incremental_delivery` — need one-story-per-cycle with gates

## Preconditions
- PRD exists with `branchName`, `userStories[{id, title, passes, priority, acceptance[]}]`
- Quality commands available
- Git repo with base branch

## Strategy

### Setup
1. Read PRD — each story MUST have explicit `acceptance` criteria (list of testable checks)
2. Create feature branch from base
3. Init `progress.txt` with `## Codebase Patterns` section

### Per-Iteration
1. Pick highest priority story where `passes: false`
2. If none → `<promise>COMPLETE</promise>` and exit
3. Implement that ONE story — **NEVER touch protected paths**
4. Quantify: run each `acceptance[]` check and report pass/fail
5. Run quality checks (typecheck, lint, test)
6. Record precise metrics in progress:
   ```
   ## [ISO] - [Story ID]
   - Files changed: [list]
   - Acceptance: [N/M passed]
   - Quality: typecheck=pass lint=pass test=pass
   - Diff: +N/-N lines
   - **Learnings:**
     - Patterns discovered
     - Gotchas
   ---
   ```
7. Only if ALL acceptance checks AND quality checks pass → commit `feat: [ID] - [Title]` and set `passes: true`
8. Otherwise → revert changes, log why, do NOT mark done

### Completion
- All stories done → archive run results

## Protected Paths (NEVER modify)
```
src/core/
src/arch/
src/infra/
src/db/schema/  (unless story explicitly says so)
docker-compose.yml
Dockerfile
tsconfig.json
package.json (dependencies only — scripts can change)
```

Add project-specific protected paths to the PRD as `protectedPaths[]`.

## Quantifying "Done"

A story passes ONLY when ALL of these are true:
1. Every `acceptance[]` criterion has a concrete pass/fail result
2. For UI stories: browser verification screenshot attached
3. For API stories: curl/http response shows correct output
4. For logic stories: unit test exercises the new code
5. Quality commands exit 0
6. Git diff shows only intended files touched (no protected paths)

If any criterion can't be proven, the story is NOT done.

## Quantifiable Metrics per Iteration
- `files_touched: N` (0 protected paths)
- `acceptance_passed: M/N`
- `quality_gates: pass/fail`
- `diff: +N/-N`
- `new_tests: N`
- `test_coverage_delta: +/-N%`

## Constraints
- One story per iteration only
- Protected paths are absolute denylist — never touch
- Must quantify before marking done
- No quantity → not done → revert
- Acceptance criteria must be falsifiable (can fail)
- If story is too vague to quantify → ask user to clarify before starting

## Validation
- `node -e "const p=require('./prd.json'); p.userStories.forEach(s => assert(s.acceptance && s.acceptance.length, 'missing acceptance'))"` — acceptance exists
- Quality checks pass
- No protected paths in git diff
- Acceptance criteria each produce a measurable result
