# AI-Assisted Coding: Advanced Guide

Advanced techniques, workflows, and optimization strategies for experienced developers.

## Table of Contents

- [Advanced Prompting Techniques](#advanced-prompting-techniques)
- [Real-World Workflows](#real-world-workflows)
- [Language-Specific Best Practices](#language-specific-best-practices)
- [Task-Specific Patterns](#task-specific-patterns)
- [Agentic AI Workflows](#agentic-ai-workflows)
- [CI/CD Integration](#cicd-integration)
- [DevOps and Infrastructure](#devops-and-infrastructure)
- [Migration and Modernization](#migration-and-modernization)
- [Performance Optimization](#performance-optimization)
- [Architecture and Design](#architecture-and-design)
- [Debugging Complex Issues](#debugging-complex-issues)
- [Prompt Templates Library](#prompt-templates-library)
- [Troubleshooting](#troubleshooting)

---

## Advanced Prompting Techniques

### Chain of Thought Prompting

Guide AI through systematic analysis instead of asking for direct solutions.

**Instead of:**
```
Optimize this database query
```

**Use:**
```
Help me optimize this slow database query. Approach this step by step:

1. Analyze the current query and explain what it's doing
2. Identify performance bottlenecks (missing indexes, N+1, full scans)
3. Suggest specific optimizations with explanations
4. Show the optimized query
5. Explain trade-offs of each optimization

Current query:
[QUERY]

Execution time: 5 seconds
Database: PostgreSQL 15
Table sizes: users (1M rows), orders (10M rows), products (100K rows)
```

### Role-Based Prompting

Assign a specific perspective to get focused analysis.

**Security Review:**
```
Act as a senior security engineer reviewing this authentication code.
Focus on OWASP Top 10 vulnerabilities.
For each issue, explain the attack vector and provide a fix.

[CODE]
```

**Performance Review:**
```
Act as a performance optimization specialist.
Analyze this code for a system handling 10K requests/second.
Identify bottlenecks and suggest improvements with expected impact.

[CODE]
```

**Accessibility Review:**
```
Act as an accessibility expert.
Review this UI component for WCAG 2.1 Level AA compliance.
List issues by severity and provide fixes.

[CODE]
```

**Code Architect:**
```
Act as a software architect reviewing this design.
Evaluate for:
- Separation of concerns
- Testability
- Extensibility
- SOLID principles

Suggest improvements with justification.

[CODE/DESIGN]
```

### Constraint-Based Prompting

Define strict boundaries to get focused solutions.

```
Implement [FEATURE] with these constraints:

MUST:
- Zero external dependencies
- Work in Node.js 18+ and browsers
- Be under 5KB minified
- Support TypeScript with strict mode

MUST NOT:
- Use eval or Function constructor
- Require build step for browser usage
- Block the event loop

PREFER:
- Pure functions over classes
- Explicit over implicit behavior
- Composition over inheritance
```

### Example-Driven Prompting

Show existing patterns for consistent output.

```
I need to implement [NEW FEATURE] following our existing patterns.

Here's a similar feature in our codebase:
[PASTE EXISTING CODE]

Key patterns to follow:
1. Error handling: We wrap all async calls in try/catch and use AppError
2. Validation: We use Zod schemas defined in src/schemas/
3. Logging: We use our logger from src/utils/logger.ts
4. Response format: { success: boolean, data?: T, error?: string }

Now implement [NEW FEATURE] following these same patterns.

Differences from the example:
- This needs to handle [SPECIFIC DIFFERENCE]
- It should also [ADDITIONAL REQUIREMENT]
```

### Comparative Analysis Prompting

Get reasoned recommendations between options.

```
I'm deciding between approaches for implementing real-time updates:

Option A: WebSockets
- Pros: Bidirectional, low latency
- Cons: Connection management, scaling complexity

Option B: Server-Sent Events (SSE)
- Pros: Simpler, works through proxies, auto-reconnect
- Cons: Unidirectional, limited browser connections

Option C: Polling
- Pros: Simplest, works everywhere
- Cons: Latency, server load

Our constraints:
- 5,000 concurrent users expected
- Updates every 1-5 seconds
- Behind AWS ALB
- Team has more REST experience than WebSocket

Which approach do you recommend? Provide detailed comparison covering:
- Implementation complexity
- Scalability
- Operational overhead
- Failure modes
```

### Iterative Refinement Prompting

Build complex solutions step by step.

```
Let's build this feature incrementally:

Step 1: Create the basic data structure
[Review and approve]

Step 2: Add the core logic
[Review and approve]

Step 3: Add error handling
[Review and approve]

Step 4: Add tests
[Review and approve]

After each step, wait for my feedback before proceeding.
```

---

## Real-World Workflows

### Workflow 1: New Feature Implementation

#### Phase 1: Planning (Chat-Based)
```
I need to add a "favorites" feature to our e-commerce app:
- Users can mark products as favorites
- View favorites on a dedicated page
- See favorite count on product cards
- Sync across devices for logged-in users

Tech stack: React 18, TypeScript, Redux Toolkit, Express.js, PostgreSQL

Before coding, help me plan:
1. Database schema changes
2. API endpoints needed
3. Frontend component structure
4. State management approach
5. Potential issues to consider
```

#### Phase 2: Incremental Implementation
```
Step 1: "Generate the PostgreSQL migration for the favorites table
        with user_id, product_id, and created_at"

Step 2: "Create the Express route handler for POST /api/favorites
        with authentication middleware"

Step 3: "Implement the Redux slice for favorites with
        add, remove, and fetch actions"

Step 4: "Build the FavoriteButton component with optimistic updates
        and error recovery"
```

#### Phase 3: Testing and Refinement
```
"Write integration tests for the favorites API endpoints"
"Add error boundary handling for the favorites components"
"What edge cases should I test for the sync functionality?"
```

### Workflow 2: Debugging Complex Issues

#### Step 1: Gather Information
```
Collect before asking AI:
- Full error message and stack trace
- Steps to reproduce
- Environment details
- Recent code changes
- What you've already tried
```

#### Step 2: Structured Problem Description
```
I'm experiencing a race condition in my WebSocket chat app.

Symptom: Messages sometimes appear out of order or duplicate

Environment:
- Node.js 20, Socket.io 4.6
- Redis for pub/sub across 3 server instances
- Behind AWS ALB with sticky sessions

Reproduction:
1. User A sends "Hello" then "World" quickly
2. User B sometimes sees "World" before "Hello"
3. Occasionally "Hello" appears twice

Relevant code:
[PASTE MESSAGE HANDLER]

I've already tried:
- Adding timestamps to messages
- Checking Redis pub/sub order

What's likely causing this? What debugging steps should I take?
```

#### Step 3: Implement Fix Incrementally
```
"Add sequence numbers to messages for client-side ordering"
[Test and verify]
"Implement idempotency keys to prevent duplicates"
[Test and verify]
"Add reconnection handling that requests missed messages"
```

### Workflow 3: Legacy Code Refactoring

#### Step 1: Understand Current State
```
I have a 500-line React class component handling:
- User profile editing
- Avatar upload
- Password change
- Email preferences
- Notification settings

Problems:
- Hard to test (tightly coupled)
- State management is inconsistent
- Violates single responsibility
- No TypeScript types

[PASTE COMPONENT]

Suggest a refactoring strategy. How should I break this down
while maintaining functionality throughout the process?
```

#### Step 2: Incremental Refactoring
```
Iteration 1: "Extract AvatarUpload into a separate component
             with its own state management"
[Test that avatar upload still works]

Iteration 2: "Extract PasswordChange into a separate component"
[Test that password change still works]

Iteration 3: "Convert the remaining profile form to functional
             component with hooks"
[Test all remaining functionality]

Iteration 4: "Add TypeScript types to all extracted components"
[Verify type safety]
```

### Workflow 4: Performance Optimization

#### Step 1: Profile and Identify
```
My React app is slow rendering a list of 1000 items.

Profiling results:
- Initial render: 3 seconds
- Scrolling: 15 FPS (target: 60 FPS)
- Re-renders on every keystroke in search box

Current implementation:
[PASTE CODE]

What specific optimizations should I apply, in priority order?
```

#### Step 2: Apply and Measure
```
"Implement virtual scrolling with react-window for the list"
[Measure: Render time now 200ms]

"Add React.memo to list items with proper comparison function"
[Measure: Scrolling now 45 FPS]

"Use useMemo for the filtered list computation"
[Measure: No re-render lag on typing]

"Split the search context from the list context"
[Measure: Scrolling now 60 FPS]
```

---

## Language-Specific Best Practices

### JavaScript/TypeScript

**Effective Prompts:**
```
"Convert this JavaScript to TypeScript with strict mode:
 - Use interfaces for object shapes
 - Add explicit return types
 - Handle nullable values properly"

"Refactor to use modern ES2023 features where appropriate"

"Add JSDoc comments with @param and @returns for public functions"
```

**Context to Provide:**
```
- TypeScript version and key tsconfig settings
- Target environment (browser, Node.js, both)
- Module system (ESM, CommonJS)
- Testing framework (Jest, Vitest)
```

**Example:**
```
Convert this to TypeScript with our project settings:

// Our tsconfig uses:
// - strict: true
// - exactOptionalPropertyTypes: true
// - noUncheckedIndexedAccess: true

// We prefer:
// - Interfaces over types for object shapes
// - Readonly for immutable data
// - Unknown over any

[CODE]
```

### Python

**Effective Prompts:**
```
"Add type hints compatible with Python 3.10+"
"Refactor to use dataclasses with slots=True"
"Convert to async using asyncio, maintaining the same interface"
"Add docstrings following Google style guide"
```

**Context to Provide:**
```
- Python version
- Framework (Django, Flask, FastAPI)
- Testing framework (pytest, unittest)
- Linting setup (ruff, black, mypy)
```

**Example:**
```
Refactor this Flask route to FastAPI:

Requirements:
- Pydantic models for request/response validation
- Async endpoint
- Proper HTTPException error handling
- OpenAPI documentation with examples
- Type hints throughout

Follow the pattern from our existing endpoint:
[PASTE EXISTING FASTAPI ENDPOINT]

Code to refactor:
[PASTE FLASK CODE]
```

### Go

**Effective Prompts:**
```
"Add proper error handling with wrapped errors (fmt.Errorf %w)"
"Add context.Context support for cancellation"
"Write table-driven tests with subtests"
"Implement this interface with all required methods"
```

**Context to Provide:**
```
- Go version
- Error handling pattern (stdlib, pkg/errors, custom)
- Logging approach (slog, zap, zerolog)
- Project layout conventions
```

**Example:**
```
Improve this Go code:

Requirements:
- Proper error wrapping with context
- Support for timeout via context
- Structured logging with slog
- Graceful shutdown handling

Follow patterns from:
[PASTE EXISTING SERVICE CODE]

Code to improve:
[CODE]
```

### Rust

**Effective Prompts:**
```
"Add proper error handling using thiserror"
"Make this more idiomatic - avoid unnecessary clones"
"Add lifetime annotations where the compiler requires them"
"Implement these traits for my struct: Debug, Clone, PartialEq"
```

**Context to Provide:**
```
- Rust edition (2021, 2024)
- Error handling crate (anyhow, thiserror)
- Async runtime (tokio, async-std)
- Key dependencies
```

### Java

**Effective Prompts:**
```
"Convert to Java 21 using records, sealed classes, and pattern matching"
"Add proper exception handling with custom exception hierarchy"
"Implement using Spring Boot 3 conventions"
"Write JUnit 5 tests with AssertJ assertions"
```

**Context to Provide:**
```
- Java version
- Framework (Spring Boot, Quarkus, Micronaut)
- Build tool (Maven, Gradle)
- Testing setup
```

**Example:**
```
Modernize this Java 8 code for Java 21:

Requirements:
- Use records for DTOs
- Pattern matching for instanceof
- Virtual threads where beneficial
- Sealed interfaces for type hierarchies

[CODE]
```

### C# / .NET

**Effective Prompts:**
```
"Convert to C# 12 using primary constructors and collection expressions"
"Implement using ASP.NET Core 8 minimal APIs"
"Add proper async/await with cancellation token support"
"Write xUnit tests with FluentAssertions"
```

**Context to Provide:**
```
- .NET version
- Project type (ASP.NET Core, Console, Library)
- Nullable reference types enabled?
- Testing framework
```

**Example:**
```
Implement this feature for .NET 8:

Requirements:
- Minimal API endpoints
- Entity Framework Core for data access
- Nullable reference types enabled
- Primary constructors where appropriate

Follow our existing patterns:
[PASTE EXISTING CONTROLLER]
```

### Swift

**Effective Prompts:**
```
"Use Swift 5.9 features: macros, parameter packs where applicable"
"Implement with proper async/await and actors for concurrency"
"Follow SwiftUI best practices for state management"
"Add comprehensive unit tests with XCTest"
```

**Context to Provide:**
```
- Swift version
- Platform (iOS, macOS, cross-platform)
- UI framework (SwiftUI, UIKit)
- Dependency injection approach
```

### Kotlin

**Effective Prompts:**
```
"Use Kotlin coroutines with proper structured concurrency"
"Implement with Kotlin Flow for reactive streams"
"Follow Android architecture guidelines with ViewModel"
"Write tests with Kotest and MockK"
```

**Context to Provide:**
```
- Kotlin version
- Platform (Android, JVM, Multiplatform)
- Async approach (Coroutines, RxKotlin)
- Testing setup
```

---

## Task-Specific Patterns

### API Development

```
Create a RESTful API endpoint:

Specification:
- Method: POST
- Path: /api/v1/orders
- Authentication: JWT required
- Rate Limit: 100 requests/minute per user

Request Body:
{
  "items": [{ "productId": "string", "quantity": "number" }],
  "shippingAddressId": "string",
  "paymentMethodId": "string"
}

Response (201 Created):
{
  "orderId": "string",
  "status": "pending",
  "total": "number",
  "estimatedDelivery": "ISO date string"
}

Error Responses:
- 400: Invalid input (missing fields, invalid quantities)
- 401: Missing or invalid JWT
- 402: Payment failed
- 404: Product or address not found
- 409: Insufficient inventory

Additional Requirements:
- Validate inventory before processing
- Create order in transaction (rollback on payment failure)
- Send confirmation email asynchronously
- Log order creation with correlation ID
- Include OpenAPI documentation

Follow patterns from: src/api/products.ts
```

### Database Operations

```
Design database schema for a subscription billing system:

Entities:
- Plan: name, price, billing_interval, features
- Subscription: user_id, plan_id, status, current_period_start/end
- Invoice: subscription_id, amount, status, paid_at
- PaymentMethod: user_id, type, last_four, expiry

Requirements:
- Support plan upgrades/downgrades mid-cycle
- Track subscription status changes (audit log)
- Handle failed payments with retry logic
- Support proration for plan changes
- Soft delete for compliance

Generate:
1. SQL schema with proper indexes and constraints
2. Migration file (using Prisma migrate format)
3. Key queries for: create subscription, process renewal, handle failed payment
```

### Frontend Components

```
Create a DataTable React component:

Props:
- data: T[] - Array of row data
- columns: ColumnDef<T>[] - Column configuration
- onSort?: (column: string, direction: 'asc' | 'desc') => void
- onFilter?: (filters: Record<string, string>) => void
- onRowClick?: (row: T) => void
- loading?: boolean
- emptyMessage?: string

Features:
- Sortable columns (click header)
- Column filtering (text input in header)
- Row selection (checkbox)
- Pagination (10/25/50/100 per page)
- Loading skeleton state
- Empty state with custom message
- Keyboard navigation (arrow keys, enter to select)

Accessibility:
- Proper ARIA roles (table, rowgroup, row, cell)
- Screen reader announcements for sort changes
- Focus management for keyboard users

Styling: Tailwind CSS, match existing component style from src/components/Card.tsx

Include:
- TypeScript types for all props
- Unit tests with React Testing Library
- Storybook story with multiple variants
```

### Testing

```
Generate comprehensive tests for this authentication module:

[PASTE AUTH MODULE CODE]

Testing Framework: Jest with @testing-library

Test Categories:

1. Unit Tests:
   - Each public function in isolation
   - Mock all dependencies (database, email service)

2. Integration Tests:
   - Full login flow (valid credentials, invalid credentials, locked account)
   - Registration flow (success, duplicate email, validation errors)
   - Password reset flow (request, invalid token, success)

3. Edge Cases:
   - Expired tokens
   - Concurrent login attempts
   - Rate limiting triggers
   - Session invalidation

4. Security Tests:
   - SQL injection attempts in email field
   - Timing attack resistance in password comparison
   - Token entropy verification

Mocking Strategy:
- Mock database with in-memory implementation
- Mock email service to capture sent emails
- Mock time for token expiration tests

Follow test patterns from: src/__tests__/user.test.ts
```

---

## Agentic AI Workflows

Modern AI tools can execute code, run commands, and make file changes. Here's how to work effectively with these capabilities.

### Plan-Then-Execute Pattern

```
I need to add user authentication to this Express app.

Phase 1 - Planning (don't make changes yet):
- Analyze the current project structure
- Identify files that need modification
- List the specific changes needed
- Flag any potential issues

Phase 2 - Implementation (after I approve the plan):
- Create files in the planned order
- Run tests after each major change
- Stop if tests fail and explain the issue
```

### Supervised Execution

```
Implement the user registration endpoint.

After each step, show me:
1. What you're about to do
2. The code/command
3. Wait for my approval before proceeding

Steps should be small enough to review easily.
```

### Recovery Patterns

When AI-driven changes cause issues:

```
The tests are failing after your changes.

1. Show me the test output
2. Identify which specific change caused the failure
3. Propose a fix
4. Don't apply the fix until I approve
```

### Multi-File Coordination

```
This feature requires changes to multiple files:
- Database migration
- API endpoint
- Frontend component
- Tests

Implement in this order:
1. Migration (so the schema exists)
2. API endpoint (so frontend has something to call)
3. Tests for API (verify backend works)
4. Frontend component
5. E2E test

Run relevant tests after each step.
If any step fails, stop and report.
```

### Autonomous Task Completion

```
Complete this task autonomously, making decisions as needed:

Task: Add pagination to the /api/users endpoint

Constraints:
- Use cursor-based pagination
- Maintain backward compatibility
- Add tests

For each decision point, document your choice and reasoning.
If you encounter something blocking, stop and ask.

When done, provide a summary of:
- Files changed
- Decisions made
- Tests added
- Any concerns
```

---

## CI/CD Integration

### GitHub Actions with AI Review

```yaml
# .github/workflows/ai-review.yml
name: AI Code Review

on:
  pull_request:
    types: [opened, synchronize]

jobs:
  ai-review:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0

      - name: Get changed files
        id: changed
        run: |
          echo "files=$(git diff --name-only origin/main...HEAD | tr '\n' ' ')" >> $GITHUB_OUTPUT

      - name: AI Review
        uses: your-org/ai-review-action@v1
        with:
          files: ${{ steps.changed.outputs.files }}
          focus: security,performance,best-practices
```

### AI-Assisted PR Descriptions

```
Generate a PR description for these changes:

Files changed:
[LIST FILES]

Diff summary:
[PASTE DIFF]

Template to follow:
## Summary
[What this PR does]

## Changes
- [Change 1]
- [Change 2]

## Testing
- [ ] Unit tests
- [ ] Integration tests
- [ ] Manual testing

## Rollback Plan
[How to revert if needed]
```

### Automated Test Generation

```
Analyze the diff and generate tests for new/changed code:

Diff:
[PASTE DIFF]

Requirements:
- Test new functions
- Update tests for changed signatures
- Add edge case tests
- Follow existing test patterns in __tests__/
```

---

## DevOps and Infrastructure

### Infrastructure as Code

```
Generate Terraform configuration for:

Requirements:
- AWS ECS Fargate service
- Application Load Balancer
- RDS PostgreSQL (db.t3.micro for staging)
- ElastiCache Redis
- CloudWatch logging

Constraints:
- Use workspaces for staging/production
- Follow our naming convention: {project}-{env}-{resource}
- Enable encryption at rest
- VPC with public/private subnets

Output:
- main.tf
- variables.tf
- outputs.tf
```

### Docker Configuration

```
Create a multi-stage Dockerfile for this Node.js app:

Requirements:
- Build stage: compile TypeScript
- Production stage: minimal runtime
- Non-root user
- Health check endpoint
- Proper signal handling

Optimization goals:
- Image size under 200MB
- Layer caching for dependencies
- Security hardening

[PASTE package.json]
```

### Kubernetes Manifests

```
Generate Kubernetes manifests for deploying this service:

Requirements:
- Deployment with 3 replicas
- Horizontal Pod Autoscaler (2-10 pods, 70% CPU)
- Service (ClusterIP)
- Ingress with TLS
- ConfigMap for non-sensitive config
- Secret references for credentials
- Resource limits and requests
- Readiness and liveness probes

Follow our patterns from existing deployments in k8s/
```

### Monitoring and Alerting

```
Create Prometheus alerting rules for this service:

Metrics available:
- http_requests_total
- http_request_duration_seconds
- http_errors_total
- db_connections_active
- db_query_duration_seconds

Alert requirements:
- High error rate (>5% for 5 minutes)
- High latency (p99 > 500ms for 10 minutes)
- Database connection pool exhaustion
- Service unavailable

Include Grafana dashboard JSON for these metrics.
```

---

## Migration and Modernization

### Framework Migration

```
I need to migrate from Express.js to Fastify:

Current Express code:
[PASTE ROUTE HANDLERS]

Requirements:
- Maintain exact API compatibility
- Use Fastify's schema validation
- Proper TypeScript types
- Keep existing middleware functionality

Show me:
1. Equivalent Fastify route definitions
2. Migration strategy (can we run both temporarily?)
3. Test updates needed
```

### Database Migration

```
Migrate this SQL query-based code to use an ORM:

Current code using raw SQL:
[PASTE CODE]

Target: Prisma ORM

Requirements:
- Generate Prisma schema from existing tables
- Convert queries to Prisma client calls
- Maintain transaction support
- Handle existing raw queries that can't be converted
```

### Language/Version Upgrade

```
Upgrade this React 16 class component to React 18:

[PASTE COMPONENT]

Changes needed:
- Convert to functional component with hooks
- Replace lifecycle methods with useEffect
- Update deprecated APIs
- Add TypeScript types
- Use modern patterns (Suspense where appropriate)

Maintain exact same behavior and props interface.
```

### Monolith to Microservices

```
Help me plan extracting this module into a microservice:

Module: User Authentication
Current location: src/modules/auth/

Dependencies analysis needed:
- What does this module depend on?
- What depends on this module?
- Shared database tables

Questions to answer:
1. Can this be extracted cleanly?
2. What API contract is needed?
3. How to handle the transition period?
4. Data migration strategy?
```

---

## Performance Optimization

### Identifying Bottlenecks

```
My application is slow. Help me identify and fix performance issues.

Stack: [your stack]
Symptom: [describe the slowness]
Metrics: [response times, throughput, etc.]

1. Analyze the code in [files/endpoints] for common performance issues:
   - N+1 database queries
   - Missing indexes
   - Unnecessary data loading
   - Synchronous blocking operations
   - Memory leaks
   - Excessive re-renders (frontend)

2. Prioritize findings by impact (high/medium/low)
3. Suggest fixes for each issue
4. Don't implement yet — show me the analysis first
```

### Database Query Optimization

```
This database query is slow:

[PASTE QUERY]

Table info:
- [table name]: ~[row count] rows
- Current indexes: [list]
- Common query patterns: [describe]

Optimize:
1. Analyze the query execution plan
2. Suggest index additions
3. Rewrite the query if needed
4. Estimate improvement
```

### Frontend Performance

```
My React application has performance issues:

Symptoms:
- [e.g., Slow initial load, janky scrolling, laggy input]

Current metrics:
- LCP: [value]
- FID: [value]
- CLS: [value]

Analyze and fix:
1. Bundle size (code splitting opportunities)
2. Render performance (unnecessary re-renders)
3. Data fetching (waterfall requests)
4. Image/asset optimization
5. Caching strategies
```

### Load Testing Prompts

```
Create a load testing setup for [application/endpoint].

Requirements:
- Tool: [k6/Artillery/JMeter]
- Scenarios:
  - Normal load: [X] concurrent users
  - Peak load: [Y] concurrent users
  - Stress test: ramp to [Z] users
- Endpoints to test: [list]
- Duration: [time per scenario]

Include:
- Test script
- Expected thresholds (response time, error rate)
- Dashboard/reporting setup
```

---

## Architecture and Design

### Getting Architectural Guidance

```
I'm building a real-time collaborative document editor.

Requirements:
- 100 concurrent editors per document
- Sub-100ms sync latency
- Offline support with conflict resolution
- Version history with rollback

Constraints:
- Team of 3 engineers
- 2-month timeline for MVP
- Prefer open-source solutions
- Running on AWS

Before we start coding, help me design:
1. Data model for document state
2. Conflict resolution strategy (OT vs CRDT)
3. Sync protocol design
4. Offline storage approach
5. Infrastructure architecture
6. MVP vs future scope recommendations

What are the key technical decisions I need to make?
```

### Technology Selection

```
I need to choose a state management solution for a React dashboard app.

Requirements:
- Complex nested state (10+ levels)
- Frequent partial updates
- Undo/redo support
- DevTools for debugging
- TypeScript support

Candidates I'm considering:
- Redux Toolkit
- Zustand
- Jotai
- MobX

Team context:
- 4 frontend developers
- Mixed experience (2 senior, 2 junior)
- Current codebase uses Redux (considering migration)

Compare these options for my use case.
What would you recommend and why?
```

### Design Pattern Selection

```
I need to implement a plugin system for my application.

Requirements:
- Plugins can add new features
- Plugins can modify existing behavior
- Plugins should be isolated (can't break each other)
- Support both sync and async operations
- TypeScript type safety

Options to evaluate:
1. Event-based (pub/sub)
2. Hook-based (like WordPress)
3. Middleware chain (like Express)
4. Dependency injection

Show me a small proof-of-concept for the recommended approach.
```

---

## Debugging Complex Issues

### Memory Leak Investigation

```
My Node.js server has a memory leak.

Observations:
- Memory grows ~50MB/hour under load
- No obvious leaks in code review
- Happens in production, hard to reproduce locally

Heap snapshot analysis shows:
[PASTE HEAP SUMMARY]

What should I investigate? Provide a systematic debugging approach.
```

### Performance Profiling

```
This API endpoint is slow (2 seconds response time).

Endpoint: GET /api/reports/:id

Current implementation:
[PASTE CODE]

I've added timing logs:
- Database query: 100ms
- Data processing: 1800ms
- Response serialization: 100ms

The data processing step is the bottleneck.
Help me optimize it.
```

### Race Condition Debugging

```
I have an intermittent test failure:

Test: "should update user preferences"
Failure rate: ~10% of runs

Test code:
[PASTE TEST]

Implementation:
[PASTE CODE]

The test sometimes sees stale data.
What race conditions could cause this?
```

---

## Prompt Templates Library

### Quick Reference Templates

#### Bug Fix
```
Bug: [ONE LINE DESCRIPTION]
File: [PATH:LINE]
Reproduction: [STEPS]
Expected: [BEHAVIOR]
Actual: [BEHAVIOR]
Code: [SNIPPET]
```

#### Feature Request
```
Feature: [NAME]
Context: [TECH STACK]
Requirements: [LIST]
Constraints: [LIST]
Existing patterns: [FILE REFERENCE]
```

#### Code Review
```
Review for: [FOCUS AREAS]
Context: [WHAT THIS CODE DOES]
Concerns: [SPECIFIC WORRIES]
Code: [SNIPPET]
```

#### Refactoring
```
Current code: [SNIPPET]
Problems: [LIST]
Goals: [LIST]
Constraints: [WHAT MUST BE PRESERVED]
```

#### Test Generation
```
Code to test: [SNIPPET]
Framework: [TEST FRAMEWORK]
Coverage needed: [TYPES OF TESTS]
Edge cases: [KNOWN EDGE CASES]
Mocking: [WHAT TO MOCK]
```

#### Documentation
```
Code to document: [SNIPPET]
Audience: [WHO WILL READ THIS]
Format: [JSDOC/DOCSTRING/README/etc.]
Include: [EXAMPLES/PARAMETERS/RETURNS/etc.]
```

#### Architecture Decision
```
Decision: [WHAT NEEDS DECIDING]
Options: [LIST OPTIONS]
Constraints: [TECHNICAL AND BUSINESS]
Priorities: [WHAT MATTERS MOST]
Context: [RELEVANT BACKGROUND]
```

---

## Troubleshooting

### Common Issues and Solutions

| Issue | Solution |
|-------|----------|
| AI suggests outdated patterns | Specify version: "using React 18+ patterns" |
| Code doesn't match your style | Provide example: "follow pattern from [file]" |
| Missing edge cases | Ask: "what edge cases should I handle?" |
| Over-complicated solution | Request: "show the simplest approach" |
| AI hallucinates packages | Verify: "confirm this package exists on npm" |
| Response is too generic | Add constraints and specific requirements |
| AI forgets earlier context | Summarize key decisions before continuing |
| Inconsistent naming | Provide naming conventions explicitly |
| Security issues in generated code | Always include "review for security" |
| Performance problems | Specify performance requirements upfront |

### When AI Gets Stuck

```
If AI seems stuck or going in circles:

1. Restate the problem more clearly
2. Break it into smaller sub-problems
3. Provide a partial solution to build on
4. Ask what additional information would help
5. Start a fresh conversation with consolidated context
```

---

## Related Guides

- **[Planning Guide](./AI-DEVELOPMENT-PLANNING-GUIDE.md)** — Requirements, project planning, documentation
- **[Beginner Guide](./AI-CODING-BEGINNER-GUIDE.md)** — Fundamentals and getting started
- **[Agent Guide](./AI-CODING-AGENT-GUIDE.md)** — AI agent workflows, autonomous coding, safety
- **[Security Guide](./AI-CODING-SECURITY-GUIDE.md)** — Privacy and security considerations
- **[Team Guide](./AI-CODING-TEAM-GUIDE.md)** — Collaboration and team practices
