# Claude Code Configs

[English](#english) | [中文](#中文)

---

<a name="english"></a>
## English

Practical, battle-tested Claude Code configurations for different workflows.

Stop clicking "approve" 1000 times a day. Configure once, code in peace.

### Interactive Setup (Recommended)

Build your own config by approving rules one-by-one:

```bash
git clone https://github.com/JR-Guo/claude-code-configs.git
cd claude-code-configs
./setup.sh
```

The script will ask you for each rule whether to:
- **allow** - Auto-approve
- **ask** - Require confirmation
- **deny** - Block completely
- **skip** - Don't include

### Quick Start

```bash
# Copy the config you need to your project
cp presets/developer/.claude/settings.json your-project/.claude/

# Or copy to global settings
cp presets/developer/.claude/settings.json ~/.claude/settings.json
```

### Presets

| Preset | Use Case | Description |
|--------|----------|-------------|
| [developer](./presets/developer/) | Daily development | Balanced safety + productivity |
| [readonly](./presets/readonly/) | Code review / audit | Read-only, no modifications |
| [researcher](./presets/researcher/) | ML/AI research | Web access + Python focus |
| [yolo](./presets/yolo/) | Personal projects | Maximum speed, minimum prompts |
| [paranoid](./presets/paranoid/) | Production / sensitive | Maximum security |

### Permission System

Claude Code uses a three-tier permission system:

```
allow  → Auto-approve (no prompt)
ask    → Always prompt for confirmation
deny   → Block completely
```

#### Rule Syntax

```
ToolName(pattern)

# Examples
Read(**)                     # All files
Read(./src/**)               # Only src directory
Bash(git status:*)           # git status command
Bash(npm run:*)              # Any npm run command
WebFetch(domain:github.com)  # Only github.com
```

#### Available Tools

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

### Hooks

Hooks let you run custom scripts before/after Claude actions:

- `PreToolUse` - Before a tool runs (can block)
- `PostToolUse` - After a tool runs (can give feedback)
- `UserPromptSubmit` - When user sends a message

See [hooks/](./hooks/) for examples.

### Settings File Locations

| Location | Scope | Priority |
|----------|-------|----------|
| `~/.claude/settings.json` | Global (all projects) | Lowest |
| `.claude/settings.json` | Project (shared/git) | Medium |
| `.claude/settings.local.json` | Project (personal) | Highest |

---

<a name="中文"></a>
## 中文

实用的 Claude Code 权限配置预设，告别重复点击 "approve"。

配置一次，安心编码。

### 交互式配置（推荐）

逐条选择规则，生成你自己的配置：

```bash
git clone https://github.com/JR-Guo/claude-code-configs.git
cd claude-code-configs
./setup.sh
```

脚本会逐条询问你每个规则的处理方式：
- **allow** - 自动通过
- **ask** - 需要确认
- **deny** - 完全禁止
- **skip** - 不包含

### 快速开始

```bash
# 复制配置到你的项目
cp presets/developer/.claude/settings.json your-project/.claude/

# 或者复制到全局配置
cp presets/developer/.claude/settings.json ~/.claude/settings.json
```

### 预设列表

| 预设 | 使用场景 | 说明 |
|------|----------|------|
| [developer](./presets/developer/) | 日常开发 | 平衡安全与效率 |
| [readonly](./presets/readonly/) | 代码审查 | 只读模式，禁止修改 |
| [researcher](./presets/researcher/) | ML/AI 研究 | 支持网络访问 + Python 生态 |
| [yolo](./presets/yolo/) | 个人项目 | 最大速度，最少确认 |
| [paranoid](./presets/paranoid/) | 生产环境 | 最高安全级别 |

### 权限系统

Claude Code 使用三层权限系统：

```
allow  → 自动通过（无需确认）
ask    → 每次询问确认
deny   → 完全禁止
```

#### 规则语法

```
工具名(匹配模式)

# 示例
Read(**)                     # 所有文件
Read(./src/**)               # 仅 src 目录
Bash(git status:*)           # git status 命令
Bash(npm run:*)              # 所有 npm run 命令
WebFetch(domain:github.com)  # 仅 github.com
```

#### 可用工具

| 工具 | 说明 |
|------|------|
| `Read` | 读取文件 |
| `Edit` | 编辑文件 |
| `Write` | 创建文件 |
| `Bash` | 执行命令 |
| `Grep` | 搜索内容 |
| `Glob` | 查找文件 |
| `WebFetch` | 获取网页 |
| `WebSearch` | 网络搜索 |

### Hooks（钩子）

Hooks 可以在 Claude 执行操作前后运行自定义脚本：

- `PreToolUse` - 工具执行前（可以阻止）
- `PostToolUse` - 工具执行后（可以反馈）
- `UserPromptSubmit` - 用户发送消息时

示例见 [hooks/](./hooks/) 目录。

### 配置文件位置

| 位置 | 作用范围 | 优先级 |
|------|----------|--------|
| `~/.claude/settings.json` | 全局（所有项目） | 最低 |
| `.claude/settings.json` | 项目（可提交 git） | 中等 |
| `.claude/settings.local.json` | 项目（个人配置） | 最高 |

---

## Contributing / 贡献

PRs welcome! If you have a useful config, please share.

欢迎 PR！如果你有实用的配置，请分享。

## License / 许可

MIT
