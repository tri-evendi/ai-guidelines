#!/bin/bash
# .claude/hooks/pre-edit.sh
# Runs before the agent edits any file
#
# Template from: AI-CODING-AGENT-GUIDE.md — Agent Hooks and Custom Commands
# Usage: Copy to .claude/hooks/pre-edit.sh and update the project path.

FILE="$1"

# Block editing of protected files
PROTECTED_FILES=(".env" ".env.local" "package-lock.json" "yarn.lock")
for protected in "${PROTECTED_FILES[@]}"; do
  if [[ "$FILE" == *"$protected" ]]; then
    echo "BLOCKED: Cannot edit protected file: $FILE"
    exit 1
  fi
done

# Block editing outside project directory
if [[ "$FILE" != /path/to/project/* ]]; then
  echo "BLOCKED: Cannot edit files outside project directory"
  exit 1
fi

exit 0
