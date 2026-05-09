#!/usr/bin/env bash
set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m'
PASS=0
FAIL=0

check() {
  local label="$1"
  shift
  if "$@" >/dev/null 2>&1; then
    echo -e "  ${GREEN}✓${NC} $label"
    PASS=$((PASS+1))
  else
    echo -e "  ${RED}✗${NC} $label"
    FAIL=$((FAIL+1))
  fi
}

echo "=== EvoMap Integration Healthcheck ==="
echo ""

echo " [evolver]"
check "binary exists" test -x /home/kenpeter/.nvm/versions/node/v22.22.0/bin/evolver
check "package is @evomap/evolver" grep -q '@evomap/evolver' /home/kenpeter/work/evolver/package.json
check "process running" ps aux | grep -v grep | grep -q 'evolver.*--loop'

echo " [gene skills]"
for gene in evomap-gene-repair evomap-gene-optimize-prompt evomap-gene-innovate evomap-gene-optimize-tool evomap-gene-env-vars evomap-gene-index; do
  check "$gene/SKILL.md exists" test -f "/home/kenpeter/.opencode/skills/$gene/SKILL.md"
done

echo " [config]"
check "AGENTS.md exists" test -f /home/kenpeter/AGENTS.md
check ".env has A2A_NODE_ID" grep -q 'A2A_NODE_ID' /home/kenpeter/.opencode/.env
check ".env has AUTO_DISCOVERY=1" grep -q 'AUTO_DISCOVERY=1' /home/kenpeter/.opencode/.env
check ".env has AUTO_APPLY=1" grep -q 'AUTO_APPLY=1' /home/kenpeter/.opencode/.env
check ".env has CONTINUOUS_EVOLUTION=1" grep -q 'CONTINUOUS_EVOLUTION=1' /home/kenpeter/.opencode/.env

echo " [memory]"
check "memory graph exists" test -f /home/kenpeter/work/evolver/memory/evolution/memory_graph.jsonl
check "memory graph is writable" touch /home/kenpeter/work/evolver/memory/evolution/memory_graph.jsonl

echo " [gitignore]"
check "node_modules ignored" grep -q 'node_modules' /home/kenpeter/.opencode/.gitignore
check ".env ignored" grep -q '\.env' /home/kenpeter/.opencode/.gitignore
check "bin/ ignored" grep -q 'bin/' /home/kenpeter/.opencode/.gitignore
check "memory/ ignored" grep -q 'memory/' /home/kenpeter/.opencode/.gitignore

echo ""
echo " Results: ${GREEN}$PASS passed${NC}, ${RED}$FAIL failed${NC}"
[ "$FAIL" -eq 0 ] || exit 1
