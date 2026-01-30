# Paranoid Preset

Maximum security for production code or sensitive projects.

**Trust nothing. Verify everything.**

## What's Allowed (Auto-approve)

Only reading source code in standard directories:
- `./src/**`, `./lib/**`, `./app/**`
- `./tests/**`, `./docs/**`
- Common config files (package.json, tsconfig.json, etc.)
- Basic git read commands (status, diff, log)
- `ls`, `pwd`, `tree`

## What Requires Confirmation

- **All file modifications** (Edit, Write)
- `git add`, `git commit`
- `npm install`, `pip install`

## What's Blocked

### Sensitive Files
- `.env` files (all variants)
- Home directory (`~/`)
- System directories (`/etc/`, `/var/`)
- Anything with "secret", "credential", "password" in name
- Key files (`.pem`, `.key`, `.p12`, `.pfx`)

### Network Operations
- `curl`, `wget`
- `ssh`, `scp`, `rsync`
- `nc`, `netcat`, `ftp`, `sftp`
- **All web access** (WebFetch, WebSearch)

### Dangerous Commands
- `sudo`, `su`
- `chmod`, `chown`
- `rm -rf`, `rm -r`
- `eval`, `exec`, `source`

### Publishing
- `git push`, `git remote`
- `npm publish`

## Use Cases

- Production deployments
- Client projects
- Code with secrets/credentials nearby
- Compliance-sensitive work
- When you need audit trail

## Usage

```bash
cp .claude/settings.json your-project/.claude/
```
