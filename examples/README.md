# Examples: AI Coding Agent Templates

Copy-paste-ready templates extracted from the AI Coding Guides. Each file is standalone and ready to drop into your project.

## Usage

1. Browse the templates below
2. Copy the relevant file(s) into your project
3. Customize placeholders (marked with `[brackets]`) for your specific setup
4. Refer to the linked guide section for full context and explanation

---

## Templates Index

### Planning — Requirements & Feature Plans

| File | Description | Source |
|------|-------------|--------|
| [`planning/requirements.md`](planning/requirements.md) | Requirements doc: feature brief, user stories, feature matrix, AI-ready spec, task breakdown | [Planning Guide — Phases 1-2 + Feature Planning](../docs/AI-DEVELOPMENT-PLANNING-GUIDE.md) |

### Config — Project Configuration

| File | Description | Source |
|------|-------------|--------|
| [`config/CLAUDE.md`](config/CLAUDE.md) | Claude Code project context template | [Agent Guide — Project Configuration](../docs/AI-CODING-AGENT-GUIDE.md) |
| [`config/.cursorrules`](config/.cursorrules) | Cursor project rules template | [Agent Guide — Project Configuration](../docs/AI-CODING-AGENT-GUIDE.md) |
| [`config/copilot-instructions.md`](config/copilot-instructions.md) | GitHub Copilot instructions template | [Agent Guide — Project Configuration](../docs/AI-CODING-AGENT-GUIDE.md) |
| [`config/.mcp.json`](config/.mcp.json) | MCP server configuration (postgres, github, filesystem) | [Agent Guide — MCP Servers](../docs/AI-CODING-AGENT-GUIDE.md) |

### Context — AI Context Documents

| File | Description | Source |
|------|-------------|--------|
| [`context/AI-CONTEXT-new-project.md`](context/AI-CONTEXT-new-project.md) | Filled-out example for a new project (TaskFlow) | [Planning Guide — AI-Ready Documentation](../docs/AI-DEVELOPMENT-PLANNING-GUIDE.md) |
| [`context/AI-CONTEXT-existing-project.md`](context/AI-CONTEXT-existing-project.md) | Template with placeholders for existing projects | [Planning Guide — Reverse-Engineering Documentation](../docs/AI-DEVELOPMENT-PLANNING-GUIDE.md) |

### Hooks — Agent Safety Hooks

| File | Description | Source |
|------|-------------|--------|
| [`hooks/pre-edit.sh`](hooks/pre-edit.sh) | Block editing of protected files (.env, lockfiles) | [Agent Guide — Agent Hooks](../docs/AI-CODING-AGENT-GUIDE.md) |
| [`hooks/post-command.sh`](hooks/post-command.sh) | Audit logging + suspicious command detection | [Agent Guide — Agent Hooks](../docs/AI-CODING-AGENT-GUIDE.md) |
| [`hooks/pre-commit.sh`](hooks/pre-commit.sh) | Pre-commit safety checks (secrets, debug code, lint, test) | [Agent Guide — Pre-Commit Hooks](../docs/AI-CODING-AGENT-GUIDE.md) |

### Validation — Output Validation

| File | Description | Source |
|------|-------------|--------|
| [`validation/validate-agent-output.sh`](validation/validate-agent-output.sh) | Full validation pipeline (static analysis, tests, coverage, security, build) | [Agent Guide — Validation Script](../docs/AI-CODING-AGENT-GUIDE.md) |

### Workflows — CI/CD Templates

| File | Description | Source |
|------|-------------|--------|
| [`workflows/ai-agent.yml`](workflows/ai-agent.yml) | AI agent tasks: PR review + issue implementation | [Agent Guide — AI Agent in CI](../docs/AI-CODING-AGENT-GUIDE.md) |
| [`workflows/test.yml`](workflows/test.yml) | Test pipeline: unit, integration, e2e | [Planning Guide — CI/CD Integration](../docs/AI-DEVELOPMENT-PLANNING-GUIDE.md) |
| [`workflows/security.yml`](workflows/security.yml) | Security scanning: Gitleaks, Trivy, Semgrep | [Security Guide — CI/CD Security Scanning](../docs/AI-CODING-SECURITY-GUIDE.md) |
| [`workflows/ai-review.yml`](workflows/ai-review.yml) | AI code review on pull requests | [Advanced Guide — CI/CD Integration](../docs/AI-CODING-ADVANCED-GUIDE.md) |

### Security — Security Configuration

| File | Description | Source |
|------|-------------|--------|
| [`security/.pre-commit-config.yaml`](security/.pre-commit-config.yaml) | Secret detection pre-commit hooks (Gitleaks + detect-secrets) | [Security Guide — Pre-commit Hooks](../docs/AI-CODING-SECURITY-GUIDE.md) |
