#!/bin/bash
# Run linter after editing
# Usage: Add to PostToolUse hook with matcher "Edit|Write"

file_path="${CLAUDE_TOOL_INPUT_FILE_PATH}"

# JavaScript/TypeScript - ESLint
if [[ "$file_path" =~ \.(js|jsx|ts|tsx)$ ]]; then
  if command -v npx &> /dev/null && [ -f "package.json" ]; then
    output=$(npx eslint "$file_path" 2>&1)
    exit_code=$?
    if [ $exit_code -ne 0 ]; then
      echo "{\"feedback\": \"ESLint errors found:\n$output\"}" >&2
    else
      echo '{"feedback": "ESLint passed", "suppressOutput": true}'
    fi
  fi
fi

# Python - Ruff
if [[ "$file_path" =~ \.py$ ]]; then
  if command -v ruff &> /dev/null; then
    output=$(ruff check "$file_path" 2>&1)
    exit_code=$?
    if [ $exit_code -ne 0 ]; then
      echo "{\"feedback\": \"Ruff errors:\n$output\"}" >&2
    else
      echo '{"feedback": "Ruff passed", "suppressOutput": true}'
    fi
  fi
fi
