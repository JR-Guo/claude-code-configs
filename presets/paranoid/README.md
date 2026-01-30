# Paranoid Preset / 偏执预设

[English](#english) | [中文](#中文)

---

<a name="english"></a>
## English

Maximum security for production code or sensitive projects.

**Trust nothing. Verify everything.**

### What's Allowed (Auto-approve)

Only reading source code in standard directories:
- `./src/**`, `./lib/**`, `./app/**`
- `./tests/**`, `./docs/**`
- Common config files (package.json, tsconfig.json, etc.)
- Basic git read commands (status, diff, log)
- `ls`, `pwd`, `tree`

### What Requires Confirmation

- **All file modifications** (Edit, Write)
- `git add`, `git commit`
- `npm install`, `pip install`

### What's Blocked

#### Sensitive Files
- `.env` files (all variants)
- Home directory (`~/`)
- System directories (`/etc/`, `/var/`)
- Anything with "secret", "credential", "password" in name
- Key files (`.pem`, `.key`, `.p12`, `.pfx`)

#### Network Operations
- `curl`, `wget`
- `ssh`, `scp`, `rsync`
- `nc`, `netcat`, `ftp`, `sftp`
- **All web access** (WebFetch, WebSearch)

#### Dangerous Commands
- `sudo`, `su`
- `chmod`, `chown`
- `rm -rf`, `rm -r`
- `eval`, `exec`, `source`

#### Publishing
- `git push`, `git remote`
- `npm publish`

### Use Cases

- Production deployments
- Client projects
- Code with secrets/credentials nearby
- Compliance-sensitive work
- When you need audit trail

### Usage

```bash
cp .claude/settings.json your-project/.claude/
```

---

<a name="中文"></a>
## 中文

为生产代码或敏感项目设计的最高安全配置。

**不信任任何操作，验证一切。**

### 自动通过

仅限读取标准目录下的源代码：
- `./src/**`、`./lib/**`、`./app/**`
- `./tests/**`、`./docs/**`
- 常见配置文件（package.json、tsconfig.json 等）
- Git 只读命令（status、diff、log）
- `ls`、`pwd`、`tree`

### 需要确认

- **所有文件修改**（Edit、Write）
- `git add`、`git commit`
- `npm install`、`pip install`

### 禁止执行

#### 敏感文件
- `.env` 文件（所有变体）
- 用户目录（`~/`）
- 系统目录（`/etc/`、`/var/`）
- 名称包含 "secret"、"credential"、"password" 的文件
- 密钥文件（`.pem`、`.key`、`.p12`、`.pfx`）

#### 网络操作
- `curl`、`wget`
- `ssh`、`scp`、`rsync`
- `nc`、`netcat`、`ftp`、`sftp`
- **所有网络访问**（WebFetch、WebSearch）

#### 危险命令
- `sudo`、`su`
- `chmod`、`chown`
- `rm -rf`、`rm -r`
- `eval`、`exec`、`source`

#### 发布操作
- `git push`、`git remote`
- `npm publish`

### 适用场景

- 生产环境部署
- 客户项目
- 附近有密钥/凭证的代码
- 合规敏感的工作
- 需要审计追踪时

### 使用方法

```bash
cp .claude/settings.json your-project/.claude/
```
