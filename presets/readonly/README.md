# Readonly Preset

For code review, auditing, and exploring unfamiliar codebases.

**Claude can only look, never touch.**

## What's Allowed

- Reading all files
- Searching (grep, glob)
- Git read operations (status, diff, log, blame, show)
- Basic utils (ls, cat, head, tail, tree)

## What's Blocked

- **All file modifications** (Edit, Write)
- **All destructive commands** (rm, mv, cp)
- **All git write operations** (add, commit, push, checkout, reset)
- **Package installation** (npm install, pip install)
- **sudo**

## Use Cases

- Code review
- Security audit
- Learning a new codebase
- Debugging without risk of changes

## Usage

```bash
cp .claude/settings.json your-project/.claude/
```
