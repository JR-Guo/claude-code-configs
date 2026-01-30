#!/bin/bash
# Auto-format files after editing
# Usage: Add to PostToolUse hook with matcher "Edit|Write"

file_path="${CLAUDE_TOOL_INPUT_FILE_PATH}"

# JavaScript/TypeScript - Prettier
if [[ "$file_path" =~ \.(js|jsx|ts|tsx|json|css|scss|md)$ ]]; then
  if command -v npx &> /dev/null && [ -f "package.json" ]; then
    npx prettier --write "$file_path" 2>/dev/null
    echo '{"feedback": "Formatted with Prettier", "suppressOutput": true}'
  fi
fi

# Python - Black
if [[ "$file_path" =~ \.py$ ]]; then
  if command -v black &> /dev/null; then
    black "$file_path" 2>/dev/null
    echo '{"feedback": "Formatted with Black", "suppressOutput": true}'
  elif command -v ruff &> /dev/null; then
    ruff format "$file_path" 2>/dev/null
    echo '{"feedback": "Formatted with Ruff", "suppressOutput": true}'
  fi
fi

# Go - gofmt
if [[ "$file_path" =~ \.go$ ]]; then
  if command -v gofmt &> /dev/null; then
    gofmt -w "$file_path" 2>/dev/null
    echo '{"feedback": "Formatted with gofmt", "suppressOutput": true}'
  fi
fi

# Rust - rustfmt
if [[ "$file_path" =~ \.rs$ ]]; then
  if command -v rustfmt &> /dev/null; then
    rustfmt "$file_path" 2>/dev/null
    echo '{"feedback": "Formatted with rustfmt", "suppressOutput": true}'
  fi
fi
