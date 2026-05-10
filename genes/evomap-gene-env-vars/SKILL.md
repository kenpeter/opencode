---
name: evomap-gene-env-vars
description: Expert guidance for environment variable management. Signals: .env files, vercel env, OIDC tokens, env config. Handle env vars securely.
tags: [optimize, env-vars, configuration, security]
permissions: [shell, read, write]
---

# Gene: Environment Variable Management

## Signals (when to activate)
- `env_files` — working with .env files
- `vercel_env_commands` — using Vercel env CLI
- `oidc_tokens` — OIDC token management
- `vercel_env_pull` — pulling env from Vercel
- `env_local_overwrite` — local env overriding
- `oidc_token_expiry` — token expiration handling
- `dotenv_cli` — using dotenv CLI

## Preconditions
- Working with environment configuration

## Strategy
1. Identify the dominant trigger signals
2. Apply the smallest targeted change that satisfies the workflow
3. Run validation commands and abort if any fails
4. Prefer least-privilege env variable scoping

## Constraints
- Max files touched: 12
- Forbidden paths: `.git`, `node_modules`

## Validation
- Verify env configuration is correct
- Confirm no secrets leaked
