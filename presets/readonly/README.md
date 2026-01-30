# Readonly Preset / 只读预设

[English](#english) | [中文](#中文)

---

<a name="english"></a>
## English

For code review, auditing, and exploring unfamiliar codebases.

**Claude can only look, never touch.**

### What's Allowed

- Reading all files
- Searching (grep, glob)
- Git read operations (status, diff, log, blame, show)
- Basic utils (ls, cat, head, tail, tree)

### What's Blocked

- **All file modifications** (Edit, Write)
- **All destructive commands** (rm, mv, cp)
- **All git write operations** (add, commit, push, checkout, reset)
- **Package installation** (npm install, pip install)
- **sudo**

### Use Cases

- Code review
- Security audit
- Learning a new codebase
- Debugging without risk of changes

### Usage

```bash
cp .claude/settings.json your-project/.claude/
```

---

<a name="中文"></a>
## 中文

用于代码审查、安全审计、探索陌生代码库。

**Claude 只能看，不能改。**

### 允许操作

- 读取所有文件
- 搜索（grep, glob）
- Git 只读操作（status, diff, log, blame, show）
- 基础工具（ls, cat, head, tail, tree）

### 禁止操作

- **所有文件修改**（Edit, Write）
- **所有破坏性命令**（rm, mv, cp）
- **所有 git 写操作**（add, commit, push, checkout, reset）
- **包安装**（npm install, pip install）
- **sudo**

### 使用场景

- 代码审查
- 安全审计
- 学习新代码库
- 无风险调试

### 使用方法

```bash
cp .claude/settings.json your-project/.claude/
```
