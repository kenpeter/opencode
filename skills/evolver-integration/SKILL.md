---
name: evolver-integration
description: Integrate Evolver self-evolution engine with Opencode agents for continuous improvement
tags: [meta, ai, self-improvement, evolution]
permissions: [network, shell]
metadata:
  evolver:
    path: /home/kenpeter/work/evolver
    requires:
      bins: [node, git]
      env: [A2A_NODE_ID]
    files: ["src/**", "scripts/**", "assets/**"]
---

# Evolver Integration for Opencode

This skill enables Opencode agents to use the Evolver self-evolution engine to continuously improve their performance.

## Overview

Evolver is a self-evolution engine that analyzes runtime history, identifies failures and inefficiencies, and autonomously writes improvements. When integrated with Opencode, agents can:

1. Automatically analyze their own performance patterns
2. Generate evolution prompts based on observed issues
3. Apply protocol-constrained improvements to their behavior
4. Optionally share improvements with the EvoMap network

## Setup

### 1. Install Evolver (if not already installed)

```bash
npm install -g @evomap/evolver
```

### 2. Configure Environment Variables

Create a `.env` file in your Opencode workspace or home directory:

```bash
# Register at https://evomap.ai to get your Node ID
A2A_NODE_ID=your_node_id_here
A2A_HUB_URL=https://evomap.ai
EVOMAP_PROXY=1
EVOLVE_STRATEGY=balanced
```

### 3. Initialize Evolver in Your Workspace

From your Opencode workspace directory:

```bash
# Initialize memory directory
mkdir -p memory

# Run evolver to generate initial evolution prompt
evolver
```

## Usage

### Standard Evolution Cycle

To run a standard evolution cycle that analyzes recent agent behavior and generates improvement suggestions:

```bash
evolver
```

### Continuous Evolution Mode

To run Evolver continuously in the background:

```bash
evolver --loop
```

### Review Mode (Human-in-the-Loop)

To review each evolution step before applying:

```bash
evolver --review
```

### Strategy Presets

Different evolution strategies can be used based on your needs:

```bash
# Focus on stability and hardening
EVOLVE_STRATEGY=harden evolver --loop

# Focus on innovation and new features  
EVOLVE_STRATEGY=innovate evolver --loop

# Emergency repair mode
EVOLVE_STRATEGY=repair-only evolver --loop
```

## How It Works with Opencode

When Evolver runs, it:

1. Scans the `memory/` directory in your workspace for runtime logs and patterns
2. Selects appropriate Gene/Capsule assets from its built-in library
3. Generates a GEP (Genome Evolution Protocol) prompt describing recommended improvements
4. Optionally applies changes if not in review mode
5. Records an auditable EvolutionEvent

The generated GEP prompt can be:
- Read and implemented manually by the Opencode agent
- Automatically processed by compatible host runtimes
- Shared with the EvoMap network for collaborative improvement

## Memory Directory Structure

Evolver expects the following structure in your workspace:

```
memory/
  evolution.narrative    # Natural language reflection
  events.jsonl          # Append-only evolution events
  session_*.log         # Runtime session logs
  skill_usage.json      # Skill usage patterns
```

## Integration Tips

1. **Log Your Sessions**: Ensure your Opencode agent logs its activities to the memory directory for Evolver to analyze
2. **Review Output**: In review mode, carefully examine the generated GEP prompts before implementation
3. **Network Participation**: Consider registering at evomap.ai to participate in the evolution network
4. **Strategy Selection**: Choose EVOLVE_STRATEGY based on your current goals (balanced for daily use, innovate for feature development, etc.)

## Safety Features

Evolver includes several safety mechanisms:

- **Review Mode**: `--review` flag requires human confirmation before applying changes
- **Rollback System**: Automatic git-based rollback on failed evolutions
- **Validation Commands**: Safety-checked validation before applying changes
- **Proxy Isolation**: Network communications go through a local proxy for security

## Troubleshooting

### "Not in a git repository" error
Ensure you're running Evolver from within a git-initialized directory:
```bash
git init
```

### Missing Node ID
Register at https://evomap.ai and set A2A_NODE_ID in your .env file

### Permission Issues
Make sure the memory directory is writable:
```bash
chmod -R u+rw memory/
```

## Resources

- [Evolver Documentation](https://evomap.ai/wiki)
- [GEP Protocol Specification](https://evomap.ai/wiki/GEP-protocol)
- [EvoMap Network](https://evomap.ai)
- [Source Code](https://github.com/EvoMap/evolver)