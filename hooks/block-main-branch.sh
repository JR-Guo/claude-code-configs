#!/bin/bash
# Block file modifications on main/master branch
# Usage: Add to PreToolUse hook with matcher "Edit|Write"

current_branch=$(git branch --show-current 2>/dev/null)

if [ "$current_branch" = "main" ] || [ "$current_branch" = "master" ]; then
  echo '{"block": true, "message": "Cannot edit files on main/master branch. Create a feature branch first."}' >&2
  exit 2
fi
