# Hooks / 钩子

[English](#english) | [中文](#中文)

---

<a name="english"></a>
## English

Hooks are scripts that run before/after Claude Code actions. Use them to:
- Block dangerous operations
- Auto-format code
- Run tests automatically
- Enforce team conventions

### Hook Types

| Hook | When it runs | Can block? |
|------|--------------|------------|
| `PreToolUse` | Before a tool runs | Yes |
| `PostToolUse` | After a tool runs | No |
| `UserPromptSubmit` | When user sends message | Yes |

### Examples

#### 1. Block editing on main branch

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Edit|Write",
        "hooks": [{
          "type": "command",
          "command": "[ \"$(git branch --show-current)\" != \"main\" ] || { echo '{\"block\": true, \"message\": \"Cannot edit on main branch\"}' >&2; exit 2; }",
          "timeout": 5
        }]
      }
    ]
  }
}
```

#### 2. Auto-format after editing

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Edit|Write",
        "hooks": [{
          "type": "command",
          "command": "if [[ \"$CLAUDE_TOOL_INPUT_FILE_PATH\" =~ \\.(js|ts|jsx|tsx)$ ]]; then npx prettier --write \"$CLAUDE_TOOL_INPUT_FILE_PATH\"; fi",
          "timeout": 30
        }]
      }
    ]
  }
}
```

#### 3. Auto-run tests after editing test files

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Edit|Write",
        "hooks": [{
          "type": "command",
          "command": "if [[ \"$CLAUDE_TOOL_INPUT_FILE_PATH\" =~ \\.test\\.(js|ts)$ ]]; then npm test -- --findRelatedTests \"$CLAUDE_TOOL_INPUT_FILE_PATH\"; fi",
          "timeout": 60
        }]
      }
    ]
  }
}
```

#### 4. Type-check TypeScript files

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Edit|Write",
        "hooks": [{
          "type": "command",
          "command": "if [[ \"$CLAUDE_TOOL_INPUT_FILE_PATH\" =~ \\.tsx?$ ]]; then npx tsc --noEmit 2>&1 | head -20; fi",
          "timeout": 30
        }]
      }
    ]
  }
}
```

#### 5. Auto-install dependencies

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Edit|Write",
        "hooks": [{
          "type": "command",
          "command": "if [[ \"$CLAUDE_TOOL_INPUT_FILE_PATH\" =~ package\\.json$ ]]; then npm install; fi",
          "timeout": 60
        }]
      }
    ]
  }
}
```

### Environment Variables

Hooks receive these variables:
- `CLAUDE_TOOL_INPUT_FILE_PATH` - File being operated on
- `CLAUDE_PROJECT_DIR` - Project root directory

### Output Format

To block an action (PreToolUse only):
```json
{"block": true, "message": "Reason for blocking"}
```

To give feedback:
```json
{"feedback": "Message to show Claude"}
```

To suppress output:
```json
{"suppressOutput": true}
```

---

<a name="中文"></a>
## 中文

Hooks 是在 Claude Code 执行操作前后运行的脚本。用途：
- 阻止危险操作
- 自动格式化代码
- 自动运行测试
- 强制执行团队规范

### Hook 类型

| Hook | 运行时机 | 可以阻止？ |
|------|----------|------------|
| `PreToolUse` | 工具执行前 | 是 |
| `PostToolUse` | 工具执行后 | 否 |
| `UserPromptSubmit` | 用户发送消息时 | 是 |

### 示例

#### 1. 阻止在 main 分支编辑

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Edit|Write",
        "hooks": [{
          "type": "command",
          "command": "[ \"$(git branch --show-current)\" != \"main\" ] || { echo '{\"block\": true, \"message\": \"不能在 main 分支编辑\"}' >&2; exit 2; }",
          "timeout": 5
        }]
      }
    ]
  }
}
```

#### 2. 编辑后自动格式化

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Edit|Write",
        "hooks": [{
          "type": "command",
          "command": "if [[ \"$CLAUDE_TOOL_INPUT_FILE_PATH\" =~ \\.(js|ts|jsx|tsx)$ ]]; then npx prettier --write \"$CLAUDE_TOOL_INPUT_FILE_PATH\"; fi",
          "timeout": 30
        }]
      }
    ]
  }
}
```

#### 3. 编辑测试文件后自动运行测试

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Edit|Write",
        "hooks": [{
          "type": "command",
          "command": "if [[ \"$CLAUDE_TOOL_INPUT_FILE_PATH\" =~ \\.test\\.(js|ts)$ ]]; then npm test -- --findRelatedTests \"$CLAUDE_TOOL_INPUT_FILE_PATH\"; fi",
          "timeout": 60
        }]
      }
    ]
  }
}
```

#### 4. TypeScript 类型检查

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Edit|Write",
        "hooks": [{
          "type": "command",
          "command": "if [[ \"$CLAUDE_TOOL_INPUT_FILE_PATH\" =~ \\.tsx?$ ]]; then npx tsc --noEmit 2>&1 | head -20; fi",
          "timeout": 30
        }]
      }
    ]
  }
}
```

#### 5. 自动安装依赖

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Edit|Write",
        "hooks": [{
          "type": "command",
          "command": "if [[ \"$CLAUDE_TOOL_INPUT_FILE_PATH\" =~ package\\.json$ ]]; then npm install; fi",
          "timeout": 60
        }]
      }
    ]
  }
}
```

### 环境变量

Hooks 可以使用以下变量：
- `CLAUDE_TOOL_INPUT_FILE_PATH` - 被操作的文件
- `CLAUDE_PROJECT_DIR` - 项目根目录

### 输出格式

阻止操作（仅 PreToolUse）：
```json
{"block": true, "message": "阻止原因"}
```

反馈信息：
```json
{"feedback": "显示给 Claude 的消息"}
```

隐藏输出：
```json
{"suppressOutput": true}
```
