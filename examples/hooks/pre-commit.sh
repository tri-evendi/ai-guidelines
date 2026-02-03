#!/bin/bash
# .husky/pre-commit — Safety net for agent commits
#
# Template from: AI-CODING-AGENT-GUIDE.md — Pre-Commit Hooks for Agent Safety
# Usage: Copy to .husky/pre-commit (or your git hooks directory) and make executable.

echo "Running pre-commit checks..."

# Check for secrets
if git diff --cached --name-only | xargs grep -l -E '(api_key|secret|password|token)\s*[:=]\s*["\047][a-zA-Z0-9]' 2>/dev/null; then
    echo "ERROR: Potential secrets detected in commit!"
    exit 1
fi

# Check for debug code
if git diff --cached | grep -E '^\+.*console\.(log|debug)|debugger|TODO.*REMOVE' | head -5; then
    echo "WARNING: Debug code detected. Continue? (staged for commit)"
    # Could exit 1 to block
fi

# Run type checking
npm run typecheck || exit 1

# Run linter
npm run lint || exit 1

# Run tests
npm test || exit 1

echo "All pre-commit checks passed!"
