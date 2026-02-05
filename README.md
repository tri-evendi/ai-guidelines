# AI-Assisted Coding Documentation

A comprehensive guide series for effective AI-assisted software development — from planning and fundamentals to agent workflows and team governance.

## Quick Navigation

| Guide | Description | Audience | Reading Time |
|-------|-------------|----------|--------------|
| [Planning Guide](./docs/AI-DEVELOPMENT-PLANNING-GUIDE.md) | Requirements, project setup, existing project workflows | Starting new projects | ~60 min |
| [Beginner Guide](./docs/AI-CODING-BEGINNER-GUIDE.md) | Fundamentals, first prompts, IDE setup | New to AI coding | ~15 min |
| [Advanced Guide](./docs/AI-CODING-ADVANCED-GUIDE.md) | Workflows, language-specific, performance optimization | Experienced users | ~20 min |
| [Agent Guide](./docs/AI-CODING-AGENT-GUIDE.md) | AI agents, autonomous workflows, safety, multi-agent | Agent-assisted dev | ~45 min |
| [Security Guide](./docs/AI-CODING-SECURITY-GUIDE.md) | Privacy, compliance, secure code generation | All developers | ~15 min |
| [Team Guide](./docs/AI-CODING-TEAM-GUIDE.md) | Collaboration, code review, team standards, governance | Tech leads, teams | ~20 min |

---

## Start Here

### If you're starting a new project:
1. Read the **[Planning Guide](./docs/AI-DEVELOPMENT-PLANNING-GUIDE.md)** — Requirements, documentation, project setup
2. Review the **[Beginner Guide](./docs/AI-CODING-BEGINNER-GUIDE.md)** — AI prompting fundamentals

### If you're new to AI-assisted coding:
1. Read the **[Beginner Guide](./docs/AI-CODING-BEGINNER-GUIDE.md)** — Start with "Quick Start (5-Minute Overview)"
2. Review the **[Security Guide](./docs/AI-CODING-SECURITY-GUIDE.md)** — Understand what NOT to share

### If you're using AI coding agents (Claude Code, Cursor, etc.):
1. Read the **[Agent Guide](./docs/AI-CODING-AGENT-GUIDE.md)** — Agent workflows, safety, and prompting strategies
2. Review the **[Advanced Guide](./docs/AI-CODING-ADVANCED-GUIDE.md)** — Advanced prompting techniques

### If you're adding features to an existing project:
1. Read the **[Planning Guide](./docs/AI-DEVELOPMENT-PLANNING-GUIDE.md)** — See "Working with Existing Projects" section
2. Review the **[Agent Guide](./docs/AI-CODING-AGENT-GUIDE.md)** — Development workflows with agents

### If you're setting up AI coding for your team:
1. Read the **[Team Guide](./docs/AI-CODING-TEAM-GUIDE.md)** — Especially "Establishing Team Guidelines"
2. Review the **[Security Guide](./docs/AI-CODING-SECURITY-GUIDE.md)** — For compliance and policy
3. Review the **[Agent Guide](./docs/AI-CODING-AGENT-GUIDE.md)** — See "Agent Governance for Teams"

### If you want to level up your skills:
1. Read the **[Advanced Guide](./docs/AI-CODING-ADVANCED-GUIDE.md)** — Prompting techniques and workflows
2. Review the **[Agent Guide](./docs/AI-CODING-AGENT-GUIDE.md)** — Multi-agent and advanced patterns

### If you want ready-to-use templates:
- Browse the **[Examples](./examples/)** — Config files, hooks, CI/CD workflows, and more

---

## Core Principles (TL;DR)

### 1. Be Specific
```
Bad:  "fix this code"
Good: "Fix the null pointer exception when user.address is undefined"
```

### 2. Provide Context
```
Bad:  "How do I add authentication?"
Good: "How do I add JWT authentication to my Express.js API using Prisma?"
```

### 3. Verify Everything
- Never accept code you don't understand
- Test edge cases
- Check that packages/APIs actually exist

