#!/bin/bash
# .claude/hooks/post-command.sh
# Runs after the agent executes a terminal command
#
# Template from: AI-CODING-AGENT-GUIDE.md — Agent Hooks and Custom Commands
# Usage: Copy to .claude/hooks/post-command.sh in your project.

COMMAND="$1"
EXIT_CODE="$2"

# Log all commands for audit
echo "$(date) | $COMMAND | exit: $EXIT_CODE" >> .claude/audit.log

# Alert on suspicious commands
if echo "$COMMAND" | grep -qE 'rm -rf|DROP TABLE|TRUNCATE|curl.*\|.*sh'; then
  echo "WARNING: Potentially destructive command detected"
  echo "$COMMAND" >> .claude/alerts.log
fi
