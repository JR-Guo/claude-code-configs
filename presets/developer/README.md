# Developer Preset

Balanced configuration for daily development work.

## What's Allowed (Auto-approve)

- **Reading**: All files
- **Git**: status, diff, log, branch, checkout, add, commit, stash, fetch, pull
- **Node.js**: npm run/test/install, npx, yarn, pnpm
- **Python**: python, pip, pytest, uv
- **Go/Rust**: go run/test/build, cargo
- **Docker**: docker, docker-compose
- **Utils**: ls, pwd, cat, head, tail, tree

## What Requires Confirmation

- `sudo` commands
- `git push` (all variants)
- `git reset --hard`, `git rebase`
- `rm -rf`, `rm -r`
- `npm publish`
- Reading `.env`, credentials, SSH keys, etc.

## What's Blocked

- Fork bombs
- Dangerous disk operations (`dd`, `mkfs`)
- `rm -rf /`

## Usage

```bash
cp .claude/settings.json your-project/.claude/
```