### 4. Protect Sensitive Data
Never share with AI:
- API keys, passwords, secrets
- Customer PII
- Internal infrastructure details

### 5. You're the Architect
- You make design decisions
- AI handles implementation details
- Review all AI output critically

---

## Essential Prompt Formula

```
[Context] + [Task] + [Constraints] + [Expected Output]
```

**Example:**
```
Context: React 18 app with TypeScript and Tailwind CSS

Task: Create a login form component

Constraints:
- Use React Hook Form for validation
- Show loading state during submission
- Handle error display

Expected Output: Complete component with types
```

---

## Quick Reference

### Before Using AI-Generated Code
```
□ Can I explain what every line does?
□ Have I tested edge cases?
□ Does it match our codebase patterns?
□ Are there security implications?
□ Would I approve this in code review?
```

### Data Never to Share
- API keys and secrets
- Real customer data
- Internal URLs/IPs
- Proprietary algorithms

### Common AI Mistakes to Watch For
- Hallucinated packages that don't exist
- Deprecated API patterns
- Missing error handling
- Patterns different from your codebase

---

## Document Structure

```
ai-vibes/
├── README.md                              ← You are here (Index)
├── docs/
│   ├── AI-DEVELOPMENT-PLANNING-GUIDE.md   ← Start here for new projects
│   ├── AI-CODING-BEGINNER-GUIDE.md        ← AI fundamentals
│   ├── AI-CODING-ADVANCED-GUIDE.md        ← Level up your skills
│   ├── AI-CODING-AGENT-GUIDE.md           ← AI agent workflows
│   ├── AI-CODING-SECURITY-GUIDE.md        ← Required reading for all
│   └── AI-CODING-TEAM-GUIDE.md            ← For teams and leads
└── examples/                              ← Copy-paste-ready templates
    ├── planning/                          ← Requirements & feature plan templates
    ├── config/                            ← Project configuration (CLAUDE.md, .cursorrules, etc.)
    ├── context/                           ← AI context documents
    ├── hooks/                             ← Agent safety hooks and scripts
    ├── validation/                        ← Output validation pipeline
    ├── workflows/                         ← CI/CD workflow templates
    └── security/                          ← Security configuration
```

Each guide is self-contained but cross-references related guides where relevant. The [examples/](./examples/) directory contains standalone templates extracted from the guides — see the [examples README](./examples/README.md) for a full index.

---

## What's Covered

| Topic | Guide | Key Sections |
|-------|-------|-------------|
| Project planning | Planning | Phases 1-8, estimation, risk assessment |
| Existing project features | Planning | Working with Existing Projects, Enhancement Workflow |
| Getting started with AI | Beginner | Quick Start, Prompt Fundamentals, First Session |
| Advanced prompting | Advanced | Chain of Thought, Role-Based, Constraint-Based |
| Language-specific tips | Advanced | JS/TS, Python, Go, Rust, Java, C#, Swift, Kotlin |
| AI agent setup | Agent | Tool Landscape, Configuration, Permission Levels |
| Agent workflows | Agent | Development Workflow, Multi-Agent, CI/CD |
| Agent safety | Agent | Guardrails, Error Recovery, Output Validation |
| Security practices | Security | Data Handling, Threat Modeling, Compliance |
| Secure code generation | Security | OWASP Top 10, Supply Chain, Automation |
| Team collaboration | Team | Guidelines, Code Review, Knowledge Sharing |
| Team governance | Team | Tool Governance, Cost Management, Onboarding |
| Cost management | Agent, Team | Budgeting, Optimization, ROI Tracking |

---

## Contributing

Found a better approach? Have feedback?

1. Test your improvement
2. Document what works and what doesn't
3. Update the relevant guide
4. Share with your team

---

## Version History

| Version | Date | Changes |
|---------|------|---------|
| 3.0 | 2026 | Added Agent Guide, expanded Planning Guide with existing project workflows, standardized formatting |
| 2.0 | 2025 | Split into focused guides, added comprehensive examples |
| 1.0 | 2025 | Initial single-document version |
