# Hooks

Hooks are scripts that run before/after Claude Code actions. Use them to:
- Block dangerous operations
- Auto-format code
- Run tests automatically
- Enforce team conventions

## Hook Types

| Hook | When it runs | Can block? |
|------|--------------|------------|
| `PreToolUse` | Before a tool runs | Yes |
| `PostToolUse` | After a tool runs | No |
| `UserPromptSubmit` | When user sends message | Yes |

## Examples

### 1. Block editing on main branch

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

### 2. Auto-format after editing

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

### 3. Auto-run tests after editing test files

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

### 4. Type-check TypeScript files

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

### 5. Auto-install dependencies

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

## Environment Variables

Hooks receive these variables:
- `CLAUDE_TOOL_INPUT_FILE_PATH` - File being operated on
- `CLAUDE_PROJECT_DIR` - Project root directory

## Output Format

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
