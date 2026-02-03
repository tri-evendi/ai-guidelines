# AI-Assisted Coding: Agent Guide

A comprehensive guide for working effectively with AI coding agents — autonomous and semi-autonomous AI tools that can write, edit, execute, and test code on your behalf.

## Table of Contents

- [Introduction](#introduction)
- [Understanding AI Coding Agents](#understanding-ai-coding-agents)
- [Agent Capabilities and Limitations](#agent-capabilities-and-limitations)
- [Agent Tools Landscape](#agent-tools-landscape)
- [Setting Up for Agent Development](#setting-up-for-agent-development)
- [Working Modes: Copilot vs Agent](#working-modes-copilot-vs-agent)
- [Agent Prompting Strategies](#agent-prompting-strategies)
- [The Agent Development Workflow](#the-agent-development-workflow)
- [Context Management for Agents](#context-management-for-agents)
- [Version Control Workflows with Agents](#version-control-workflows-with-agents)
- [Agent Safety and Guardrails](#agent-safety-and-guardrails)
- [Error Recovery and Course Correction](#error-recovery-and-course-correction)
- [Multi-Agent and Parallel Workflows](#multi-agent-and-parallel-workflows)
- [Agent-Driven CI/CD and Automation](#agent-driven-cicd-and-automation)
- [Debugging with Agents](#debugging-with-agents)
- [Project-Type Specific Strategies](#project-type-specific-strategies)
- [Agent Governance for Teams](#agent-governance-for-teams)
- [Cost Management](#cost-management)
- [Measuring Agent Effectiveness](#measuring-agent-effectiveness)
- [Common Pitfalls and Solutions](#common-pitfalls-and-solutions)
- [Advanced Agent Patterns](#advanced-agent-patterns)
- [Agent Output Validation](#agent-output-validation)
- [Comprehensive Prompt Library](#comprehensive-prompt-library)
- [Case Studies](#case-studies)
- [Troubleshooting](#troubleshooting)
- [Checklists and Quick References](#checklists-and-quick-references)

---

## Introduction

### What Are AI Development Agents?

AI development agents go beyond simple code completion. They can:

```
Code Completion (Copilot Mode)     AI Agent Mode
─────────────────────────────      ────────────────────────────────
• Suggests next lines             • Plans multi-step implementations
• Completes functions             • Creates/edits/deletes files
• Inline suggestions              • Runs terminal commands
• Single-file scope               • Executes tests
                                  • Reads error output and fixes
                                  • Navigates entire codebase
                                  • Makes architectural decisions
                                  • Chains multiple operations
```

### Who This Guide Is For

- Developers using AI coding agents (Claude Code, Cursor, GitHub Copilot, etc.)
- Teams adopting agentic workflows for development
- Tech leads establishing agent usage policies
- Anyone transitioning from copilot-style AI to agent-style AI

### What You'll Learn

- How to choose the right agent mode for each task
- Effective prompting strategies for agents
- Safety guardrails to prevent unwanted changes
- Multi-agent workflows for complex projects
- Team governance for agent usage
- How to measure and improve agent effectiveness

---

## Understanding AI Coding Agents

### The Agent Spectrum

```
Less Autonomous                                           More Autonomous
──────────────────────────────────────────────────────────────────────────

  Code           AI-Assisted      Supervised        Semi-           Fully
  Completion     Editing          Agent             Autonomous      Autonomous
                                                    Agent           Agent
  ┌─────────┐   ┌─────────┐     ┌─────────┐      ┌─────────┐    ┌─────────┐
  │ Suggests │   │ You ask, │     │ Plans,   │      │ Plans,   │    │ Takes   │
  │ next     │   │ AI edits │     │ shows    │      │ executes,│    │ task,   │
  │ line     │   │ specific │     │ plan,    │      │ checks,  │    │ delivers│
  │          │   │ code     │     │ you      │      │ asks when│    │ result  │
  │          │   │          │     │ approve  │      │ unsure   │    │         │
  └─────────┘   └─────────┘     └─────────┘      └─────────┘    └─────────┘

  Tab-complete    "Fix this"     "Add auth,       "Implement      "Build
   suggestions    "Refactor"      show me plan     this feature,   feature X
                                  first"           run tests"      end to end"

  Risk: Very Low  Risk: Low      Risk: Low        Risk: Medium    Risk: High
```

### How Agents Work

```
┌──────────────────────────────────────────────────────────────────────────┐
│                        Agent Execution Loop                              │
│                                                                          │
│   Your Prompt ──▶ ┌──────────────┐                                       │
│                   │   AI THINKS   │                                       │
│                   │  (Reasoning)  │                                       │
│                   └──────┬───────┘                                       │
│                          │                                                │
│                          ▼                                                │
│                   ┌──────────────┐     ┌──────────────┐                  │
│                   │  TOOL CALL   │────▶│   EXECUTE    │                  │
│                   │  (Decision)  │     │  (Action)    │                  │
│                   └──────────────┘     └──────┬───────┘                  │
│                          ▲                    │                           │
│                          │                    ▼                           │
│                   ┌──────────────┐     ┌──────────────┐                  │
│                   │   REFLECT    │◀────│   OBSERVE    │                  │
│                   │  (Evaluate)  │     │  (Results)   │                  │
│                   └──────────────┘     └──────────────┘                  │
│                          │                                                │
│                          ▼                                                │
│                   ┌──────────────┐                                        │
│                   │ DONE / NEXT  │                                        │
│                   │   ACTION     │                                        │
│                   └──────────────┘                                        │
└──────────────────────────────────────────────────────────────────────────┘

Tools Available to Agents:
├── File Operations: Read, Write, Edit, Search
├── Terminal: Run commands, install packages, build
├── Testing: Execute tests, analyze results
├── Git: Stage, commit, create branches/PRs
├── Web: Search, fetch documentation
└── IDE: Navigate, refactor, diagnostics
```

### Key Concepts

| Concept | Description |
|---------|-------------|
| **Context Window** | The total information the agent can "see" at once. Larger context = better decisions |
| **Tool Use** | Agent's ability to call functions (read files, run commands, edit code) |
| **Turn/Step** | One cycle of think → act → observe |
| **Planning** | Agent creates a plan before executing (reduces errors) |
| **Self-Correction** | Agent notices errors in output and fixes them |
| **Approval Gate** | Points where agent pauses for human confirmation |
| **Guardrails** | Rules that prevent the agent from dangerous actions |
| **MCP (Model Context Protocol)** | Standard protocol for connecting agents to external tools and data sources |
| **Hooks** | Custom scripts that run before/after agent actions for validation |
| **Headless Mode** | Running an agent without interactive UI (for CI/CD automation) |

---

## Agent Capabilities and Limitations

Understanding what agents excel at and where they struggle is critical for effective use.

### What Agents Do Well

```
Category                    Strength                         Why
─────────────────────────────────────────────────────────────────────────────────
Boilerplate & CRUD          Generating repetitive patterns   Pattern matching
Code Search                 Finding relevant code quickly    Full codebase access
Test Generation             Writing comprehensive tests      Systematic coverage
Bug Investigation           Scanning large codebases         Tireless exploration
Refactoring                 Applying consistent changes      No fatigue
Documentation               Generating docs from code        Pattern extraction
Code Review                 Catching common issues           Checklist adherence
Migration                   Converting patterns at scale     Consistency
Dependency Updates           Adapting to API changes          Can read docs
Boilerplate Setup           Project scaffolding              Template knowledge
Error Handling              Adding edge case coverage        Systematic thinking
Type Definitions            Adding TypeScript types          Inference from usage
```

### What Agents Struggle With

```
Category                    Limitation                       Why
─────────────────────────────────────────────────────────────────────────────────
Novel Architecture          Inventing new patterns           Trained on existing
Business Logic              Complex domain rules             Needs deep context
Pixel-Perfect UI            Exact visual matching            No visual feedback
Performance Tuning          Optimal algorithms               Needs profiling data
Security Hardening          Novel attack vectors             Needs threat context
UX Design                   User experience decisions        Subjective judgment
Ambiguous Requirements      Interpreting vague specs         Needs clarification
Large-Scale Refactors       Cross-module changes             Context window limits
Legacy Code (undocumented)  Understanding intent             Missing context
Creative Solutions          Innovative approaches            Biased to common patterns
State Machine Logic         Complex state transitions        Hard to reason about
Concurrency                 Race conditions, deadlocks       Subtle timing issues
```

### The Agent Effectiveness Curve

```
Agent Effectiveness by Task Type:

Effectiveness
    │
100%│  ██
    │  ██ ██
 80%│  ██ ██ ██
    │  ██ ██ ██ ██
 60%│  ██ ██ ██ ██ ██
    │  ██ ██ ██ ██ ██ ██
 40%│  ██ ██ ██ ██ ██ ██ ██
    │  ██ ██ ██ ██ ██ ██ ██ ██
 20%│  ██ ██ ██ ██ ██ ██ ██ ██ ██
    │  ██ ██ ██ ██ ██ ██ ██ ██ ██ ██
  0%└──────────────────────────────────────
       B   T   C   R   A   B   P   N   U   C
       o   e   R   e   P   u   e   o   X   o
       i   s   U   f   I   g   r   v       n
       l   t   D   a       F   f   e   D   c
       e   s       c   E   i       l   e   u
       r           t   n   x   T       s   r
       p           o   d       u   A   i   r
       l           r   p   e   n   r   g   e
       a               o   s   i   c   n   n
       t               i       n   h       c
       e               n       g           y
                       t
                       s

Boilerplate > Tests > CRUD > Refactor > API > Bug Fix
> Perf Tuning > Novel Arch > UX Design > Concurrency
```

### How to Maximize Agent Effectiveness

```markdown
## Strategy: Play to Strengths

### High-Value Agent Tasks (Do These)
1. Generate initial implementation from detailed spec
2. Write tests for existing code
3. Apply consistent patterns across files
4. Search and analyze large codebases
5. Generate documentation
6. Migrate code to new APIs/patterns
7. Add type safety to untyped code
8. Create boilerplate and scaffolding

### Low-Value Agent Tasks (Avoid These)
1. Design novel architectures from scratch
2. Fine-tune visual design
3. Optimize performance without profiling data
4. Implement complex concurrent systems
5. Make subjective UX decisions
6. Write code for vague/incomplete requirements

### Hybrid Approach (Best Results)
1. Human decides architecture → Agent implements
2. Human designs UX → Agent builds components
3. Human profiles performance → Agent optimizes bottleneck
4. Human writes acceptance criteria → Agent writes tests
5. Human reviews security model → Agent implements guards
```

### Agent Capabilities by Development Phase

```
Phase              Agent Role          Human Role          Effectiveness
──────────────────────────────────────────────────────────────────────────
Requirements       Assistant           Decision maker      ★★☆☆☆
Architecture       Advisor             Architect           ★★★☆☆
Database Design    Generator           Reviewer            ★★★★☆
API Implementation Builder             Reviewer            ★★★★★
UI Components      Builder             Designer/Reviewer   ★★★★☆
Business Logic     Assistant           Implementer         ★★★☆☆
Testing            Generator           Reviewer            ★★★★★
Documentation      Generator           Reviewer            ★★★★★
Code Review        Reviewer            Decision maker      ★★★★☆
Debugging          Investigator        Guide               ★★★★☆
Deployment         Automator           Approver            ★★★★☆
Monitoring Setup   Generator           Configurer          ★★★★☆
```

---

## Agent Tools Landscape

### Comparison of Major Agent Tools

| Feature | Claude Code (CLI) | Cursor | GitHub Copilot | Windsurf | Cline/Roo |
|---------|-------------------|--------|----------------|----------|-----------|
| **Type** | CLI Agent | IDE Agent | IDE + CLI | IDE Agent | IDE Extension |
| **Autonomy** | High | High | Medium-High | High | High |
| **File Editing** | Yes | Yes | Yes | Yes | Yes |
| **Terminal Access** | Yes | Yes | Yes | Yes | Yes |
| **Multi-file** | Yes | Yes | Yes | Yes | Yes |
| **Planning Mode** | Yes | Yes | Limited | Yes | Yes |
| **Git Integration** | Yes | Yes | Yes | Yes | Partial |
| **Web Search** | Yes | Limited | Yes | Yes | Partial |
| **Custom Rules** | CLAUDE.md | .cursorrules | Instructions | Rules | Custom Instructions |
| **Approval Modes** | Configurable | Auto/Manual | Auto/Manual | Auto/Manual | Auto/Manual |
| **Best For** | Full autonomy, CI/CD | IDE-integrated dev | GitHub ecosystem | Flow-state coding | Open-source flexibility |

### Choosing the Right Tool

```
Decision Tree:

Do you prefer working in terminal?
├── Yes ──▶ Claude Code, GitHub Copilot CLI
└── No ──▶ Do you use VS Code?
            ├── Yes ──▶ Cursor, Windsurf, Cline, GitHub Copilot
            └── No ──▶ Do you use JetBrains?
                        ├── Yes ──▶ GitHub Copilot, Cursor
                        └── No ──▶ Claude Code (CLI), web-based tools

Do you need CI/CD integration?
├── Yes ──▶ Claude Code (headless mode), GitHub Copilot
└── No ──▶ Any agent tool

Do you need maximum autonomy?
├── Yes ──▶ Claude Code, Cursor (Agent mode)
└── No ──▶ GitHub Copilot (more guided)
```

---

## Setting Up for Agent Development

### Project Configuration Files

#### Claude Code (CLAUDE.md)

```markdown
# CLAUDE.md - Project Context for Claude Code

## Project Overview
This is a [type] application built with [stack].

## Architecture
[Brief architecture description]

## Commands
- Build: `npm run build`
- Test: `npm test`
- Lint: `npm run lint`
- Dev server: `npm run dev`

## Code Patterns
- Use TypeScript strict mode
- Follow existing patterns in src/components for new components
- API routes go in src/api/
- Use Zod for validation
- Use React Query for data fetching

## Rules
- NEVER modify .env files
- ALWAYS run tests before committing
- ALWAYS use existing UI components from src/components/ui/
- Follow the existing error handling pattern in src/lib/errors.ts
- Database migrations must include both up and down
```

#### Cursor (.cursorrules)

```markdown
# .cursorrules

You are working on a [type] project.

## Stack
- Framework: [e.g., Next.js 14 App Router]
- Language: TypeScript (strict)
- Styling: Tailwind CSS
- Database: PostgreSQL with Prisma
- Testing: Vitest + Testing Library

## Patterns to Follow
[Paste key patterns]

## Do Not
- Do not use `any` type
- Do not modify configuration files without asking
- Do not install new dependencies without approval
- Do not skip error handling
```

#### GitHub Copilot (.github/copilot-instructions.md)

```markdown
# Copilot Instructions

## Project Context
[Brief project description]

## Coding Standards
- Use TypeScript with strict mode
- Follow ESLint configuration
- Write tests for all new functions

## Architecture Rules
[Key architectural decisions]
```

### MCP (Model Context Protocol) Servers

MCP allows agents to connect to external tools, databases, and services through a standardized protocol.

```json
// .mcp.json - Project-level MCP configuration (Claude Code)
{
  "mcpServers": {
    "postgres": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-postgres"],
      "env": {
        "DATABASE_URL": "postgresql://localhost:5432/devdb"
      }
    },
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": {
        "GITHUB_TOKEN": "env:GITHUB_TOKEN"
      }
    },
    "filesystem": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-filesystem", "./docs"]
    }
  }
}
```

```markdown
## Common MCP Server Use Cases

| MCP Server | Purpose | Agent Gains |
|------------|---------|-------------|
| PostgreSQL / MySQL | Database access | Query data, inspect schema |
| GitHub | Repo management | Create PRs, read issues, manage releases |
| Filesystem | Scoped file access | Read/write specific directories |
| Puppeteer | Browser automation | Visual testing, scraping |
| Slack | Team communication | Post updates, read channels |
| Linear/Jira | Project management | Read tickets, update status |
| Sentry | Error tracking | Read error reports, stack traces |

## MCP Security Rules
- NEVER connect MCP to production databases
- Use read-only credentials where possible
- Scope filesystem access to project directories only
- Rotate MCP tokens regularly
- Audit MCP server logs
```

### Agent Hooks and Custom Commands

Hooks are scripts that run before/after agent actions, adding validation layers.

```bash
# .claude/hooks/pre-edit.sh
# Runs before the agent edits any file

#!/bin/bash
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
```

```bash
# .claude/hooks/post-command.sh
# Runs after the agent executes a terminal command

#!/bin/bash
COMMAND="$1"
EXIT_CODE="$2"

# Log all commands for audit
echo "$(date) | $COMMAND | exit: $EXIT_CODE" >> .claude/audit.log

# Alert on suspicious commands
if echo "$COMMAND" | grep -qE 'rm -rf|DROP TABLE|TRUNCATE|curl.*\|.*sh'; then
  echo "WARNING: Potentially destructive command detected"
  echo "$COMMAND" >> .claude/alerts.log
fi
```

### Agent Memory and Persistence

Configure how agents remember context across sessions.

```markdown
## Memory Strategies

### File-Based Memory (Recommended)
Store decisions and context in project files:

project/
├── CLAUDE.md              # Persistent rules and patterns
├── .claude/
│   ├── decisions.md       # Architecture decisions log
│   ├── prompt-library.md  # Effective prompts
│   └── session-notes.md   # Ongoing work notes
├── docs/
│   └── ADR/               # Architecture Decision Records
│       ├── 001-use-prisma.md
│       └── 002-auth-strategy.md
└── ...

### Session Handoff Template
When ending a session, ask the agent to create a handoff note:

"Summarize this session for the next session:
1. What was accomplished
2. Current state of the code
3. Decisions made and why
4. Open questions/blockers
5. Exact next steps
Save this to .claude/session-notes.md"

### Cross-Session Context Loading
Start new sessions with:

"Read the following files for context:
1. CLAUDE.md (project rules)
2. .claude/session-notes.md (where we left off)
3. .claude/decisions.md (past decisions)
Then continue with: [next task]"
```

### Environment Preparation

```markdown
## Agent-Ready Project Checklist

### Documentation
- [ ] Project context file exists (CLAUDE.md / .cursorrules / etc.)
- [ ] README has clear setup instructions
- [ ] Architecture documented or diagrammed
- [ ] Code patterns documented with examples
- [ ] ADR (Architecture Decision Records) initialized

### Development Environment
- [ ] Build command works reliably
- [ ] Test command works reliably
- [ ] Linter configured and passing
- [ ] Type checking enabled and passing
- [ ] Hot reload working (for frontend)
- [ ] Database seeded with test data

### Agent Configuration
- [ ] MCP servers configured (if needed)
- [ ] Hooks installed for safety checks
- [ ] Permission levels set appropriately
- [ ] Session memory directory created (.claude/)
- [ ] Allowed/blocked command patterns defined

### Git Configuration
- [ ] .gitignore comprehensive (includes .claude/audit.log)
- [ ] Branch protection on main
- [ ] Pre-commit hooks installed (linting, formatting, secrets check)
- [ ] CI/CD pipeline running tests on PR

### Safety
- [ ] No secrets in codebase (use env vars)
- [ ] Environment variables documented (without values)
- [ ] Destructive commands require confirmation
- [ ] Database has backup/restore process
- [ ] Agent audit logging enabled
```

---

## Working Modes: Copilot vs Agent

### When to Use Each Mode

```
┌─────────────────────────────────────────────────────────────────────────┐
│                        Mode Selection Guide                              │
│                                                                          │
│  Task Complexity          Recommended Mode          Why                  │
│  ─────────────────────────────────────────────────────────────────────   │
│  Fix a typo               Copilot / Manual          Faster to do it     │
│  Complete a function      Copilot                   Inline is faster    │
│  Write a new function     Copilot or Agent          Depends on context  │
│  Add a feature (1 file)   Agent (supervised)        Needs planning      │
│  Add a feature (multi)    Agent (semi-autonomous)   Needs coordination  │
│  Refactor module          Agent (supervised)        Risk of breakage    │
│  Debug complex issue      Agent (semi-autonomous)   Needs exploration   │
│  Set up new project       Agent (autonomous)        Well-defined task   │
│  CI/CD implementation     Agent (autonomous)        Repeatable pattern  │
│  Security audit           Agent (supervised)        Needs human review  │
│  Performance optimization Agent (semi-autonomous)   Needs measurement   │
└─────────────────────────────────────────────────────────────────────────┘
```

### Configuring Agent Autonomy

#### Permission Levels

```
Level 1: Ask for Everything (Learning/Critical Code)
─────────────────────────────────────────────────────
Agent must ask before:
- Reading files ✓ (some tools)
- Writing files ✓
- Running commands ✓
- Installing packages ✓
Best for: New users, critical systems, compliance

Level 2: Read Freely, Ask to Write (Recommended Default)
─────────────────────────────────────────────────────────
Agent can freely:
- Read any file
- Search codebase
- View git history
Agent must ask before:
- Editing files ✓
- Running commands ✓
- Git operations ✓
Best for: Most development work

Level 3: Standard Operations Auto-Approved
───────────────────────────────────────────
Agent can freely:
- Read/write project files
- Run build/test/lint commands
- Create new files in project
Agent must ask before:
- Installing new dependencies ✓
- Running destructive commands ✓
- Git push operations ✓
- Modifying config files ✓
Best for: Experienced users, trusted projects

Level 4: Full Autonomy (Sandboxed)
───────────────────────────────────
Agent can freely:
- All file operations
- All terminal commands
- Git operations (branch/commit)
Agent must ask before:
- Pushing to remote ✓
- Deploying ✓
Best for: Isolated environments, CI/CD, prototyping
```

---

## Agent Prompting Strategies

### The CONTEXT-TASK-RULES Framework

```
Every agent prompt should include:

┌──────────────────────────────────────────────────────────┐
│  CONTEXT   │  What the agent needs to know              │
│            │  • Project info (or reference CLAUDE.md)    │
│            │  • Current state of work                    │
│            │  • Relevant existing code                   │
├────────────┼────────────────────────────────────────────┤
│  TASK      │  What the agent should do                  │
│            │  • Clear, specific objective                │
│            │  • Acceptance criteria                      │
│            │  • Scope boundaries                         │
├────────────┼────────────────────────────────────────────┤
│  RULES     │  How the agent should behave               │
│            │  • Patterns to follow                       │
│            │  • Things NOT to do                         │
│            │  • Approval gates                           │
│            │  • Testing requirements                     │
└────────────┴────────────────────────────────────────────┘
```

### Prompt Templates by Scenario

#### New Feature Implementation

```
CONTEXT:
I'm building [feature] for [project].
The project uses [stack].
Related existing code is in [files/directories].

TASK:
Implement [feature] with these requirements:
1. [Requirement 1]
2. [Requirement 2]
3. [Requirement 3]

Acceptance criteria:
- [ ] [Criterion 1]
- [ ] [Criterion 2]

RULES:
- Follow existing patterns in [reference file]
- Create files in [directory]
- Run tests after implementation
- Do not modify [protected files/areas]
- Use existing components from [location]
```

#### Enhancement to Existing Feature

```
CONTEXT:
I need to enhance [existing feature] in [file/module].
Current behavior: [describe what it does now]
Here's the current implementation: [paste or reference file]

TASK:
Modify the feature to also [new capability].
Keep all existing behavior working.

Specific changes:
1. [Change 1]
2. [Change 2]

RULES:
- Do NOT change the function signature (backward compatible)
- Add tests for the new behavior
- Ensure existing tests still pass
- Match the existing code style exactly
```

#### Bug Investigation and Fix

```
CONTEXT:
There's a bug in [area of application].

Symptoms:
- [What goes wrong]
- [When it happens]
- [Error message if any]

Relevant code: [files/functions]

TASK:
1. Investigate the root cause
2. Explain what's happening and why
3. Propose a fix
4. Implement the fix after I approve
5. Add a regression test

RULES:
- Make minimal changes
- Don't refactor surrounding code
- Explain your reasoning at each step
- Show me the proposed fix before applying
```

#### Code Refactoring

```
CONTEXT:
I want to refactor [module/component].
Current code is in [files].
Pain points: [describe issues]

TASK:
Refactor to [desired outcome].
Preserve all existing behavior — this is a behavior-preserving refactor.

RULES:
- Run existing tests before starting (establish baseline)
- Make changes incrementally
- Run tests after each significant change
- If any test breaks, stop and explain
- Do not change public interfaces
- Do not add new features during refactor
```

#### Code Review

```
CONTEXT:
Review the changes in [branch/PR/files].

TASK:
Perform a thorough code review checking for:
1. Logic errors or bugs
2. Security vulnerabilities
3. Performance concerns
4. Pattern violations
5. Missing edge cases
6. Missing tests
7. Code clarity issues

RULES:
- Be critical, not polite
- Reference specific line numbers
- Classify issues as: [Critical/Major/Minor/Suggestion]
- Provide fix suggestions for Critical and Major issues
- Check against our project standards in [reference file]
```

### Advanced Prompting Techniques

#### Chain of Thought Planning

```
Before implementing, think through this step by step:

1. What files need to change?
2. What is the order of changes? (dependencies)
3. What could go wrong?
4. How will I verify each step?

Write out your plan, then implement it.
```

#### Constraint-First Prompting

```
CONSTRAINTS (read these FIRST):
- Must not break: [critical functionality]
- Must not modify: [protected files]
- Must not exceed: [performance budget]
- Must comply with: [security requirements]

Now implement: [feature description]
```

#### Iterative Refinement

```
Phase 1: Create the basic structure (no logic, just scaffolding)
→ Let me review

Phase 2: Implement core logic
→ Let me review

Phase 3: Add error handling and edge cases
→ Let me review

Phase 4: Add tests
→ Let me review

Do not proceed to the next phase until I confirm.
```

#### Diff-First Approach

```
Before making any changes, show me:
1. Which files you'll modify
2. A summary of changes per file
3. Any new files you'll create

Format as a change plan, not actual code.
I'll approve before you implement.
```

---

## The Agent Development Workflow

### Daily Development Flow

```
┌─────────────────────────────────────────────────────────────────────┐
│                   Agent-Assisted Development Day                     │
│                                                                      │
│  Morning Setup                                                       │
│  ┌──────────────────────────────────────────────────────────────┐    │
│  │ 1. Pull latest changes                                       │    │
│  │ 2. Review today's tasks                                      │    │
│  │ 3. Load context: "Read CLAUDE.md and today I'm working on X" │    │
│  └──────────────────────────────────────────────────────────────┘    │
│                         │                                            │
│                         ▼                                            │
│  Development Cycle (repeat per task)                                 │
│  ┌──────────────────────────────────────────────────────────────┐    │
│  │ 1. Brief agent on task (CONTEXT + TASK + RULES)              │    │
│  │ 2. Agent plans approach                                      │    │
│  │ 3. Review and approve plan                                   │    │
│  │ 4. Agent implements                                          │    │
│  │ 5. Agent runs tests                                          │    │
│  │ 6. Review output                                             │    │
│  │ 7. Iterate if needed                                         │    │
│  │ 8. Commit when satisfied                                     │    │
│  └──────────────────────────────────────────────────────────────┘    │
│                         │                                            │
│                         ▼                                            │
│  End of Session                                                      │
│  ┌──────────────────────────────────────────────────────────────┐    │
│  │ 1. Agent summarizes what was done                            │    │
│  │ 2. Push changes                                              │    │
│  │ 3. Update task tracker                                       │    │
│  │ 4. Note any learnings/effective prompts                      │    │
│  └──────────────────────────────────────────────────────────────┘    │
└─────────────────────────────────────────────────────────────────────┘
```

### Feature Development Workflow with Agent

```markdown
## Step 1: Brief the Agent

"I need to implement [feature].
Here's the spec: [paste or reference].
Start by reading the relevant existing code and creating a plan."

## Step 2: Review Agent's Plan

Agent produces:
- Files to create/modify
- Order of changes
- Key decisions
- Potential risks

You review and adjust.

## Step 3: Implement in Phases

"Let's start with Phase 1: [database/model layer]"
→ Agent implements → Tests pass → Approve

"Phase 2: [API/service layer]"
→ Agent implements → Tests pass → Approve

"Phase 3: [UI/frontend layer]"
→ Agent implements → Tests pass → Approve

"Phase 4: [integration and wiring]"
→ Agent implements → Tests pass → Approve

## Step 4: Comprehensive Testing

"Run the full test suite.
Also manually test [specific scenarios].
Fix any issues."

## Step 5: Finalize

"Create a commit with a descriptive message.
Summarize all changes for the PR description."
```

### Bug Fix Workflow with Agent

```markdown
## Step 1: Describe the Bug
"There's a bug: [description]. The expected behavior is [X]
but the actual behavior is [Y]. Here are the steps to reproduce:
[steps]"

## Step 2: Agent Investigates
Agent reads related files, identifies potential causes,
and explains the root cause.

## Step 3: Review Root Cause
You confirm the agent's analysis or provide additional context.

## Step 4: Agent Fixes
Agent proposes and implements minimal fix.
Agent writes regression test.
Agent runs test suite.

## Step 5: Verify
You verify the fix addresses the original issue.
Confirm no regressions.
```

---

## Context Management for Agents

### The Context Hierarchy

```
┌─────────────────────────────────────────────────────────────┐
│  Level 1: Persistent Context (Always Available)              │
│  ┌─────────────────────────────────────────────────────┐    │
│  │  CLAUDE.md / .cursorrules / project config          │    │
│  │  • Project overview                                  │    │
│  │  • Tech stack                                        │    │
│  │  • Code patterns                                     │    │
│  │  • Rules and constraints                             │    │
│  └─────────────────────────────────────────────────────┘    │
│                                                              │
│  Level 2: Session Context (Per conversation)                 │
│  ┌─────────────────────────────────────────────────────┐    │
│  │  • Current task description                          │    │
│  │  • Relevant files (agent reads as needed)            │    │
│  │  • Decisions made in this session                    │    │
│  │  • Test results and outputs                          │    │
│  └─────────────────────────────────────────────────────┘    │
│                                                              │
│  Level 3: Working Context (Per task step)                    │
│  ┌─────────────────────────────────────────────────────┐    │
│  │  • Current file being edited                         │    │
│  │  • Related code for current change                   │    │
│  │  • Error output from latest run                      │    │
│  └─────────────────────────────────────────────────────┘    │
└─────────────────────────────────────────────────────────────┘
```

### Context Loading Strategies

```markdown
### Strategy 1: Upfront Loading
"Read these files to understand the context:
- src/services/auth.ts (authentication pattern)
- src/api/routes/users.ts (API pattern)
- src/components/UserForm.tsx (component pattern)
Then implement a similar [new feature]."

Pros: Agent has full context immediately
Cons: Uses more context window

### Strategy 2: Lazy Loading
"Implement [feature]. Read relevant files as needed.
Start by exploring the project structure."

Pros: Efficient context usage
Cons: Agent may miss important context

### Strategy 3: Guided Loading
"First, read src/api/routes/users.ts to see our API pattern.
Now implement a similar route for products."

Pros: Agent sees exactly the right patterns
Cons: Requires you to know which files matter

### Strategy 4: Reference-Based (Recommended)
"Follow the patterns described in CLAUDE.md.
For specific examples, look at the users module.
Implement a new [feature] module following the same structure."

Pros: Balance of context and efficiency
Cons: Requires well-maintained project docs
```

### Handling Long Sessions

```markdown
### Context Window Getting Full?

Symptoms:
- Agent forgets earlier decisions
- Code quality decreases
- Agent repeats mistakes already corrected

Solutions:

1. Start New Session with Summary
   "Starting a new session. Context:
   - Working on [feature]
   - Completed: [list]
   - Current state: [describe]
   - Next step: [specific task]"

2. Checkpoint and Continue
   "Summarize what we've done so far and
   what remains. I'll use this summary to
   continue in a new session."

3. Reduce Context
   "For the next task, you only need to focus on:
   - [File 1]
   - [File 2]
   Ignore everything else we discussed."
```

---

## Version Control Workflows with Agents

### Branch Strategy for Agent Development

```
┌──────────────────────────────────────────────────────────────────────────┐
│                    Git Workflow with Agents                               │
│                                                                          │
│  main ─────────────────────────────────────────────────── (protected)    │
│    │                                                          ▲          │
│    ├── develop ──────────────────────────────────────── (integration)    │
│    │     │                                                    ▲          │
│    │     ├── feature/auth ──── Agent works here ──── PR ──────┤          │
│    │     │     │                                              │          │
│    │     │     ├── commit: "Add auth middleware"               │          │
│    │     │     ├── commit: "Add login endpoint"                │          │
│    │     │     ├── commit: "Add auth tests"                    │          │
│    │     │     └── commit: "Fix review feedback"               │          │
│    │     │                                                    │          │
│    │     ├── feature/search ── Agent works here ──── PR ──────┘          │
│    │     │                                                               │
│    │     └── fix/login-bug ─── Agent works here ──── PR (to main)       │
│    │                                                                     │
│    └── NEVER let agent push directly to main                             │
└──────────────────────────────────────────────────────────────────────────┘
```

### Commit Patterns with Agents

```markdown
## Agent Commit Best Practices

### Atomic Commits
Tell the agent to make small, focused commits:

"After completing each logical unit of work, create a commit.
Don't bundle unrelated changes. Each commit should:
- Do ONE thing
- Have a clear, descriptive message
- Pass all tests independently"

### Commit Message Format
"Use this commit message format:
  type(scope): description

  Types: feat, fix, refactor, test, docs, chore
  Scope: module or feature area
  Description: imperative mood, lowercase, no period

  Examples:
  feat(auth): add JWT token refresh endpoint
  fix(search): handle empty query parameter
  test(users): add integration tests for profile update
  refactor(api): extract validation middleware"

### Commit Frequency Guidelines
| Change Type | Commit After |
|-------------|-------------|
| New file created | Each file (if independent) |
| Feature implementation | Each working increment |
| Bug fix | The fix + its test together |
| Refactoring | Each behavior-preserving step |
| Test additions | Each test file or logical group |
| Configuration changes | Each config file |
```

### Pull Request Workflow with Agents

```markdown
## Agent-Assisted PR Workflow

### Creating PRs
"Create a pull request with:
- Title following our convention: type(scope): description
- Description including:
  - Summary of changes (what and why)
  - List of files changed with brief explanation
  - Testing done
  - Screenshots (if UI changes)
  - Breaking changes (if any)
- Link to related issue/ticket"

### AI-Assisted PR Review Prompt
"Review this pull request:
[paste diff or reference PR]

Check for:
1. Logic errors
2. Security vulnerabilities
3. Performance concerns
4. Missing tests
5. Pattern violations (refer to CLAUDE.md)
6. Incomplete error handling
7. Missing documentation

For each issue found:
- Severity: Critical / Major / Minor / Suggestion
- Location: file:line
- Description: what's wrong
- Fix: suggested solution"

### Stacked PRs with Agents
For large features, use stacked (chained) PRs:

PR 1: Database changes (base → develop)
  └── PR 2: API endpoints (PR 1 → develop)
       └── PR 3: Frontend components (PR 2 → develop)
            └── PR 4: Integration + tests (PR 3 → develop)

Tell agent: "We're working on a stacked PR approach.
Current PR is #2 (API endpoints) which depends on PR #1.
Only make changes relevant to the API layer."
```

### Handling Merge Conflicts with Agents

```markdown
## Agent-Assisted Conflict Resolution

### Prompt for Conflict Resolution
"There are merge conflicts in the following files:
[list files]

Here's the conflict markers:
[paste conflict sections]

Context:
- Our changes (HEAD): [describe what we changed and why]
- Their changes (incoming): [describe what they changed and why]

Resolve the conflicts by:
1. Understanding both sets of changes
2. Preserving the intent of both changes where possible
3. Explaining your resolution for each conflict
4. Running tests after resolution to verify"

### Prevention Strategy
- Communicate with team about which files you're modifying
- Pull from upstream frequently
- Keep feature branches short-lived
- Use stacked PRs to reduce branch divergence
```

---

## Agent Safety and Guardrails

### Protection Layers

```
┌──────────────────────────────────────────────────────────────────────┐
│                        Safety Layers                                  │
│                                                                       │
│  Layer 1: Project Configuration                                       │
│  ┌────────────────────────────────────────────────────────────────┐   │
│  │  CLAUDE.md rules, .cursorrules, .gitignore                     │   │
│  │  "Never modify .env, never push to main"                       │   │
│  └────────────────────────────────────────────────────────────────┘   │
│                                                                       │
│  Layer 2: Permission System                                           │
│  ┌────────────────────────────────────────────────────────────────┐   │
│  │  Tool approval settings                                        │   │
│  │  "Ask before running commands, auto-approve file reads"        │   │
│  └────────────────────────────────────────────────────────────────┘   │
│                                                                       │
│  Layer 3: Git Protection                                              │
│  ┌────────────────────────────────────────────────────────────────┐   │
│  │  Branch protection, pre-commit hooks, PR reviews               │   │
│  │  "Must pass tests and linter before commit"                    │   │
│  └────────────────────────────────────────────────────────────────┘   │
│                                                                       │
│  Layer 4: CI/CD Verification                                          │
│  ┌────────────────────────────────────────────────────────────────┐   │
│  │  Automated tests, security scanning, type checking             │   │
│  │  "All checks must pass before merge"                           │   │
│  └────────────────────────────────────────────────────────────────┘   │
│                                                                       │
│  Layer 5: Human Review                                                │
│  ┌────────────────────────────────────────────────────────────────┐   │
│  │  Code review, manual testing, deployment approval              │   │
│  │  "Humans approve all changes before production"                │   │
│  └────────────────────────────────────────────────────────────────┘   │
└──────────────────────────────────────────────────────────────────────┘
```

### Critical Guardrail Rules

```markdown
## Rules for Agent Configuration

### NEVER Allow (Hard Rules)
- Pushing directly to main/production branches
- Modifying secrets or environment files
- Running destructive database commands (DROP, TRUNCATE)
- Installing packages from unknown sources
- Disabling security features
- Accessing production data/environments
- Force-pushing to shared branches

### ALWAYS Require (Mandatory Checks)
- Run tests before committing
- Run linter before committing
- Review git diff before push
- Verify build succeeds
- Check for accidentally committed secrets

### CAUTION (Approval Required)
- Installing new dependencies
- Modifying build/config files
- Database migrations
- API contract changes
- Changing authentication logic
- Modifying CI/CD pipelines
```

### Pre-Commit Hooks for Agent Safety

```bash
#!/bin/bash
# .husky/pre-commit - Safety net for agent commits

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
```

### Sandboxing Strategies

```markdown
### Development Sandbox
Use isolated environments for agent development:

1. **Containers (Docker)**
   Agent works inside a container with limited access.
   Cannot affect host system or other projects.

2. **Branch Isolation**
   Agent always works on feature branches.
   Changes require PR review to reach main.

3. **Database Isolation**
   Agent uses separate dev database.
   Never connects to staging/production.

4. **Network Isolation**
   Agent can only access approved URLs.
   No access to internal services without approval.

### For CI/CD Agents
- Use read-only credentials where possible
- Limit repository permissions to specific scope
- Log all agent actions for audit
- Set execution time limits
- Use separate service accounts
```

---

## Error Recovery and Course Correction

### When the Agent Goes Off Track

```
┌────────────────────────────────────────────────────────────────────────┐
│                   Error Recovery Decision Tree                          │
│                                                                         │
│  Agent made unwanted changes                                            │
│  │                                                                      │
│  ├── Changes are uncommitted?                                           │
│  │   ├── Small (1-2 files) → Tell agent to revert specific changes     │
│  │   └── Large (many files) → git checkout . to reset all              │
│  │                                                                      │
│  ├── Changes are committed (not pushed)?                                │
│  │   ├── Last commit only → git reset HEAD~1                           │
│  │   └── Multiple commits → git reset HEAD~N (N = commit count)        │
│  │                                                                      │
│  ├── Changes are pushed (not merged)?                                   │
│  │   └── Delete the branch, start fresh on new branch                  │
│  │                                                                      │
│  └── Changes are merged?                                                │
│      └── Create a revert PR: git revert <commit-hash>                  │
└────────────────────────────────────────────────────────────────────────┘
```

### Recovery Prompts

#### Agent Broke Something

```
STOP. Something went wrong.

Current state:
- [Describe what happened]
- [Error message or broken behavior]

Do NOT make any more changes yet.

1. Show me git diff to see all changes made
2. Identify which specific change caused the issue
3. Explain what went wrong
4. Propose the minimal fix
5. Wait for my approval before changing anything
```

#### Agent Went Out of Scope

```
STOP. You've gone beyond the scope of the task.

The original task was: [original task]
You started doing: [what they did wrong]

Please:
1. Revert changes that are outside the original scope
2. List only the in-scope changes you've made
3. Continue with ONLY the original task
4. Do not "improve" or "optimize" things I didn't ask for
```

#### Agent Created Wrong Architecture

```
The approach you took doesn't match what I need.

What you did: [describe]
What I actually need: [describe]

Please:
1. Revert all changes (git checkout .)
2. Let me re-explain the requirements
3. Create a plan (don't implement yet)
4. Wait for my approval of the plan
```

#### Agent's Tests Are All Failing

```
The tests you wrote are all failing.

Test output:
[paste output]

Before trying to fix the tests, consider:
1. Are the tests correct but the implementation wrong?
2. Are the tests wrong (testing the wrong behavior)?
3. Are there environment/setup issues?

Explain your analysis, then propose fixes.
Prioritize fixing the implementation over weakening the tests.
```

### Prevention Strategies

```markdown
## Preventing Agent Errors

### Strategy 1: Checkpoint Commits
"After each logical step, commit your changes.
This way we can roll back to any checkpoint if needed.

Step 1: [task] → commit
Step 2: [task] → commit
Step 3: [task] → commit"

### Strategy 2: Dry Run First
"Before implementing, show me:
1. Your plan (files to change, approach)
2. Pseudocode for complex logic
3. Any assumptions you're making

Don't write any real code until I approve."

### Strategy 3: Scope Anchoring
"Your scope for this session is ONLY:
- Files: [list specific files]
- Task: [specific task]
- Do NOT touch: [list exclusions]

If you think something outside this scope needs changing,
tell me instead of changing it."

### Strategy 4: Test-First Safety Net
"Before making any implementation changes:
1. Run the existing test suite
2. Save the results
3. After your changes, run tests again
4. If any previously-passing test now fails, revert your last change"

### Strategy 5: Git Stash Workflow
"Before starting, create a safety checkpoint:
git stash push -m 'pre-agent-checkpoint'

If anything goes wrong, we can recover with:
git stash pop"
```

### The 3-Strike Rule

```markdown
## When to Stop Using the Agent for a Task

Strike 1: Agent's first attempt doesn't work
→ Provide more context, clarify requirements
→ Try again

Strike 2: Agent's second attempt still wrong
→ Show the agent what's wrong specifically
→ Paste the expected vs actual behavior
→ Try one more time

Strike 3: Agent fails a third time
→ Stop using the agent for this specific task
→ Code it manually
→ Document why the agent struggled (for future reference)

Exception: If each attempt is getting CLOSER to correct,
continue iterating. The 3-strike rule is for when the
agent is going in circles or getting worse.
```

---

## Multi-Agent and Parallel Workflows

### When to Use Multiple Agents

```markdown
### Parallel Agent Workflows

Scenario: Building a Full-Stack Feature

Agent 1 (Backend):                Agent 2 (Frontend):
┌─────────────────┐              ┌──────────────────┐
│ Database schema  │              │ Component design  │
│ API endpoints    │              │ UI implementation │
│ Service logic    │              │ State management  │
│ Backend tests    │              │ Frontend tests    │
└────────┬────────┘              └────────┬─────────┘
         │                                │
         └──────────┬─────────────────────┘
                    ▼
              Integration
              ┌───────────┐
              │ Wire up   │
              │ E2E tests │
              │ Final QA  │
              └───────────┘
```

### Multi-Agent Patterns

#### Pattern 1: Divide by Layer

```markdown
Use separate agent sessions for:
- Database/migration work
- Backend API/services
- Frontend components
- Testing

Each agent gets focused context for its domain.
```

#### Pattern 2: Divide by Feature

```markdown
For large features, split sub-features across agents:
- Agent 1: User authentication
- Agent 2: User profile management
- Agent 3: Notification system

Coordinate through shared interface definitions.
```

#### Pattern 3: Specialist Agents

```markdown
- Code Agent: Writes implementation code
- Test Agent: Writes tests and verifies coverage
- Review Agent: Reviews code for quality/security
- Docs Agent: Updates documentation

Run sequentially: Implement → Test → Review → Document
```

#### Pattern 4: Draft and Refine

```markdown
- Agent 1: Fast draft implementation (prioritize speed)
- Agent 2: Review and refine (prioritize quality)

Agent 1 creates initial implementation quickly.
Agent 2 reviews it critically and improves.
```

### Coordination Between Agents

```markdown
## Interface Contract
When splitting work across agents, define contracts:

### Shared Types (types.ts)
Both agents reference the same type definitions.
Define these FIRST before parallel work begins.

### API Contract
```typescript
// Agreed-upon API interface between frontend and backend
interface ProductSearchRequest {
  query: string;
  filters: {
    category?: string;
    priceMin?: number;
    priceMax?: number;
  };
  sort: 'relevance' | 'price_asc' | 'price_desc';
  page: number;
  limit: number;
}

interface ProductSearchResponse {
  products: Product[];
  total: number;
  page: number;
  totalPages: number;
}
```

### Integration Points
Document where the two sides connect:
- Endpoint: POST /api/products/search
- Request format: ProductSearchRequest
- Response format: ProductSearchResponse
- Error format: { error: string, code: number }
```

---

## Agent-Driven CI/CD and Automation

### AI Agent in CI Pipeline

```yaml
# .github/workflows/ai-agent.yml
name: AI Agent Tasks

on:
  issues:
    types: [labeled]
  pull_request:
    types: [opened, synchronize]

jobs:
  # AI reviews pull requests
  ai-review:
    if: github.event_name == 'pull_request'
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0

      - name: AI Code Review
        env:
          ANTHROPIC_API_KEY: ${{ secrets.ANTHROPIC_API_KEY }}
        run: |
          # Use Claude Code in headless mode for PR review
          claude --print "Review the changes in this PR.
          Check for: bugs, security issues, performance,
          pattern violations, missing tests.
          Format as PR review comments." \
          | gh pr review ${{ github.event.pull_request.number }} \
            --body "$(cat)"

  # AI implements simple issues
  ai-implement:
    if: |
      github.event_name == 'issues' &&
      contains(github.event.label.name, 'ai-ok')
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - name: AI Implementation
        env:
          ANTHROPIC_API_KEY: ${{ secrets.ANTHROPIC_API_KEY }}
        run: |
          ISSUE_BODY=$(gh issue view ${{ github.event.issue.number }} --json body -q .body)
          claude --print "Implement the following issue:
          $ISSUE_BODY

          Follow the project's CLAUDE.md guidelines.
          Create a feature branch and commit the changes."
```

### Automated Agent Tasks

```markdown
## Tasks Suitable for Autonomous Agents

### High Confidence (Low Risk)
- Generate boilerplate code from templates
- Add TypeScript types to untyped code
- Write unit tests for existing functions
- Update documentation after code changes
- Fix linting/formatting issues
- Add error handling to uncovered paths

### Medium Confidence (Medium Risk)
- Implement features from detailed specs
- Fix bugs with clear reproduction steps
- Migrate code to new API versions
- Refactor well-tested modules
- Add integration tests

### Requires Supervision (Higher Risk)
- Implement features with ambiguous requirements
- Refactor untested code
- Database migrations
- Authentication/authorization changes
- Performance optimization
- Security-sensitive code
```

### Agent Hooks and Triggers

```markdown
## Useful Agent Automation Triggers

### On Pull Request
- Auto-review for common issues
- Check for test coverage on changed files
- Verify documentation is updated
- Flag security-sensitive changes

### On Issue Creation
- Auto-triage based on labels
- Suggest implementation approach
- Estimate complexity

### On Test Failure
- Agent analyzes failure
- Suggests fix
- Creates fix PR (if "ai-ok" labeled)

### On Dependency Update
- Check for breaking changes
- Update code for new API
- Run compatibility tests
```

---

## Debugging with Agents

### Effective Debugging Prompts

#### Symptom-Based Debugging

```
I'm seeing [symptom/error].

Environment: [dev/staging/prod]
Frequency: [always/sometimes/rare]
Started: [when it started or what changed]

Error output:
```
[paste error]
```

Steps to reproduce:
1. [step 1]
2. [step 2]

Files likely involved:
- [file 1]
- [file 2]

Investigate the root cause. Don't fix yet — just explain
what's happening and why.
```

#### Log-Based Debugging

```
Here are the relevant logs:
```
[paste logs]
```

The expected flow is:
1. [step 1]
2. [step 2]
3. [step 3]

Something goes wrong between steps [X] and [Y].

Analyze the logs, identify the issue, and explain the root cause.
```

#### Performance Debugging

```
[Feature/endpoint] is slow.

Expected response time: [X]ms
Actual response time: [Y]ms

Current implementation:
[paste or reference code]

Profile data (if available):
[paste]

Identify bottlenecks and suggest optimizations.
Rank suggestions by expected impact.
Don't implement yet.
```

### Debug Workflow with Agent

```
┌──────────────────────────────────────────────────────────┐
│                 Agent Debug Workflow                       │
│                                                           │
│  1. Describe ──▶ Agent reads code ──▶ Agent hypothesizes  │
│                                                           │
│  2. Agent adds diagnostic logging/output                  │
│                                                           │
│  3. You reproduce ──▶ Share output with agent             │
│                                                           │
│  4. Agent narrows down ──▶ Proposes root cause            │
│                                                           │
│  5. You confirm ──▶ Agent implements minimal fix          │
│                                                           │
│  6. Agent writes regression test                          │
│                                                           │
│  7. All tests pass ──▶ Commit fix                         │
└──────────────────────────────────────────────────────────┘
```

---

## Project-Type Specific Strategies

### Web Application (Full-Stack)

```markdown
## Agent Strategy: Full-Stack Web App

### Context File Structure
CLAUDE.md should include:
- Frontend framework and routing approach
- Backend framework and API patterns
- Database ORM and migration approach
- Authentication/authorization pattern
- State management approach
- Styling system (CSS modules, Tailwind, styled-components)

### Recommended Agent Workflow
1. Agent builds backend first (API, database, services)
2. Agent creates API tests to verify backend
3. Agent builds frontend components
4. Agent wires frontend to backend
5. Agent adds E2E tests

### Key Prompts
Backend: "Create a REST endpoint following our pattern in [file].
Include validation, error handling, and tests."

Frontend: "Create a component that calls [endpoint].
Handle loading, error, and empty states.
Follow our component pattern in [file]."

### Common Pitfalls
- Agent mixing frontend/backend patterns
- Inconsistent API response formats
- Missing loading/error states in UI
- Not reusing existing components
```

### Mobile Application (React Native / Flutter)

```markdown
## Agent Strategy: Mobile App

### Context File Must Include
- Platform-specific considerations (iOS/Android)
- Navigation library and patterns
- State management approach
- Offline-first requirements
- Push notification setup
- Deep linking configuration

### Recommended Agent Workflow
1. Agent creates shared components/screens
2. Agent implements navigation flow
3. Agent adds platform-specific code separately
4. Agent handles offline storage
5. Agent adds tests (unit + component)

### Key Prompts
"Create a screen component for [feature].
- Must work on both iOS and Android
- Handle safe area insets
- Support both portrait and landscape
- Follow our navigation pattern in [file]"

### Common Pitfalls
- Agent ignoring platform differences
- Not handling keyboard avoidance
- Missing accessibility labels
- Ignoring offline scenarios
```

### CLI Tool / Library

```markdown
## Agent Strategy: CLI Tool or Library

### Context File Must Include
- Target Node.js / runtime version
- Public API surface and versioning policy
- Argument parsing approach
- Output formatting expectations
- Error code conventions
- Supported platforms

### Recommended Agent Workflow
1. Agent defines types/interfaces first
2. Agent implements core logic with unit tests
3. Agent adds CLI argument handling
4. Agent creates user-facing help text
5. Agent adds integration tests

### Key Prompts
"Implement the [command] subcommand.
- Parse arguments: [list]
- Output format: [JSON/table/text]
- Exit codes: 0 = success, 1 = user error, 2 = system error
- Follow the pattern of the existing [command] subcommand"

### Common Pitfalls
- Agent adding unnecessary interactive prompts
- Not handling stdin/stdout/stderr correctly
- Missing exit codes for error scenarios
- Over-engineering the argument parser
```

### Microservices

```markdown
## Agent Strategy: Microservices

### Context File Must Include
- Service boundaries and responsibilities
- Inter-service communication (REST, gRPC, events)
- Shared contracts/schemas
- Service discovery approach
- Observability requirements (logging, tracing, metrics)
- Deployment strategy (Kubernetes, serverless)

### Recommended Agent Workflow
1. Define service contract (API spec / proto / event schema)
2. Agent implements single service at a time
3. Agent adds health checks and observability
4. Agent creates contract tests
5. Repeat for next service
6. Agent creates integration tests across services

### Key Prompts
"Implement the [service-name] service.
Contract: [paste OpenAPI/proto spec]
Must include:
- Health check endpoint (/health)
- Structured JSON logging
- OpenTelemetry tracing
- Graceful shutdown handling
- Follow the pattern of [existing-service]"

### Common Pitfalls
- Agent creating tight coupling between services
- Missing retry/circuit-breaker patterns
- Not handling eventual consistency
- Skipping health checks and observability
```

### Data Pipeline / ETL

```markdown
## Agent Strategy: Data Pipeline

### Context File Must Include
- Data sources and sinks
- Processing framework (Apache Beam, Spark, custom)
- Schema definitions
- Idempotency requirements
- Error handling and dead letter queues
- Scheduling/orchestration tool

### Recommended Agent Workflow
1. Agent defines data models and schemas
2. Agent implements extraction logic
3. Agent implements transformation logic with validation
4. Agent implements loading logic
5. Agent adds monitoring and alerting
6. Agent creates test fixtures with sample data

### Key Prompts
"Create a pipeline step that transforms [input format] to [output format].
Must:
- Handle malformed records (log and skip, don't fail)
- Be idempotent (safe to re-run)
- Include schema validation
- Track metrics: records processed, errors, latency"

### Common Pitfalls
- Agent not handling malformed data
- Missing idempotency
- Not considering data volume (memory issues)
- Skipping dead letter queue for failed records
```

---

## Agent Governance for Teams

### Team Agent Policy Template

```markdown
# AI Agent Usage Policy

## Approved Tools
| Tool | Approved Use | Restrictions |
|------|-------------|--------------|
| [Agent Name] | Feature development, bug fixes | No production access |
| [Agent Name] | Code review, testing | Read-only mode for review |

## Permission Levels by Role
| Role | Agent Mode | Approval Needed |
|------|-----------|-----------------|
| Junior Developer | Supervised | All changes reviewed |
| Senior Developer | Semi-autonomous | Self-review + PR review |
| Tech Lead | Autonomous (sandboxed) | PR review for shared code |
| CI/CD Pipeline | Headless, scoped | Automated checks only |

## Mandatory Practices
1. All agent-generated code must pass CI checks
2. Security-sensitive code requires human review
3. Database migrations require tech lead approval
4. Agent session logs retained for [period]
5. New dependencies require team approval

## Prohibited Actions
- Agent access to production databases
- Agent deployment without human approval
- Agent modification of CI/CD pipelines without review
- Sharing credentials with agent tools
```

### Code Ownership with Agents

```markdown
## Who Owns Agent-Generated Code?

### Principle: You Own What You Commit

The person who:
- Prompted the agent → Responsible for the prompt quality
- Reviewed the output → Responsible for catching issues
- Committed the code → Responsible for the code
- Approved the PR → Responsible for quality gate

### Review Standards
Agent-generated code gets the SAME review standards as human code.
No "the AI wrote it" exemptions.

### Attribution
In commit messages or PR descriptions, note AI assistance:
"Implemented with AI agent assistance"
This is for transparency, not reduced accountability.
```

### Onboarding Team Members to Agents

```markdown
## Agent Onboarding Path

### Week 1: Observer Mode
- Watch experienced team member use agent
- Read project's agent configuration (CLAUDE.md)
- Understand permission levels and safety nets

### Week 2: Supervised Practice
- Use agent for small tasks with mentor oversight
- Practice prompt techniques
- Learn to verify agent output

### Week 3: Independent with Review
- Use agent independently
- All work goes through PR review
- Document effective prompts for team

### Week 4: Standard Workflow
- Full agent access per role permissions
- Contribute to prompt library
- Mentor new team members
```

---

## Cost Management

### Understanding Agent Costs

```
Cost Components:
┌─────────────────────────────────────────────────────────────┐
│                                                              │
│  Input Tokens (what you send)                                │
│  ├── System prompt / project context (CLAUDE.md)             │
│  ├── Conversation history                                    │
│  ├── File contents read by agent                             │
│  ├── Command output                                          │
│  └── Your messages                                           │
│                                                              │
│  Output Tokens (what agent produces)                         │
│  ├── Agent reasoning/thinking                                │
│  ├── Generated code                                          │
│  ├── Tool calls (commands, edits)                            │
│  └── Explanations                                            │
│                                                              │
│  Cost = (Input Tokens × Input Rate)                          │
│       + (Output Tokens × Output Rate)                        │
│                                                              │
│  Agent sessions use MORE tokens than chat because of:        │
│  - File reads (full file content as input)                   │
│  - Command outputs (test results, build logs)                │
│  - Multiple tool call rounds                                 │
│  - Conversation history accumulation                         │
└─────────────────────────────────────────────────────────────┘
```

### Cost Optimization Strategies

```markdown
## Reducing Agent Costs

### Strategy 1: Concise Context Files
- Keep CLAUDE.md focused (patterns + rules, not documentation)
- Reference files by path instead of pasting content
- Let the agent read files on-demand

### Strategy 2: Session Management
- Start new sessions for unrelated tasks (don't carry context)
- Use session summaries for continuations (compact context)
- Break large tasks into focused sessions

### Strategy 3: Prompt Efficiency
❌ "Read all the files in src/ and understand the architecture"
✅ "Read src/api/routes/users.ts for our API pattern"

❌ "Look at everything and suggest improvements"
✅ "Check src/auth/login.ts for security issues"

### Strategy 4: Model Selection
Use appropriate model tiers:
- Quick tasks (formatting, simple edits) → Smaller/faster model
- Complex tasks (architecture, debugging) → Larger model
- Code review → Medium model

### Strategy 5: Batching
Instead of many small requests:
❌ "Add type to function A" then "Add type to function B" then...
✅ "Add TypeScript types to all functions in src/utils/"

### Strategy 6: Efficient Tool Use
- Point agent to specific files (don't let it search broadly)
- Provide relevant error messages directly
- Use targeted grep/search instead of reading many files
```

### Cost Budgeting for Teams

```markdown
## Team Cost Budget Template

### Monthly Budget Allocation
| Category | % of Budget | Notes |
|----------|-------------|-------|
| Feature development | 50% | Primary agent use |
| Bug fixes | 15% | Investigation + fix |
| Code review | 15% | PR review automation |
| Testing | 10% | Test generation |
| Documentation | 5% | Doc generation |
| Exploration/learning | 5% | Team learning |

### Cost Tracking
Track per-developer and per-task:
- Tokens used per feature
- Cost per bug fix
- Cost per PR review
- Identify high-cost patterns to optimize

### Cost Alerts
Set alerts at:
- 50% of monthly budget → Review usage patterns
- 75% of monthly budget → Restrict to essential tasks
- 90% of monthly budget → Manager approval required

### ROI Calculation
Value generated = (Developer hours saved × hourly rate)
Cost = Total token costs + tool subscription
ROI = (Value generated - Cost) / Cost × 100%

Track this monthly to justify and optimize spend.
```

---

## Measuring Agent Effectiveness

### Metrics to Track

```markdown
## Agent Effectiveness Metrics

### Productivity Metrics
| Metric | How to Measure | Target |
|--------|---------------|--------|
| Tasks completed/day | Task tracker | Baseline + 30% |
| Lines of code/day | Git stats | Not a goal (quality > quantity) |
| Time to first working version | Timer | Baseline - 40% |
| Iteration count per feature | Count prompt cycles | < 5 major iterations |

### Quality Metrics
| Metric | How to Measure | Target |
|--------|---------------|--------|
| Bugs found in review | PR comments | < 3 per PR |
| Test coverage of new code | Coverage tool | > 80% |
| CI pass rate | CI dashboard | > 90% first try |
| Production incidents | Incident tracker | No increase |
| Security issues found | Security scan | Zero critical |

### Efficiency Metrics
| Metric | How to Measure | Target |
|--------|---------------|--------|
| Agent accuracy (accepted vs rejected) | Track accept/reject | > 70% accepted |
| Context switches | Self-report | Reduced |
| Prompt refinement count | Count edits | < 3 per task |
| Time spent reviewing AI code | Timer | < 30% of dev time |
```

### Tracking Template

```markdown
## Weekly Agent Effectiveness Report

### Week of: [Date]
### Developer: [Name]

### Summary
- Tasks attempted with agent: [Count]
- Tasks completed with agent: [Count]
- Tasks where agent wasn't helpful: [Count]

### Best Agent Uses This Week
1. [Task]: [Why it worked well]
2. [Task]: [Why it worked well]

### Agent Struggles This Week
1. [Task]: [What went wrong, what you did instead]
2. [Task]: [What went wrong, what you did instead]

### Effective Prompts (Add to Library)
- [Prompt description]: [Link or text]

### Time Allocation
- Writing prompts: [%]
- Reviewing AI output: [%]
- Manual coding: [%]
- Testing/debugging: [%]
```

---

## Common Pitfalls and Solutions

### Pitfall 1: Over-Trusting Agent Output

```markdown
Problem: Accepting agent code without thorough review.

Symptoms:
- Subtle bugs in production
- Code that works but doesn't match project patterns
- Security vulnerabilities
- Unnecessary complexity

Solution:
- Treat agent output like a junior developer's PR
- Always read every line before accepting
- Run tests and verify manually
- Check for pattern consistency
```

### Pitfall 2: Under-Specifying Context

```markdown
Problem: Not giving the agent enough context about patterns and constraints.

Symptoms:
- Agent invents new patterns instead of following existing ones
- Different coding styles across files
- Agent uses wrong libraries or approaches

Solution:
- Maintain comprehensive CLAUDE.md / .cursorrules
- Reference existing code as examples
- Be explicit about constraints
- Include "do not" rules
```

### Pitfall 3: Too Much Autonomy Too Soon

```markdown
Problem: Giving agent full autonomy on unfamiliar codebase.

Symptoms:
- Large, hard-to-review changes
- Breaking changes to working code
- Unnecessary refactoring mixed with features

Solution:
- Start with supervised mode
- Increase autonomy gradually
- Use incremental/phased implementation
- Set clear scope boundaries per session
```

### Pitfall 4: Context Window Exhaustion

```markdown
Problem: Long sessions where agent loses track of earlier context.

Symptoms:
- Agent contradicts its own earlier decisions
- Repeating mistakes already corrected
- Declining code quality over session

Solution:
- Keep sessions focused (one feature per session)
- Start new sessions with explicit context summary
- Use persistent context files (CLAUDE.md)
- Break large tasks into smaller, session-sized pieces
```

### Pitfall 5: Fighting the Agent

```markdown
Problem: Trying to force the agent to implement your exact mental model
         through increasingly specific prompts.

Symptoms:
- More time prompting than coding
- Frustration with agent "not understanding"
- Many rejected outputs

Solution:
- If the agent struggles after 3 attempts, code it manually
- Some tasks are faster to do yourself
- Agent is a tool, not a replacement — know when to switch
- Consider if your approach might have issues the agent is flagging
```

### Pitfall 6: Not Learning from Agent Output

```markdown
Problem: Using agent as a black box without understanding its code.

Symptoms:
- Can't debug agent-generated code
- Can't explain code in review
- Technical debt from code nobody understands

Solution:
- Read every line and understand it
- Ask agent to explain non-obvious decisions
- If you can't understand it, ask for a simpler approach
- Use agent as a learning tool, not just a code generator
```

---

## Advanced Agent Patterns

### Pattern: Specification-Driven Development

```markdown
## Flow: Spec → Generate → Validate → Refine

1. Write detailed spec (human)
2. Generate implementation (agent)
3. Generate tests from spec (agent)
4. Run tests to validate implementation (agent)
5. Fix any failures (agent)
6. Human review final output

This ensures implementation matches spec,
not just the agent's interpretation.
```

### Pattern: Test-First with Agent

```markdown
## Flow: Test → Implement → Verify

1. "Write tests for this feature spec: [spec]"
   → Agent writes comprehensive tests
   → Human reviews tests match requirements

2. "Now implement the feature to make all tests pass"
   → Agent implements
   → Tests verify correctness

3. "All tests pass. Review for edge cases we missed."
   → Agent suggests additional tests
   → Implement if needed
```

### Pattern: Adversarial Review

```markdown
## Flow: Build → Attack → Defend

1. Agent 1 (Builder): Implements the feature
2. Agent 2 (Reviewer): Tries to find bugs, security issues,
   performance problems in the implementation
3. Agent 1 (Builder): Fixes issues found
4. Repeat until Agent 2 finds no more issues

Prompt for Agent 2:
"Act as a critical code reviewer. Your job is to find problems.
Review this code and identify:
- Bugs that would cause issues in production
- Security vulnerabilities an attacker could exploit
- Performance issues under load
- Edge cases that aren't handled
Be thorough and adversarial."
```

### Pattern: Architecture-First

```markdown
## Flow: Architect → Approve → Implement → Review

1. Agent as Architect:
   "Design the architecture for [feature].
   Don't write code — create:
   - Component diagram
   - Data flow
   - File structure
   - Interface definitions
   - Key decisions with rationale"

2. Human reviews architecture

3. Agent as Implementer:
   "Implement the architecture we designed.
   Follow it exactly. Don't deviate."

4. Human reviews implementation against architecture
```

### Pattern: Migration Agent

```markdown
## For Codebase Migrations

"We're migrating from [old] to [new].

Phase 1: Analyze
- Scan all usage of [old pattern]
- Categorize by complexity (simple/medium/complex)
- List all affected files

Phase 2: Migrate Simple Cases
- Convert straightforward usages
- Run tests after each batch
- Report progress

Phase 3: Migrate Medium Cases
- Convert with human review per case
- May need design decisions

Phase 4: Migrate Complex Cases
- Present each case for discussion
- Implement after approval

Phase 5: Cleanup
- Remove old dependencies
- Update documentation
- Final full test run"
```

---

## Agent Output Validation

### Automated Validation Pipeline

```
┌──────────────────────────────────────────────────────────────────────┐
│                Agent Output Validation Pipeline                       │
│                                                                       │
│  Agent Output ──▶ Static Analysis ──▶ Test Execution ──▶ Security    │
│                        │                    │               Scan      │
│                        ▼                    ▼               │         │
│                   ┌─────────┐        ┌──────────┐          ▼         │
│                   │ Linting │        │ Unit     │    ┌──────────┐    │
│                   │ Types   │        │ Integr.  │    │ SAST     │    │
│                   │ Format  │        │ Coverage │    │ Deps     │    │
│                   └────┬────┘        └────┬─────┘    │ Secrets  │    │
│                        │                  │          └────┬─────┘    │
│                        ▼                  ▼               ▼          │
│                   ┌─────────────────────────────────────────────┐    │
│                   │           Human Review                      │    │
│                   │  (Only if all automated checks pass)        │    │
│                   └─────────────────────────────────────────────┘    │
└──────────────────────────────────────────────────────────────────────┘
```

### Validation Script

```bash
#!/bin/bash
# validate-agent-output.sh
# Run this after agent makes changes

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
```

### Code Quality Checks for Agent Output

```markdown
## Automated Quality Gates

### Gate 1: Syntax and Types
- TypeScript strict mode compiles without errors
- No implicit 'any' types introduced
- All imports resolve correctly
- No circular dependencies introduced

### Gate 2: Style and Consistency
- Linter passes with zero warnings
- Code formatting matches project style
- Naming conventions followed
- File organization matches project structure

### Gate 3: Functionality
- All existing tests pass (regression)
- New code has tests (coverage > 80%)
- Integration tests pass
- Build succeeds without warnings

### Gate 4: Security
- No secrets in code or config
- No known vulnerable dependencies introduced
- Input validation present on all external inputs
- No SQL injection, XSS, or CSRF vulnerabilities
- Authentication/authorization checks in place

### Gate 5: Performance
- No N+1 query patterns
- No unnecessary re-renders (React)
- Bundle size not significantly increased
- No blocking operations in hot paths

### Gate 6: Agent-Specific
- No hallucinated imports (packages that don't exist)
- No deprecated API usage
- No patterns that conflict with project standards
- No unnecessary complexity or over-engineering
- No duplicate code that should use existing utilities
```

### Manual Review Checklist for Agent Code

```markdown
## Human Review Checklist

### Understanding
□ I can explain every line of the generated code
□ I understand why this approach was chosen
□ I can identify what edge cases are handled

### Correctness
□ Logic matches the requirements
□ Error cases are handled properly
□ Boundary conditions are correct
□ Race conditions are avoided (if concurrent)

### Integration
□ Follows existing codebase patterns exactly
□ Uses existing utilities and helpers
□ Doesn't duplicate existing functionality
□ Imports are from correct paths

### Smell Test
□ No unnecessary abstraction layers
□ No over-engineering for current requirements
□ No "clever" code that's hard to maintain
□ No commented-out code blocks
□ No leftover debug statements
```

---

## Comprehensive Prompt Library

### Database and Schema

```
## Generate Database Migration
"Create a database migration for [feature].

Current schema:
[paste relevant tables]

New requirements:
- [requirement 1]
- [requirement 2]

Rules:
- Use [Prisma/Knex/raw SQL] syntax
- Include both up and down migration
- Add appropriate indexes
- Use nullable columns for new fields (backward compatible)
- Follow naming convention: [snake_case/camelCase]"

## Optimize Database Query
"This query is slow:
[paste query]

Table sizes: [approximate row counts]
Current indexes: [list]
Expected result set size: [approximate]

Optimize the query. Explain:
1. Why it's slow
2. What indexes to add
3. The optimized query
4. Expected improvement"

## Design Database Schema
"Design a database schema for [feature].

Requirements:
- [entity 1] with fields: [list]
- [entity 2] with fields: [list]
- Relationships: [describe]

Constraints:
- Use [database type]
- Follow our naming conventions in [reference]
- Include audit fields (created_at, updated_at)
- Add appropriate indexes for [expected query patterns]"
```

### API Development

```
## Generate API Endpoint
"Create a [GET/POST/PUT/DELETE] endpoint for [resource].

Existing API pattern:
[paste example endpoint]

Requirements:
- Path: [/api/v1/...]
- Authentication: [required/optional]
- Request body: [describe]
- Response: [describe]
- Validation: [rules]
- Error responses: [list]

Include: route handler, validation middleware, service function, tests."

## Generate API Documentation
"Document the following API endpoints:
[list endpoints]

For each endpoint, generate:
- Method and path
- Description
- Authentication requirements
- Request parameters/body with types
- Response format with examples
- Error responses
- Rate limiting info

Format as: [OpenAPI/Markdown/JSON]"

## API Versioning Migration
"We need to migrate from v1 to v2 of [endpoint].

v1 behavior: [describe]
v2 requirements: [describe]
Breaking changes: [list]

Create:
1. v2 endpoint implementation
2. v1 compatibility layer (if needed)
3. Migration guide for API consumers
4. Tests for both versions"
```

### Frontend Components

```
## Generate Form Component
"Create a form component for [purpose].

Fields:
- [field 1]: [type], [validation rules]
- [field 2]: [type], [validation rules]

Behavior:
- Use [React Hook Form/Formik/native]
- Show inline validation errors
- Handle submission loading state
- Handle submission error state
- [Submit action/endpoint]

Follow our form pattern in [reference file].
Use our existing Input, Button, ErrorMessage components."

## Generate Data Table Component
"Create a data table component for [entity list].

Features:
- Sortable columns: [list]
- Filterable by: [fields]
- Pagination: [cursor/offset] based
- Row actions: [list actions]
- Empty state message
- Loading skeleton

Data source: [endpoint]
Follow our table pattern in [reference file]."

## Responsive Layout
"Create a responsive layout for [page/feature].

Breakpoints:
- Mobile (< 640px): [layout description]
- Tablet (640-1024px): [layout description]
- Desktop (> 1024px): [layout description]

Must use: [Tailwind/CSS Grid/Flexbox]
Follow our layout pattern in [reference file]."
```

### Testing

```
## Generate Comprehensive Test Suite
"Write tests for [file/module].

Test framework: [Vitest/Jest/etc.]
Existing test pattern: [reference file]

Generate tests for:
1. Happy path (normal usage)
2. Edge cases (empty input, max values, special characters)
3. Error cases (invalid input, network failure, timeout)
4. Integration (interaction with dependencies)

Mocking approach: [vi.mock/jest.mock/etc.]
Target coverage: 80%+

For each test:
- Clear description of what's being tested
- Arrange/Act/Assert pattern
- Only test one thing per test"

## Generate E2E Tests
"Write E2E tests for [user flow].

Framework: [Playwright/Cypress/etc.]
Flow:
1. [Step 1]
2. [Step 2]
3. [Expected result]

Include:
- Happy path
- Error states (network down, invalid data)
- Accessibility checks
- Screenshot comparison (if applicable)

Follow our E2E pattern in [reference file]."

## Generate Test Fixtures
"Create test fixtures for [entity/feature].

Data requirements:
- [N] valid [entities] with varied data
- [N] invalid [entities] (for error testing)
- Edge cases: [empty, max length, special chars, etc.]

Format: [TypeScript objects / JSON / Factory functions]
Follow our fixture pattern in [reference file]."
```

### DevOps and Infrastructure

```
## Generate Docker Configuration
"Create Docker setup for [project type].

Requirements:
- Development Dockerfile (with hot reload)
- Production Dockerfile (optimized, multi-stage)
- docker-compose.yml with:
  - App service
  - Database service ([type])
  - [Other services: Redis, etc.]
- .dockerignore

Must:
- Follow security best practices (non-root user, minimal base image)
- Use build caching effectively
- Include health checks"

## Generate CI/CD Pipeline
"Create a CI/CD pipeline for [project].

Platform: [GitHub Actions/GitLab CI/etc.]

Pipeline stages:
1. Lint and type check
2. Unit tests
3. Integration tests
4. Build
5. Security scan
6. Deploy to [staging/production]

Requirements:
- Run on PRs and pushes to main
- Cache dependencies
- Parallel test execution
- Deploy only on main branch
- Include rollback mechanism"

## Generate Monitoring Setup
"Set up monitoring for [application].

Requirements:
- Health check endpoint
- Request logging (structured JSON)
- Error tracking integration ([Sentry/Datadog/etc.])
- Custom metrics: [list]
- Alert rules: [list thresholds]

Follow our logging pattern in [reference file].
Use [Winston/Pino/etc.] for logging."
```

### Documentation Generation

```
## Generate Technical Documentation
"Generate technical documentation for [module/feature].

From the source code in [directory], create:
1. Architecture overview
2. Module descriptions
3. Key function documentation
4. Data flow diagrams (ASCII)
5. Configuration options
6. Environment variables

Format: Markdown
Audience: Developers joining the team"

## Generate API Consumer Guide
"Create a guide for consuming our API.

Endpoints to document: [list or reference]

Include:
1. Authentication setup
2. Common request patterns with examples (curl + JavaScript)
3. Error handling guide
4. Rate limiting information
5. Pagination guide
6. Webhook setup (if applicable)
7. Troubleshooting common issues

Audience: Third-party developers"
```

---

## Case Studies

### Case Study 1: Building a REST API with Agent

```markdown
## Scenario
Team of 2 developers building a REST API for a task management app.

## Approach
- Used Claude Code for backend development
- CLAUDE.md defined all patterns upfront
- Agent worked in semi-autonomous mode

## Workflow
1. Defined API spec (OpenAPI) manually
2. Agent generated route handlers from spec
3. Agent generated Prisma schema from spec
4. Agent wrote service layer following defined patterns
5. Agent generated comprehensive test suite
6. Human reviewed all output
7. Agent fixed review feedback

## Results
- 12 endpoints implemented in 1 day (vs estimated 3 days)
- 94% test coverage
- 2 bugs found in review (edge cases)
- All code followed project patterns

## Lessons Learned
- Upfront API spec was critical
- Agent excelled at repetitive CRUD patterns
- Custom business logic needed more guidance
- Tests generated by agent caught bugs agent created
```

### Case Study 2: Frontend Feature Development

```markdown
## Scenario
Adding dashboard analytics to a Next.js application.

## Approach
- Used Cursor Agent for frontend
- Provided design mockups as reference
- Agent worked in supervised mode (phased)

## Workflow
Phase 1: Agent created component structure (shells only)
Phase 2: Agent implemented chart components with Recharts
Phase 3: Agent added data fetching with React Query
Phase 4: Agent implemented responsive layout
Phase 5: Agent wrote Storybook stories + tests
Phase 6: Human polished visual details

## Results
- 8 components implemented in 2 days (vs estimated 5 days)
- Responsive across breakpoints
- 3 visual adjustments needed after review
- All accessibility standards met

## Lessons Learned
- Agent struggled with pixel-perfect design
- Agent excelled at data fetching patterns
- Providing one example component was enough for consistency
- Agent over-engineered state management (had to simplify)
```

### Case Study 3: Legacy Code Bug Fix

```markdown
## Scenario
Critical bug in a 5-year-old Express.js application with minimal tests.

## Approach
- Used Claude Code for investigation and fix
- Agent worked in supervised mode (careful)

## Workflow
1. Described symptoms to agent
2. Agent explored codebase and identified 3 possible causes
3. Agent added diagnostic logging to narrow down
4. Reproduced with logs → Agent identified root cause
5. Agent proposed minimal fix
6. Agent wrote regression test FIRST
7. Agent applied fix, test passed
8. Agent checked for similar patterns elsewhere (found 2 more)

## Results
- Root cause identified in 30 minutes (vs 2 hours estimated)
- Fix was 4 lines of code
- Found 2 related issues proactively
- Added 5 regression tests

## Lessons Learned
- Agent's ability to quickly scan large codebases is valuable
- Diagnostic logging approach worked better than guessing
- "Find similar patterns" prompt caught related bugs
- Writing test FIRST ensured fix was correct
```

### Case Study 4: Database Migration with Agent

```markdown
## Scenario
Migrating a PostgreSQL database schema from a monolith to support
multi-tenant architecture for a SaaS application.

## Approach
- Used Claude Code for migration script generation
- Agent worked in supervised mode with extensive testing
- All migrations tested against copy of production data

## Workflow
1. Documented current schema and target schema for agent
2. Agent analyzed all foreign key dependencies
3. Agent generated migration plan (ordered by dependencies)
4. Agent wrote migration scripts with up/down for each step
5. Agent wrote data migration scripts for existing records
6. Agent created verification queries for each step
7. Each step tested on staging database copy
8. Human reviewed every migration before production

## Results
- 15 migration scripts generated and tested
- Zero data loss during migration
- Rollback scripts tested and verified
- Migration completed in planned maintenance window

## Lessons Learned
- Agent's systematic approach to foreign key ordering prevented issues
- Verification queries after each step caught 2 data integrity problems early
- Agent generated useful rollback scripts that we actually needed once
- Having agent explain each migration step was essential for team confidence
```

### Case Study 5: Multi-Agent CI/CD Pipeline

```markdown
## Scenario
Setting up automated CI/CD with AI-powered code review and test
generation for a team of 8 developers.

## Approach
- Claude Code in headless mode for CI pipeline
- Automated PR reviews
- Automated test suggestions for uncovered code
- Weekly agent-generated quality reports

## Implementation
1. Added AI review step to GitHub Actions (PR trigger)
2. Agent reviews diff and posts comments on PR
3. On "needs-tests" label, agent generates test suggestions
4. Weekly cron job: agent scans for quality issues

## Pipeline Configuration
- PR opened → AI review (comments within 5 minutes)
- PR labeled "ai-ok" → Agent can suggest code changes
- Weekly → Agent scans for untested code, security issues
- Monthly → Agent generates dependency update PRs

## Results
- PR review turnaround: 2 hours → 5 minutes (initial AI review)
- Bugs caught in review increased by 40%
- Test coverage improved from 65% to 82% over 3 months
- Developer satisfaction: 85% found AI reviews helpful

## Lessons Learned
- AI reviews work best as first pass, not replacement for human review
- Team needed to calibrate AI review sensitivity (too many false positives initially)
- Most valuable for catching: missing error handling, type issues, pattern violations
- Least valuable for: business logic correctness, UX decisions
```

---

## Troubleshooting

### Agent Not Following Instructions

```markdown
## Problem: Agent ignores rules in CLAUDE.md / .cursorrules

### Possible Causes
1. Rules are too vague or buried in too much text
2. Conflicting rules
3. Rules are in wrong file location
4. Context window overflow (rules pushed out of context)

### Solutions
1. Move most critical rules to the TOP of the file
2. Use clear, imperative language:
   ❌ "It would be nice if you could use TypeScript"
   ✅ "ALWAYS use TypeScript strict mode. NEVER use 'any' type."
3. Keep the rules file concise (under 500 lines)
4. For critical rules, repeat them in your prompts:
   "Remember: NEVER modify .env files. Follow CLAUDE.md rules."
```

### Agent Produces Inconsistent Code Style

```markdown
## Problem: Generated code doesn't match project style

### Possible Causes
1. No code examples in context
2. Multiple conflicting patterns in codebase
3. Agent defaulting to its training data patterns

### Solutions
1. Always reference a specific file as example:
   "Follow the exact pattern in src/api/routes/users.ts"
2. Include code snippets in your context file:
   "Our API handlers look like this: [paste example]"
3. Use linting and formatting as safety nets:
   "Run prettier and eslint after making changes"
4. Be explicit about style preferences:
   "Use named exports, not default exports"
   "Use arrow functions for components"
```

### Agent Runs Out of Context

```markdown
## Problem: Agent loses track of earlier conversation

### Symptoms
- Agent forgets decisions made earlier
- Code quality declines over time
- Agent asks about things already discussed
- Agent contradicts its own earlier work

### Solutions
1. Start a new session with a summary:
   "New session. Previously we [summary]. Continue with [next task]."
2. Reference persistent files:
   "Refer to CLAUDE.md for project context and
   .claude/session-notes.md for current progress"
3. Keep sessions focused on single tasks
4. Ask agent to save progress regularly:
   "Save your current progress summary to .claude/session-notes.md"
```

### Agent Creates Non-Existent Imports

```markdown
## Problem: Agent imports packages or modules that don't exist

### Why This Happens
- Agent "hallucinates" package names from training data
- Confuses similar packages
- References outdated or renamed packages

### Solutions
1. Tell agent to verify: "Only import packages listed
   in our package.json. If you need a new package,
   tell me first."
2. Run build/typecheck after each change to catch immediately
3. Specify allowed packages: "Only use these packages: [list]"
4. Ask agent to check: "Before importing any new package,
   verify it exists: npm view [package-name]"
```

### Agent Makes Too Many Changes

```markdown
## Problem: Agent modifies files beyond the requested scope

### Why This Happens
- Agent tries to be "helpful" by fixing related issues
- Interprets task too broadly
- Refactors while implementing

### Solutions
1. Explicit scope: "ONLY modify these files: [list].
   Do NOT change any other files."
2. Change budget: "This change should touch no more than
   3 files. If you think more files need changes, ask first."
3. Review before commit: "Show me git diff before committing.
   I'll approve which changes to keep."
4. Incremental approach: "Make ONE change at a time.
   Show me. Wait for approval. Then proceed."
```

### Agent's Tests Always Pass (Weak Tests)

```markdown
## Problem: Agent writes tests that don't actually test anything meaningful

### Symptoms
- Tests pass but bugs still exist
- Tests are just checking that functions don't throw
- No edge case coverage
- Mock everything (tests don't test real behavior)

### Solutions
1. Be specific about what to test:
   "Write tests that verify [specific behavior].
   Include test for: empty input, null, maximum value,
   invalid type, concurrent access."
2. Mutation testing: "After writing tests, intentionally
   break the implementation. Do the tests catch it?"
3. Specify assertion style:
   "Every test must have at least one meaningful assertion.
   'does not throw' is NOT a valid assertion by itself."
4. Review test-to-code ratio:
   "Tests should be roughly the same length as the code
   they test. If tests are much shorter, they're likely
   insufficient."
```

### Performance Issues with Agent

```markdown
## Problem: Agent-generated code is slow

### Common Causes
1. N+1 query patterns (database)
2. Missing indexes
3. Unnecessary re-renders (React)
4. Loading too much data
5. Synchronous operations in async contexts

### Solutions
1. Include performance requirements in prompts:
   "This endpoint must respond in < 200ms with 1000 records"
2. Ask agent to analyze: "Review this code for performance
   issues. Focus on: query patterns, memory usage,
   unnecessary operations."
3. Provide profiling data: "Here's the profile output.
   Optimize the top 3 bottlenecks."
4. Set explicit limits: "Use pagination (max 50 items).
   Use database-side filtering, not application-side."
```

---

## Checklists and Quick References

### Pre-Session Checklist

```
□ Project context file up to date (CLAUDE.md / .cursorrules)
□ Clear task defined with acceptance criteria
□ Relevant existing code identified for reference
□ Permission level set appropriately
□ Git on feature branch (not main)
□ Tests passing before starting
□ Build working before starting
```

### During-Session Checklist

```
□ Reviewing agent output before accepting
□ Running tests after significant changes
□ Staying focused on one task per session
□ Not letting agent scope-creep
□ Asking agent to explain unclear code
□ Checking pattern consistency
□ Committing at logical checkpoints
```

### Post-Session Checklist

```
□ All tests passing
□ Build succeeding
□ Code reviewed (self-review at minimum)
□ No console.log or debug code left
□ No TODO markers left unresolved
□ Documentation updated if needed
□ Changes committed with clear message
□ Effective prompts saved to library
```

### Agent Prompt Quick Reference

```markdown
## Template: Quick Feature
"Add [feature] to [location]. Follow the pattern in [reference file].
Run tests when done."

## Template: Quick Fix
"Fix [bug]: [description]. The issue is in [file/area].
Minimal changes only. Add a regression test."

## Template: Exploration
"I need to understand how [feature] works.
Read the relevant code and explain:
1. The main flow
2. Key decision points
3. Dependencies
Don't make any changes."

## Template: Test Addition
"Add tests for [file/function].
Follow the test patterns in [test reference file].
Cover: happy path, error cases, edge cases.
Target 80%+ coverage for this file."

## Template: Safe Refactor
"Refactor [target] to [goal].
Run existing tests first (save results).
Make changes incrementally.
Verify tests pass after each change.
Do not change behavior — this is a pure refactor."
```

### When NOT to Use an Agent

```
Situation                          Better Approach
─────────────────────────────────────────────────────────────
Quick typo fix                     Fix manually
Single line change                 Edit directly
You know exactly what to write     Type it yourself
Creative/experimental coding       Manual exploration
Highly sensitive code              Human-only development
Performance-critical hot paths     Manual with profiling
Simple file rename/move            IDE refactoring tool
Understanding code you wrote       Read it yourself
```

---

## Related Guides

- **[Planning Guide](./AI-DEVELOPMENT-PLANNING-GUIDE.md)** — How to plan projects and features before using agents
- **[Beginner Guide](./AI-CODING-BEGINNER-GUIDE.md)** — AI fundamentals and first steps
- **[Advanced Guide](./AI-CODING-ADVANCED-GUIDE.md)** — Advanced prompting and workflows
- **[Security Guide](./AI-CODING-SECURITY-GUIDE.md)** — Security practices for AI-generated code
- **[Team Guide](./AI-CODING-TEAM-GUIDE.md)** — Team collaboration with AI tools
