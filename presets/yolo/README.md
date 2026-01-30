# YOLO Preset

Maximum speed, minimum friction. For personal projects where you trust Claude.

**Use at your own risk.**

## What's Allowed

Pretty much everything:

- All file operations (Read, Edit, Write)
- All git operations
- All package managers (npm, pip, cargo, go, etc.)
- Docker, kubectl, terraform
- Most shell commands including `rm`, `mv`, `cp`
- Web search and fetch

## What Still Requires Confirmation

- `sudo` commands
- Reading SSH/AWS/GCloud credentials

## What's Blocked

Only catastrophic operations:
- `rm -rf /`
- `dd` to disk devices
- `mkfs` (format disk)
- Fork bombs

## When to Use

- Personal side projects
- Hackathons
- Learning / experimenting
- When you have good backups

## When NOT to Use

- Production code
- Shared team projects
- Anything with sensitive data
- Client work

## Alternative

If even this is too slow, use the CLI flag:
```bash
claude --dangerously-skip-permissions
```

## Usage

```bash
cp .claude/settings.json your-project/.claude/
```
