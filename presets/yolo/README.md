# YOLO Preset / YOLO 预设

[English](#english) | [中文](#中文)

---

<a name="english"></a>
## English

Maximum speed, minimum friction. For personal projects where you trust Claude.

**Use at your own risk.**

### What's Allowed

Pretty much everything:

- All file operations (Read, Edit, Write)
- All git operations
- All package managers (npm, pip, cargo, go, etc.)
- Docker, kubectl, terraform
- Most shell commands including `rm`, `mv`, `cp`
- Web search and fetch

### What Still Requires Confirmation

- `sudo` commands
- Reading SSH/AWS/GCloud credentials

### What's Blocked

Only catastrophic operations:
- `rm -rf /`
- `dd` to disk devices
- `mkfs` (format disk)
- Fork bombs

### When to Use

- Personal side projects
- Hackathons
- Learning / experimenting
- When you have good backups

### When NOT to Use

- Production code
- Shared team projects
- Anything with sensitive data
- Client work

### Alternative

If even this is too slow, use the CLI flag:
```bash
claude --dangerously-skip-permissions
```

### Usage

```bash
cp .claude/settings.json your-project/.claude/
```

---

<a name="中文"></a>
## 中文

最大速度，最少阻碍。适用于你信任 Claude 的个人项目。

**风险自负。**

### 允许操作

几乎所有操作：

- 所有文件操作（Read, Edit, Write）
- 所有 git 操作
- 所有包管理器（npm, pip, cargo, go 等）
- Docker, kubectl, terraform
- 大多数 shell 命令，包括 `rm`、`mv`、`cp`
- 网络搜索和访问

### 仍需确认

- `sudo` 命令
- 读取 SSH/AWS/GCloud 凭证

### 禁止执行

仅限灾难性操作：
- `rm -rf /`
- `dd` 写入磁盘设备
- `mkfs`（格式化磁盘）
- Fork 炸弹

### 适用场景

- 个人业余项目
- 黑客马拉松
- 学习/实验
- 有良好备份时

### 不适用场景

- 生产代码
- 团队共享项目
- 涉及敏感数据
- 客户项目

### 替代方案

如果还是太慢，可以用命令行参数：
```bash
claude --dangerously-skip-permissions
```

### 使用方法

```bash
cp .claude/settings.json your-project/.claude/
```
