# Claude Code Skills

Curated collection of Claude Code skills, synced automatically from the community.

## Sources

| Repository | Category | Skills |
|---|---|---|
| [wshobson/commands](https://github.com/wshobson/commands) | `tools/`, `workflows/` | 57 |
| [qdhenry/Claude-Command-Suite](https://github.com/qdhenry/Claude-Command-Suite) | `agents/` | 90+ |

## Structure

```
skills/
  tools/       → 42 production-ready tools (debug, deploy, review, etc.)
  workflows/   → 15 multi-step workflows (TDD, CI/CD, onboarding, etc.)
  agents/      → 90 specialized sub-agents
```

## Auto-sync on Claude Code startup

The `sync.sh` script keeps your local `~/.claude/commands/` up to date.

### Setup (one-time)

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/jotavede/claude-code-skills/main/sync.sh)
```

This is configured as a Claude Code hook, so it runs automatically every time you open Claude.
