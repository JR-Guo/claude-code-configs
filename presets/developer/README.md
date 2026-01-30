# Developer Preset / 开发者预设

[English](#english) | [中文](#中文)

---

<a name="english"></a>
## English

Balanced configuration for daily development work.

### What's Allowed (Auto-approve)

- **Reading**: All files
- **Git**: status, diff, log, branch, checkout, add, commit, stash, fetch, pull
- **Node.js**: npm run/test/install, npx, yarn, pnpm
- **Python**: python, pip, pytest, uv
- **Go/Rust**: go run/test/build, cargo
- **Docker**: docker, docker-compose
- **Utils**: ls, pwd, cat, head, tail, tree

### What Requires Confirmation

- `sudo` commands
- `git push` (all variants)
- `git reset --hard`, `git rebase`
- `rm -rf`, `rm -r`
- `npm publish`
- Reading `.env`, credentials, SSH keys, etc.

### What's Blocked

- Fork bombs
- Dangerous disk operations (`dd`, `mkfs`)
- `rm -rf /`

### Usage

```bash
cp .claude/settings.json your-project/.claude/
```

---

<a name="中文"></a>
## 中文

日常开发的平衡配置，兼顾安全与效率。

### 自动通过

- **读取**：所有文件
- **Git**：status, diff, log, branch, checkout, add, commit, stash, fetch, pull
- **Node.js**：npm run/test/install, npx, yarn, pnpm
- **Python**：python, pip, pytest, uv
- **Go/Rust**：go run/test/build, cargo
- **Docker**：docker, docker-compose
- **工具**：ls, pwd, cat, head, tail, tree

### 需要确认

- `sudo` 命令
- `git push`（所有变体）
- `git reset --hard`、`git rebase`
- `rm -rf`、`rm -r`
- `npm publish`
- 读取 `.env`、凭证、SSH 密钥等

### 禁止执行

- Fork 炸弹
- 危险磁盘操作（`dd`、`mkfs`）
- `rm -rf /`

### 使用方法

```bash
cp .claude/settings.json your-project/.claude/
```
