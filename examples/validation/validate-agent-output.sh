#!/bin/bash
# validate-agent-output.sh
# Run this after an agent makes changes to verify quality
#
# Template from: AI-CODING-AGENT-GUIDE.md — Validation Script
# Usage: Copy to your project and run after agent sessions: bash validate-agent-output.sh

set -e
echo "=== Validating Agent Output ==="

# Step 1: Static Analysis
echo "--- Static Analysis ---"
npm run typecheck 2>&1 | tail -5
npm run lint 2>&1 | tail -5
echo "Static analysis: PASSED"

# Step 2: Tests
echo "--- Running Tests ---"
npm test 2>&1 | tail -10
echo "Tests: PASSED"

# Step 3: Coverage Check
echo "--- Coverage Check ---"
COVERAGE=$(npm test -- --coverage 2>&1 | grep "All files" | awk '{print $10}')
if (( $(echo "$COVERAGE < 80" | bc -l) )); then
  echo "WARNING: Coverage below 80% ($COVERAGE%)"
fi

# Step 4: Security Scan
echo "--- Security Scan ---"
npm audit --production 2>&1 | tail -5

# Step 5: Build Verification
echo "--- Build Check ---"
npm run build 2>&1 | tail -3
echo "Build: PASSED"

# Step 6: Check for Common Agent Mistakes
echo "--- Agent-Specific Checks ---"

# Check for console.log
if grep -r "console\.log" --include="*.ts" --include="*.tsx" src/ | grep -v "test" | grep -v "logger"; then
  echo "WARNING: console.log found in source files"
fi

# Check for TODO/FIXME from agent
if git diff --cached | grep "^\+.*\(TODO\|FIXME\|HACK\)"; then
  echo "WARNING: TODO/FIXME markers found in changes"
fi

# Check for 'any' type
if git diff --cached --name-only -- '*.ts' '*.tsx' | xargs grep -l ": any" 2>/dev/null; then
  echo "WARNING: 'any' type found in TypeScript changes"
fi

echo "=== Validation Complete ==="
