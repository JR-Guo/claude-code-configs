# Claude Code Configs

Practical, battle-tested Claude Code configurations for different workflows.

Stop clicking "approve" 1000 times a day. Configure once, code in peace.

## Quick Start

```bash
# Copy the config you need to your project
cp presets/developer/.claude/settings.json your-project/.claude/

# Or copy to global settings
cp presets/developer/.claude/settings.json ~/.claude/settings.json
```

## Presets

| Preset | Use Case | Description |
|--------|----------|-------------|
| [developer](./presets/developer/) | Daily development | Balanced safety + productivity |
| [readonly](./presets/readonly/) | Code review / audit | Read-only, no modifications |
| [researcher](./presets/researcher/) | ML/AI research | Web access + Python focus |
| [yolo](./presets/yolo/) | Personal projects | Maximum speed, minimum prompts |
| [paranoid](./presets/paranoid/) | Production / sensitive | Maximum security |

## Permission System Explained

Claude Code uses a three-tier permission system:

```
allow  → Auto-approve (no prompt)
ask    → Always prompt for confirmation
deny   → Block completely
```

### Rule Syntax

```
ToolName(pattern)

# Examples
Read(**)                     # All files
Read(./src/**)               # Only src directory
Bash(git status:*)           # git status command
Bash(npm run:*)              # Any npm run command
WebFetch(domain:github.com)  # Only github.com
```

### Available Tools

| Tool | Description |
|------|-------------|
| `Read` | Read file contents |
| `Edit` | Modify existing files |
| `Write` | Create new files |
| `Bash` | Execute shell commands |
| `Grep` | Search file contents |
| `Glob` | Find files by pattern |
| `WebFetch` | Fetch URL content |
| `WebSearch` | Web search |

## Hooks

Hooks let you run custom scripts before/after Claude actions:

- `PreToolUse` - Before a tool runs (can block)
- `PostToolUse` - After a tool runs (can give feedback)
- `UserPromptSubmit` - When user sends a message

See [hooks/](./hooks/) for examples.

## Settings File Locations

| Location | Scope | Priority |
|----------|-------|----------|
| `~/.claude/settings.json` | Global (all projects) | Lowest |
| `.claude/settings.json` | Project (shared/git) | Medium |
| `.claude/settings.local.json` | Project (personal) | Highest |

## Contributing

PRs welcome! If you have a useful config, please share.

## License

MIT
