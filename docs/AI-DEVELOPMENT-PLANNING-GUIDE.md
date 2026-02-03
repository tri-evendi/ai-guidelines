# AI-Assisted Coding: Planning Guide

A comprehensive guide for preparing and documenting requirements before AI-assisted development.

## Table of Contents

- [Introduction](#introduction)
- [Why Planning Matters for AI Development](#why-planning-matters-for-ai-development)
- [Planning Approach by Project Type](#planning-approach-by-project-type)
- [Phase 1: Project Discovery](#phase-1-project-discovery)
- [Phase 2: Requirements Documentation](#phase-2-requirements-documentation)
- [Phase 3: UI/UX Planning](#phase-3-uiux-planning)
- [Phase 4: Technical Planning](#phase-4-technical-planning)
- [Phase 5: Testing Strategy](#phase-5-testing-strategy)
- [Phase 6: Deployment and Operations Planning](#phase-6-deployment-and-operations-planning)
- [Phase 7: AI-Ready Documentation](#phase-7-ai-ready-documentation)
- [Phase 8: Development Preparation](#phase-8-development-preparation)
- [Estimation and Budgeting](#estimation-and-budgeting)
- [Risk Assessment and Mitigation](#risk-assessment-and-mitigation)
- [Sprint and Iteration Planning](#sprint-and-iteration-planning)
- [Documentation Templates](#documentation-templates)
- [Working with Existing Projects](#working-with-existing-projects)
- [Development and Enhancement Workflow with AI](#development-and-enhancement-workflow-with-ai)
- [Common Planning Mistakes](#common-planning-mistakes)
- [Tools and Resources](#tools-and-resources)
- [Checklist: Ready for AI Development](#checklist-ready-for-ai-development)
- [Next Steps](#next-steps)

---

## Introduction

### Who This Guide Is For

This guide is for developers, project managers, and teams who want to:
- Start a new project using AI-assisted development
- Prepare existing projects for AI collaboration
- Create documentation that maximizes AI effectiveness
- Establish planning processes for AI-first development
- Avoid common pitfalls that waste time during development

### What You'll Learn

By following this guide, you'll be able to:
- Document requirements in AI-friendly formats
- Create technical specifications AI can understand
- Structure projects for effective AI collaboration
- Plan UI/UX with enough detail for implementation
- Design testing strategies upfront
- Plan deployment and operations
- Estimate effort accurately
- Identify and mitigate risks early
- Set up your development environment for AI tools

### How to Use This Guide

```
For New Projects:
Follow phases 1-8 sequentially for comprehensive planning.

For Existing Projects Adding Features:
Jump to "Working with Existing Projects" section for:
- Codebase assessment and documentation
- Feature impact analysis
- Regression testing strategy
- Safe deployment practices
- AI prompting for modifications

For Preparing Existing Projects for AI:
Focus on Phase 7 (AI-Ready Documentation) to create context documents.

For Quick Start:
Use the Checklist at the end to validate your planning completeness.
```

---

## Why Planning Matters for AI Development

### The Planning Multiplier Effect

```
Without Planning:
┌─────────────────────────────────────────────────────────┐
│  Vague requirements → Vague AI prompts → Unusable code  │
│  → Multiple iterations → Frustration → Time wasted      │
│  → Inconsistent patterns → Technical debt → Rework      │
└─────────────────────────────────────────────────────────┘

With Planning:
┌─────────────────────────────────────────────────────────┐
│  Clear requirements → Specific prompts → Quality code   │
│  → Fewer iterations → Satisfaction → Time saved         │
│  → Consistent patterns → Clean codebase → Maintainable  │
└─────────────────────────────────────────────────────────┘
```

### Key Benefits of Planning

| Benefit | Without Planning | With Planning |
|---------|------------------|---------------|
| AI prompt quality | Vague, iterative | Specific, effective |
| Code consistency | Random patterns | Unified approach |
| Development speed | Slow (many corrections) | Fast (right first time) |
| Team alignment | Confusion | Clear direction |
| Final quality | Unpredictable | Consistent |
| Technical debt | Accumulated rapidly | Minimized from start |
| Onboarding | Difficult | Straightforward |
| Maintenance | Expensive | Manageable |

### The Planning Investment

```
Project Size        Planning Time      Development Savings
─────────────────────────────────────────────────────────
Small (1-2 weeks)   2-4 hours          1-2 days saved
Medium (1-2 months) 1-2 days           1-2 weeks saved
Large (3-6 months)  1-2 weeks          1-2 months saved
Enterprise (6+ mo)  2-4 weeks          2-4 months saved

ROI: 3-5x return on planning time investment
```

### What Good Planning Enables for AI

```
1. Context-Rich Prompts
   - AI understands your project structure
   - AI follows your coding conventions
   - AI maintains consistency across features

2. Efficient Iterations
   - First attempt is closer to final
   - Fewer back-and-forth corrections
   - Clearer acceptance criteria

3. Quality Output
   - Security requirements baked in
   - Performance considerations addressed
   - Edge cases handled upfront
```

---

## Planning Approach by Project Type

### MVP / Prototype (2-4 weeks)

**Focus:** Speed to validate idea

```markdown
## MVP Planning Essentials

### Must Document
- [ ] Core problem statement (1 paragraph)
- [ ] Primary user persona (1)
- [ ] 3-5 must-have features
- [ ] Basic tech stack decision
- [ ] Simple data model
- [ ] Authentication approach

### Can Skip/Defer
- Detailed non-functional requirements
- Comprehensive API documentation
- Full test coverage planning
- Scalability architecture
- Detailed deployment pipeline

### AI Context Needs
- Focus on "make it work" prompts
- Emphasize speed over perfection
- Document just core patterns
```

### Standard Project (1-3 months)

**Focus:** Balance of speed and quality

```markdown
## Standard Project Planning

### Must Document
- [ ] Complete project vision
- [ ] All user stories with acceptance criteria
- [ ] Full tech stack with rationale
- [ ] Complete database schema
- [ ] API specification
- [ ] UI wireframes or designs
- [ ] Testing strategy
- [ ] Basic deployment plan
- [ ] AI context document

### Moderate Detail
- Non-functional requirements
- Security considerations
- Performance targets
- Error handling patterns

### AI Context Needs
- Full project context document
- Coding conventions documented
- Example patterns for each layer
- Project-specific prompt templates
```

### Enterprise Project (6+ months)

**Focus:** Scalability, maintainability, compliance

```markdown
## Enterprise Project Planning

### Must Document (Comprehensive)
- [ ] Detailed project charter
- [ ] Complete requirements traceability
- [ ] Architecture decision records
- [ ] Security assessment
- [ ] Compliance requirements
- [ ] Performance benchmarks
- [ ] Disaster recovery plan
- [ ] Data migration strategy
- [ ] Integration specifications
- [ ] Monitoring and alerting plan
- [ ] Runbook documentation
- [ ] Training materials

### AI Context Needs
- Extensive context documentation
- Module-level context files
- Integration specifications
- Compliance constraints in prompts
- Multiple prompt libraries by domain
```

### Migration / Modernization Project

**Focus:** Maintain functionality while improving

```markdown
## Migration Project Planning

### Must Document
- [ ] Current system inventory
- [ ] Feature parity requirements
- [ ] Data migration strategy
- [ ] Rollback procedures
- [ ] Parallel running period
- [ ] Cutover checklist
- [ ] Regression test suite
- [ ] Performance baseline

### AI Context Needs
- Legacy code documentation
- Mapping old patterns to new
- "Convert X to Y" prompt templates
- Validation prompts
```

---

## Phase 1: Project Discovery

### Step 1.1: Define Project Vision

**Template: Project Vision Statement**

```markdown
# Project Vision

## Project Name
[Your project name]

## One-Line Description
[Describe your project in one sentence - this becomes your elevator pitch]

## Problem Statement
What problem does this solve?

### Primary Problem
[The main pain point - be specific]

### Secondary Problems
- [Related problem 1]
- [Related problem 2]

### Current Solutions and Their Limitations
| Current Solution | Limitation |
|------------------|------------|
| [Solution 1] | [Why it's inadequate] |
| [Solution 2] | [Why it's inadequate] |

## Target Users

### Primary Persona
**Name:** [Persona name]
**Role:** [Job title or role]
**Goals:**
- [What they want to achieve]
- [What success looks like for them]
**Pain Points:**
- [Current frustrations]
- [Obstacles they face]
**Technical Proficiency:** [Low/Medium/High]

### Secondary Persona
[Same structure as above]

## Value Proposition
For [target user] who [has problem], [product name] is a [category] that [key benefit]. Unlike [alternatives], our product [key differentiator].

## Success Criteria
How do we know it's successful?

### Business Metrics
- [ ] [Metric 1]: [Target value] by [date]
- [ ] [Metric 2]: [Target value] by [date]

### User Metrics
- [ ] [Metric 1]: [Target value]
- [ ] [Metric 2]: [Target value]

### Technical Metrics
- [ ] [Metric 1]: [Target value]
- [ ] [Metric 2]: [Target value]

## Scope Definition

### In Scope (Version 1)
| Feature | Priority | Description |
|---------|----------|-------------|
| [Feature 1] | Must Have | [Brief description] |
| [Feature 2] | Must Have | [Brief description] |
| [Feature 3] | Should Have | [Brief description] |

### Out of Scope (Future Versions)
| Feature | Target Version | Reason for Deferral |
|---------|----------------|---------------------|
| [Feature 1] | v2 | [Why not now] |
| [Feature 2] | v2 | [Why not now] |

### Explicit Non-Goals
Things we will NOT do:
- [Non-goal 1]: [Why]
- [Non-goal 2]: [Why]

## Timeline and Milestones

| Milestone | Target Date | Deliverables |
|-----------|-------------|--------------|
| Planning Complete | [Date] | All documentation |
| MVP Ready | [Date] | Core features working |
| Beta Release | [Date] | Full features, limited users |
| Production Launch | [Date] | General availability |

## Constraints

### Budget
- Development: [Amount/Range]
- Infrastructure: [Monthly estimate]
- Third-party services: [Estimate]

### Timeline
- Hard deadline: [If any]
- Soft deadline: [Preferred]
- Reason: [Why these dates]

### Technical
- Must use: [Required technologies]
- Cannot use: [Prohibited technologies]
- Reason: [Why these constraints]

### Regulatory/Compliance
- [Requirement 1]: [Details]
- [Requirement 2]: [Details]
```

**Example: Filled Out Vision**

```markdown
# Project Vision

## Project Name
TaskFlow - Team Task Management App

## One-Line Description
A collaborative task management application that helps small teams (5-20 people) track and visualize work without the complexity of enterprise tools.

## Problem Statement

### Primary Problem
Small teams waste 30+ minutes daily figuring out who's working on what and whether things are on track. Existing tools are either too simple (sticky notes, spreadsheets) or too complex (Jira, Monday.com).

### Secondary Problems
- Managers can't see team workload at a glance
- Task handoffs get lost in chat messages
- No single source of truth for task status

### Current Solutions and Their Limitations
| Current Solution | Limitation |
|------------------|------------|
| Spreadsheets | No real-time updates, manual tracking |
| Slack/Teams | Tasks get buried in conversations |
| Jira | Too complex for small teams, expensive |
| Trello | Limited reporting, no workload view |

## Target Users

### Primary Persona
**Name:** Sarah the Team Lead
**Role:** Engineering Manager, 8-person team
**Goals:**
- Know team capacity before accepting new work
- Identify blockers before standup
- Keep stakeholders informed without manual updates
**Pain Points:**
- Spends 1 hour daily asking for status updates
- Discovers overdue tasks too late
- Can't see who has bandwidth
**Technical Proficiency:** Medium

### Secondary Persona
**Name:** Alex the Developer
**Role:** Software Engineer
**Goals:**
- Know exactly what to work on next
- Update task status with minimal friction
- See how their work fits the bigger picture
**Pain Points:**
- Gets interrupted for status updates
- Unclear priorities
- Tasks assigned via multiple channels
**Technical Proficiency:** High

## Value Proposition
For small team managers who struggle to track team workload, TaskFlow is a task management app that provides instant visibility into who's doing what. Unlike complex enterprise tools, TaskFlow is purpose-built for teams of 5-20 with zero learning curve.

## Success Criteria

### Business Metrics
- [ ] 100 active teams within 3 months of launch
- [ ] 40% week-over-week retention
- [ ] 10% free-to-paid conversion

### User Metrics
- [ ] Task creation under 30 seconds
- [ ] 80% of users rate it "easier than previous tool"
- [ ] Daily active usage by 70% of team members

### Technical Metrics
- [ ] Page load under 2 seconds
- [ ] 99.5% uptime
- [ ] Support 50 concurrent users per team

## Scope Definition

### In Scope (Version 1)
| Feature | Priority | Description |
|---------|----------|-------------|
| Task CRUD | Must Have | Create, edit, delete, assign tasks |
| Task Board | Must Have | Kanban-style board view |
| Team Dashboard | Must Have | Workload overview per member |
| User Auth | Must Have | Email/password login |
| Email Notifications | Should Have | Notify on assignment/due |
| Task Comments | Should Have | Discussion on tasks |

### Out of Scope (Future Versions)
| Feature | Target Version | Reason for Deferral |
|---------|----------------|---------------------|
| Time tracking | v2 | Validate core value first |
| Integrations | v2 | Focus on standalone value |
| Mobile apps | v2 | Web responsive sufficient for MVP |
| Custom workflows | v2 | Keep simple initially |

### Explicit Non-Goals
Things we will NOT do:
- Enterprise features (SSO, audit logs): Not our target market
- Project management (Gantt, dependencies): Different product category
- Resource planning: Adds complexity without core value

## Timeline and Milestones

| Milestone | Target Date | Deliverables |
|-----------|-------------|--------------|
| Planning Complete | Week 1 | All documentation |
| Auth + Team Setup | Week 3 | Users can create teams |
| Task Management | Week 5 | Full task CRUD |
| Dashboard + Polish | Week 7 | MVP feature complete |
| Beta Launch | Week 8 | 10 pilot teams |

## Constraints

### Budget
- Development: $0 (internal team)
- Infrastructure: $100/month initially
- Third-party services: $50/month (email)

### Timeline
- Soft deadline: 8 weeks (quarter goal)
- Reason: Need to show progress for continued investment

### Technical
- Must use: React (team expertise), PostgreSQL (company standard)
- Cannot use: Paid SaaS databases (budget)

### Regulatory/Compliance
- GDPR: Must support data export and deletion
```

### Step 1.2: Stakeholder Analysis

```markdown
## Stakeholder Map

### Decision Makers
| Name/Role | Interest Level | Influence | Key Concerns | Communication |
|-----------|---------------|-----------|--------------|---------------|
| [Name] | High | High | Budget, timeline | Weekly updates |
| [Name] | Medium | High | Technical quality | Architecture reviews |

### Users
| Segment | Size | Needs | Involvement |
|---------|------|-------|-------------|
| [Segment 1] | [#] | [Primary needs] | Beta testing, feedback |
| [Segment 2] | [#] | [Primary needs] | User interviews |

### Technical Team
| Role | Name | Expertise | Availability |
|------|------|-----------|--------------|
| Lead Developer | [Name] | [Skills] | Full-time |
| Developer | [Name] | [Skills] | Part-time |

### External Dependencies
| Party | Dependency | Risk Level | Mitigation |
|-------|------------|------------|------------|
| [Vendor] | [API/Service] | Medium | Fallback plan |
```

### Step 1.3: Context Inventory

```markdown
## Existing Context Inventory

### Current Systems Analysis

#### Systems to Replace
| System | Users | Data | Migration Needed |
|--------|-------|------|------------------|
| [System 1] | [#] | [Volume] | Yes - [details] |

#### Systems to Integrate
| System | Integration Type | Priority | Complexity |
|--------|-----------------|----------|------------|
| [System 1] | API | Must Have | Medium |
| [System 2] | Webhook | Nice to Have | Low |

### Existing Assets

#### Reusable Components
- [ ] Authentication system: [Location/details]
- [ ] Design system: [Location/details]
- [ ] Shared libraries: [Location/details]

#### Existing Documentation
| Document | Location | Status | Usefulness |
|----------|----------|--------|------------|
| [Doc 1] | [URL] | Current | High |
| [Doc 2] | [URL] | Outdated | Medium |

### Data Analysis

#### Existing Data to Migrate
| Data Type | Volume | Format | Sensitivity |
|-----------|--------|--------|-------------|
| [Type 1] | [Size] | [Format] | [Level] |

#### New Data to Collect
| Data Type | Purpose | Retention | Compliance |
|-----------|---------|-----------|------------|
| [Type 1] | [Why] | [Period] | [Requirements] |

### Technical Constraints

#### Infrastructure
- Hosting: [Current/Required]
- Database: [Current/Required]
- CDN: [Current/Required]

#### Team Capabilities
| Skill | Team Proficiency | Training Needed |
|-------|-----------------|-----------------|
| [Skill 1] | High | None |
| [Skill 2] | Low | Yes - [plan] |
```

---

## Phase 2: Requirements Documentation

### Step 2.1: User Stories with Full Detail

**Template: Comprehensive User Story**

```markdown
## User Story: [ID]

### Summary
**As a** [specific user type]
**I want** [specific goal]
**So that** [measurable benefit]

### Story Details

#### Background/Context
[Why does this user need this? What's the current pain?]

#### User Flow
1. User [starting state/trigger]
2. User [action 1]
3. System [response 1]
4. User [action 2]
5. System [response 2]
6. [End state]

### Acceptance Criteria

#### Functional Criteria
- [ ] **Given** [precondition] **When** [action] **Then** [result]
- [ ] **Given** [precondition] **When** [action] **Then** [result]

#### UI/UX Criteria
- [ ] [UI requirement with specifics]
- [ ] [Accessibility requirement]

#### Performance Criteria
- [ ] [Performance requirement with numbers]

#### Security Criteria
- [ ] [Security requirement]

### Edge Cases and Error Handling

| Scenario | Expected Behavior | Error Message |
|----------|-------------------|---------------|
| [Edge case 1] | [Behavior] | [Message if applicable] |
| [Invalid input] | [Rejection behavior] | [Error message] |

### Technical Considerations
- Dependencies: [Other stories this depends on]
- Data requirements: [What data is needed]
- API changes: [Backend changes needed]
- Third-party: [External services involved]

### Design References
- Wireframe: [Link]
- Final design: [Link]
- Design system components: [List]

### Testing Notes
- Test scenarios: [Key test cases]
- Test data needed: [Specific data requirements]

### Priority and Sizing
- Priority: [Must Have / Should Have / Nice to Have]
- Story Points: [Estimate]
- Sprint Target: [Sprint number]

### Definition of Done
- [ ] Code complete and reviewed
- [ ] Unit tests written (>80% coverage)
- [ ] Integration tests passing
- [ ] UI matches design
- [ ] Accessibility verified
- [ ] Documentation updated
- [ ] Product owner approved
```

**Example: Detailed User Story**

```markdown
## User Story: US-001

### Summary
**As a** team manager
**I want** to create a new task and assign it to a team member
**So that** work is clearly delegated and tracked in one place

### Story Details

#### Background/Context
Currently, Sarah assigns tasks via Slack messages. She often forgets who she assigned what to, and team members miss tasks buried in chat. She needs a single place to create and track assignments.

#### User Flow
1. User is on the team board page (logged in)
2. User clicks "Add Task" button (top right)
3. System shows task creation modal
4. User enters task title (required)
5. User optionally adds description (markdown)
6. User selects assignee from team dropdown
7. User sets priority (default: Medium)
8. User optionally sets due date
9. User clicks "Create Task"
10. System validates inputs
11. System creates task and shows in board
12. System sends notification to assignee
13. User sees success message

### Acceptance Criteria

#### Functional Criteria
- [ ] **Given** I am logged in **When** I click "Add Task" **Then** I see the task creation modal
- [ ] **Given** modal is open **When** I submit without title **Then** I see "Title is required" error
- [ ] **Given** I enter valid data **When** I click Create **Then** task appears in the "To Do" column
- [ ] **Given** I assign to a team member **When** task is created **Then** assignee receives email within 5 minutes
- [ ] **Given** I set a due date **When** due date is in the past **Then** I see "Due date must be today or later" error

#### UI/UX Criteria
- [ ] Modal appears centered with backdrop
- [ ] Title field is focused on modal open
- [ ] Submit button shows loading state during creation
- [ ] Success message auto-dismisses after 3 seconds
- [ ] Modal closes on successful creation
- [ ] Keyboard: Escape closes modal, Enter submits (when not in textarea)

#### Performance Criteria
- [ ] Modal opens within 100ms
- [ ] Task creation completes within 2 seconds

#### Security Criteria
- [ ] Only team members visible in assignee dropdown
- [ ] User can only create tasks in teams they belong to
- [ ] Input sanitized to prevent XSS

### Edge Cases and Error Handling

| Scenario | Expected Behavior | Error Message |
|----------|-------------------|---------------|
| Title > 200 chars | Prevent input | "Title must be under 200 characters" |
| Network error during create | Show retry option | "Failed to create task. Please try again." |
| Assignee left team during modal open | Refresh dropdown on submit | "Assignee is no longer on the team" |
| Session expired | Redirect to login | (handled by auth middleware) |
| Create task while offline | Queue for sync | "Task saved offline. Will sync when online." |

### Technical Considerations
- Dependencies: US-010 (User Auth), US-015 (Team Setup)
- Data requirements: Team members list loaded
- API changes: POST /api/tasks endpoint
- Third-party: Email service for notifications (SendGrid)

### Design References
- Wireframe: /designs/wireframes/task-modal.png
- Final design: Figma link
- Design system components: Modal, Input, Select, Button, DatePicker

### Testing Notes
- Test scenarios:
  - Happy path creation
  - Validation errors (each field)
  - Network failure recovery
  - Concurrent creation by multiple users
- Test data needed:
  - Team with 5 members
  - User with tasks already created

### Priority and Sizing
- Priority: Must Have
- Story Points: 5
- Sprint Target: Sprint 2

### Definition of Done
- [ ] Code complete and reviewed
- [ ] Unit tests for validation logic (>80%)
- [ ] Integration test for API endpoint
- [ ] E2E test for happy path
- [ ] UI matches Figma design
- [ ] Keyboard navigation works
- [ ] Screen reader tested
- [ ] Loading states implemented
- [ ] Error handling complete
- [ ] Documentation updated
- [ ] Product owner approved demo
```

### Step 2.2: Feature Requirements Matrix

```markdown
# Feature Requirements Matrix

## Overview
| Feature | User Stories | Priority | Sprint | Status |
|---------|--------------|----------|--------|--------|
| User Authentication | US-010, US-011 | Must Have | 1 | Planned |
| Task Management | US-001 to US-005 | Must Have | 2 | Planned |
| Team Dashboard | US-020, US-021 | Should Have | 3 | Planned |

## Detailed Feature: Task Management

### Capabilities Breakdown
| Capability | User Story | Complexity | Dependencies |
|------------|------------|------------|--------------|
| Create Task | US-001 | Medium | Auth, Team |
| View Task List | US-002 | Low | Auth |
| Edit Task | US-003 | Medium | US-001 |
| Delete Task | US-004 | Low | US-001 |
| Change Status | US-005 | Low | US-001 |

### Data Requirements
| Entity | Fields | Validation | Relationships |
|--------|--------|------------|---------------|
| Task | title, description, status, priority, dueDate | See schema | User, Team |

### API Endpoints
| Method | Endpoint | Purpose | Auth |
|--------|----------|---------|------|
| POST | /api/tasks | Create | Required |
| GET | /api/tasks | List (filtered) | Required |
| GET | /api/tasks/:id | Get details | Required |
| PATCH | /api/tasks/:id | Update | Required (owner/admin) |
| DELETE | /api/tasks/:id | Delete | Required (owner/admin) |

### UI Components
| Component | Purpose | Reusable | Design Link |
|-----------|---------|----------|-------------|
| TaskCard | Display task in board | Yes | [Link] |
| TaskModal | Create/Edit form | Yes | [Link] |
| TaskBoard | Kanban columns | No | [Link] |
```

### Step 2.3: Non-Functional Requirements (Comprehensive)

```markdown
# Non-Functional Requirements

## Performance Requirements

### Response Time
| Operation | Target | Maximum | Measurement |
|-----------|--------|---------|-------------|
| Page load (initial) | < 2s | < 4s | LCP |
| Page load (subsequent) | < 500ms | < 1s | FCP |
| API response (simple) | < 100ms | < 300ms | p95 |
| API response (complex) | < 500ms | < 1s | p95 |
| Search results | < 300ms | < 500ms | p95 |

### Throughput
| Metric | Target | Notes |
|--------|--------|-------|
| Concurrent users | 100 per team | Max expected |
| API requests/second | 1000 | Platform wide |
| Database connections | 50 | Pool size |

### Resource Usage
| Resource | Limit | Monitoring |
|----------|-------|------------|
| Browser memory | < 100MB | Lighthouse |
| Bundle size (initial) | < 200KB | Webpack |
| Image size | < 100KB each | Automated |

## Scalability Requirements

### Growth Projections
| Metric | Month 1 | Month 6 | Month 12 |
|--------|---------|---------|----------|
| Teams | 100 | 1,000 | 5,000 |
| Users | 500 | 5,000 | 25,000 |
| Tasks | 10,000 | 100,000 | 500,000 |
| Storage | 1GB | 50GB | 500GB |

### Scaling Strategy
| Component | Strategy | Trigger |
|-----------|----------|---------|
| Web servers | Horizontal (auto-scale) | CPU > 70% |
| Database | Vertical then read replicas | Connections > 80% |
| File storage | CDN + Object storage | N/A |

## Security Requirements

### Authentication
| Requirement | Implementation | Compliance |
|-------------|----------------|------------|
| Password policy | Min 8 chars, complexity | OWASP |
| Session timeout | 24 hours, refresh tokens | Standard |
| MFA | Optional (TOTP) | Future |
| Brute force protection | 5 attempts / 15 min lockout | OWASP |

### Authorization
| Resource | Owner | Team Admin | Team Member |
|----------|-------|------------|-------------|
| Team settings | ✓ | ✓ | ✗ |
| Invite users | ✓ | ✓ | ✗ |
| Create tasks | ✓ | ✓ | ✓ |
| Edit any task | ✓ | ✓ | Own only |
| Delete tasks | ✓ | ✓ | Own only |

### Data Protection
| Requirement | Implementation |
|-------------|----------------|
| Encryption at rest | AES-256 (database, files) |
| Encryption in transit | TLS 1.3 |
| PII handling | Encrypted columns |
| Data retention | 2 years, then anonymize |
| Right to deletion | GDPR compliance |

### Audit and Logging
| Event | Logged Data | Retention |
|-------|-------------|-----------|
| Login attempts | User, IP, result, timestamp | 90 days |
| Data access | User, resource, action | 90 days |
| Data modification | User, resource, before/after | 1 year |
| Admin actions | User, action, details | 2 years |

## Reliability Requirements

### Availability
| Tier | Target | Allowed Downtime |
|------|--------|------------------|
| Production | 99.5% | 3.6 hours/month |
| Staging | 95% | Best effort |

### Backup and Recovery
| Data | Backup Frequency | Retention | RTO | RPO |
|------|------------------|-----------|-----|-----|
| Database | Continuous + daily full | 30 days | 1 hour | 5 minutes |
| File storage | Daily | 30 days | 4 hours | 24 hours |
| Configuration | On change | 90 days | 15 minutes | N/A |

### Disaster Recovery
| Scenario | Strategy | Recovery Time |
|----------|----------|---------------|
| Server failure | Auto-replace from image | < 5 minutes |
| Database failure | Failover to replica | < 1 minute |
| Region failure | DNS failover to DR region | < 30 minutes |
| Data corruption | Point-in-time restore | < 1 hour |

## Usability Requirements

### Accessibility
| Standard | Level | Validation |
|----------|-------|------------|
| WCAG | 2.1 AA | Automated + manual |
| Keyboard navigation | Full support | Manual testing |
| Screen readers | Tested with NVDA, VoiceOver | Manual testing |
| Color contrast | 4.5:1 minimum | Automated |

### Browser Support
| Browser | Minimum Version | Support Level |
|---------|-----------------|---------------|
| Chrome | Last 2 versions | Full |
| Firefox | Last 2 versions | Full |
| Safari | Last 2 versions | Full |
| Edge | Last 2 versions | Full |
| IE | Not supported | N/A |

### Responsive Design
| Breakpoint | Width | Priority |
|------------|-------|----------|
| Mobile | < 768px | Must work |
| Tablet | 768-1024px | Must work |
| Desktop | > 1024px | Primary |

### Internationalization
| Requirement | Version 1 | Future |
|-------------|-----------|--------|
| Languages | English only | i18n ready |
| Date formats | User locale | Yes |
| Number formats | User locale | Yes |
| RTL support | No | v2 |

## Maintainability Requirements

### Code Quality
| Metric | Target | Tool |
|--------|--------|------|
| Test coverage | > 80% | Jest/Vitest |
| Type coverage | 100% | TypeScript strict |
| Lint errors | 0 | ESLint |
| Code duplication | < 3% | SonarQube |

### Documentation
| Type | Required | Location |
|------|----------|----------|
| API documentation | Yes | OpenAPI/Swagger |
| Code comments | Public functions | Inline |
| Architecture docs | Yes | /docs |
| Runbooks | Critical paths | /docs/runbooks |

### Monitoring
| Type | Tool | Alert Threshold |
|------|------|-----------------|
| Uptime | Pingdom | < 99.5% |
| Errors | Sentry | > 10/minute |
| Performance | DataDog | p95 > target |
| Business metrics | Mixpanel | Custom |
```

---

## Phase 3: UI/UX Planning

### Step 3.1: Information Architecture

```markdown
# Information Architecture

## Site Map
```
TaskFlow
├── Public Pages
│   ├── Landing Page
│   ├── Pricing
│   ├── Login
│   └── Register
├── Authenticated Pages
│   ├── Dashboard (default)
│   ├── Board View
│   │   ├── Task Detail (modal)
│   │   └── Create Task (modal)
│   ├── List View
│   ├── Team Settings
│   │   ├── Members
│   │   ├── Invite
│   │   └── Preferences
│   └── User Profile
│       ├── Account
│       ├── Notifications
│       └── Security
└── Admin Pages
    ├── Team Overview
    └── Usage Reports
```

## Navigation Structure
| Level | Items | Access |
|-------|-------|--------|
| Primary | Dashboard, Board, List, Settings | Authenticated |
| Secondary | Team switcher, User menu | Authenticated |
| Utility | Help, Feedback, Logout | Authenticated |

## User Flows

### Primary Flow: Create and Complete Task
```
[Dashboard] → [Click Add Task] → [Fill Modal] → [Save]
→ [Task on Board] → [Drag to In Progress] → [Drag to Done]
```

### Flow: Invite Team Member
```
[Settings] → [Members Tab] → [Click Invite] → [Enter Email]
→ [Select Role] → [Send] → [Confirmation Shown]
```
```

### Step 3.2: Wireframes and Design Specifications

```markdown
# UI Specifications

## Design System Foundation

### Colors
| Token | Value | Usage |
|-------|-------|-------|
| --color-primary | #2563EB | Buttons, links |
| --color-primary-hover | #1D4ED8 | Button hover |
| --color-success | #10B981 | Success states |
| --color-warning | #F59E0B | Warnings |
| --color-error | #EF4444 | Errors |
| --color-gray-50 | #F9FAFB | Background |
| --color-gray-900 | #111827 | Text |

### Typography
| Token | Value | Usage |
|-------|-------|-------|
| --font-family | Inter, system-ui | All text |
| --font-size-xs | 12px | Labels |
| --font-size-sm | 14px | Body small |
| --font-size-base | 16px | Body |
| --font-size-lg | 18px | Subheadings |
| --font-size-xl | 20px | Headings |
| --font-size-2xl | 24px | Page titles |

### Spacing
| Token | Value | Usage |
|-------|-------|-------|
| --space-1 | 4px | Tight |
| --space-2 | 8px | Compact |
| --space-3 | 12px | Default |
| --space-4 | 16px | Comfortable |
| --space-6 | 24px | Sections |
| --space-8 | 32px | Page padding |

### Components

#### Button Variants
| Variant | Background | Text | Border | Usage |
|---------|------------|------|--------|-------|
| Primary | primary | white | none | Main actions |
| Secondary | white | gray-700 | gray-300 | Secondary actions |
| Ghost | transparent | gray-600 | none | Tertiary actions |
| Danger | error | white | none | Destructive actions |

#### Input States
| State | Border | Background | Label | Usage |
|-------|--------|------------|-------|-------|
| Default | gray-300 | white | gray-700 | Normal |
| Focus | primary | white | primary | Active |
| Error | error | error-50 | error | Validation failed |
| Disabled | gray-200 | gray-50 | gray-400 | Not interactive |

## Page Specifications

### Task Board Page

#### Layout
```
┌─────────────────────────────────────────────────────────┐
│ Header: Logo | Board | List | [+ Add Task] | User Menu │
├─────────────────────────────────────────────────────────┤
│ Filters: [Search] [Assignee ▾] [Priority ▾] [Due ▾]    │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  ┌─────────┐  ┌─────────┐  ┌─────────┐                 │
│  │ To Do   │  │ In Prog │  │ Done    │                 │
│  │ (5)     │  │ (3)     │  │ (12)    │                 │
│  ├─────────┤  ├─────────┤  ├─────────┤                 │
│  │ Task 1  │  │ Task 6  │  │ Task 9  │                 │
│  │ Task 2  │  │ Task 7  │  │ Task 10 │                 │
│  │ Task 3  │  │ Task 8  │  │ ...     │                 │
│  │ ...     │  │         │  │         │                 │
│  └─────────┘  └─────────┘  └─────────┘                 │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

#### Task Card Specification
```
┌─────────────────────────────────┐
│ [Priority] Task Title           │  ← 14px, semibold, truncate
│ Brief description text that...  │  ← 12px, gray-500, 2 lines max
├─────────────────────────────────┤
│ 👤 Avatar  📅 Due Date  💬 3   │  ← Icons + metadata
└─────────────────────────────────┘

Dimensions: 280px width, variable height
Spacing: 12px padding, 8px gap between cards
Interaction: Drag handle, click to open detail
```

### Task Modal Specification

```
┌───────────────────────────────────────────────────┐
│ Create Task                                    ✕  │
├───────────────────────────────────────────────────┤
│                                                   │
│  Title *                                          │
│  ┌─────────────────────────────────────────────┐ │
│  │ Enter task title                            │ │
│  └─────────────────────────────────────────────┘ │
│                                                   │
│  Description                                      │
│  ┌─────────────────────────────────────────────┐ │
│  │                                             │ │
│  │ (Markdown supported)                        │ │
│  │                                             │ │
│  └─────────────────────────────────────────────┘ │
│                                                   │
│  ┌──────────────┐  ┌──────────────┐             │
│  │ Assignee   ▾│  │ Priority   ▾│             │
│  └──────────────┘  └──────────────┘             │
│                                                   │
│  ┌──────────────────────────────────────┐       │
│  │ Due Date                          📅 │       │
│  └──────────────────────────────────────┘       │
│                                                   │
├───────────────────────────────────────────────────┤
│                        [Cancel]  [Create Task]   │
└───────────────────────────────────────────────────┘

Dimensions: 500px width, auto height
Overlay: Semi-transparent black backdrop
Animation: Fade in + scale from 95%
```

## Responsive Behavior

### Breakpoints
| Breakpoint | Layout Changes |
|------------|----------------|
| < 768px | Single column board, bottom nav |
| 768-1024px | 2 column board, side nav collapsed |
| > 1024px | Full board, expanded side nav |

### Mobile Adaptations
| Component | Desktop | Mobile |
|-----------|---------|--------|
| Navigation | Top bar | Bottom tabs |
| Board | 3 columns | Swipeable single column |
| Task modal | Centered overlay | Full screen |
| Filters | Inline | Bottom sheet |
```

### Step 3.3: Interaction Design

```markdown
# Interaction Specifications

## Drag and Drop

### Task Card Dragging
| State | Visual Feedback |
|-------|-----------------|
| Idle | Normal card appearance |
| Hover (draggable) | Subtle lift shadow, cursor: grab |
| Dragging | Elevated shadow, 5% opacity reduction, cursor: grabbing |
| Over valid drop | Column highlights with primary color border |
| Over invalid drop | Column shows red border, cursor: not-allowed |
| Dropped | Animation to new position (200ms ease-out) |

### Implementation Notes
```javascript
// Drag behavior
- Drag threshold: 5px movement before drag starts
- Auto-scroll: When dragging near edge of scrollable container
- Keyboard: Tab to card, Space to pick up, Arrows to move, Space to drop
```

## Form Interactions

### Input Validation
| Timing | Behavior |
|--------|----------|
| On blur | Validate field, show error if invalid |
| On change (after error) | Re-validate, clear error when valid |
| On submit | Validate all, focus first error |

### Error Display
```
Field with error:
┌─────────────────────────────────────────────┐
│ [Invalid input text]                        │ ← Red border
└─────────────────────────────────────────────┘
⚠ Error message in red below field            │ ← 12px, error color
```

## Loading States

### Button Loading
```
Normal:     [Create Task]
Loading:    [⟳ Creating...]     ← Spinner + text, disabled
Success:    [✓ Created]         ← Brief success state (1s)
```

### Page Loading
| Scenario | Loading State |
|----------|---------------|
| Initial page load | Full page skeleton |
| Data refresh | Subtle spinner in header |
| Action pending | Button/element disabled with spinner |
| Background save | No visible indicator (optimistic) |

### Skeleton Screens
```
Task Card Skeleton:
┌─────────────────────────────────┐
│ ████████████████ ░░░░░░░░░░    │  ← Animated shimmer
│ ░░░░░░░░░░░░░░░░░░░░░░░░░░░░   │
├─────────────────────────────────┤
│ ●░░  ░░░░░░  ░░                │
└─────────────────────────────────┘
```

## Notifications

### Toast Notifications
| Type | Icon | Color | Duration | Position |
|------|------|-------|----------|----------|
| Success | ✓ | Green | 3s | Top right |
| Error | ✕ | Red | Sticky | Top right |
| Warning | ⚠ | Yellow | 5s | Top right |
| Info | ℹ | Blue | 3s | Top right |

### Behavior
- Stack downward (max 3 visible)
- Click to dismiss
- Action button optional
- Progress bar for auto-dismiss
```

---

## Phase 4: Technical Planning

### Step 4.1: Technology Stack Selection

**Template: Technology Decision Record (ADR)**

```markdown
# ADR-001: Frontend Framework Selection

## Date
2024-01-15

## Status
Accepted

## Context
We need to select a frontend framework for TaskFlow. Key considerations:
- Team has 2 React developers, 1 Vue developer
- Need good TypeScript support
- Will use component library for speed
- Must support modern features (Suspense, Server Components optional)

## Decision
We will use **React 18** with **TypeScript**.

## Options Considered

### Option 1: React 18 + TypeScript
**Pros:**
- Team expertise (2/3 developers)
- Largest ecosystem
- Excellent TypeScript support
- Abundant AI training data (better AI assistance)

**Cons:**
- More boilerplate than alternatives
- Need additional state management

### Option 2: Vue 3 + TypeScript
**Pros:**
- Good DX, less boilerplate
- Built-in state management
- Growing ecosystem

**Cons:**
- Less team experience
- Smaller component library selection
- Less AI training data

### Option 3: SvelteKit
**Pros:**
- Best performance
- Least boilerplate
- Built-in features

**Cons:**
- No team experience
- Smallest ecosystem
- Least AI training data

## Decision Rationale
React selected due to team expertise and superior AI assistance (more training data means better code generation). The 2-developer expertise outweighs Vue developer's preference given project timeline.

## Consequences

**Positive:**
- Faster development start (no learning curve)
- Better AI code generation
- Wide library availability

**Negative:**
- More setup for state management (Zustand)
- Vue developer needs some ramp-up

**Mitigations:**
- Document patterns clearly
- Pair programming for onboarding
```

**Tech Stack Summary Template**

```markdown
# Technology Stack

## Frontend
| Category | Technology | Version | Rationale |
|----------|------------|---------|-----------|
| Framework | React | 18.x | Team experience, AI compatibility |
| Language | TypeScript | 5.x | Type safety, better AI assistance |
| Styling | Tailwind CSS | 3.x | Rapid development, consistency |
| State | Zustand | 4.x | Simplicity, small bundle |
| Forms | React Hook Form | 7.x | Performance, validation |
| Data Fetching | TanStack Query | 5.x | Caching, background refresh |
| Routing | React Router | 6.x | Standard, well-documented |
| Testing | Vitest + RTL | Latest | Fast, compatible |
| E2E Testing | Playwright | Latest | Cross-browser, reliable |

## Backend
| Category | Technology | Version | Rationale |
|----------|------------|---------|-----------|
| Runtime | Node.js | 20 LTS | Team experience, ecosystem |
| Framework | Express.js | 4.x | Simplicity, flexibility |
| Language | TypeScript | 5.x | Type safety, AI compatibility |
| Database | PostgreSQL | 15.x | Reliability, features |
| ORM | Prisma | 5.x | Type safety, migrations |
| Validation | Zod | 3.x | TypeScript integration |
| Auth | JWT + bcrypt | - | Stateless, secure |
| Email | SendGrid | - | Reliability, templates |
| Testing | Jest + Supertest | 29.x | Standard, well-supported |

## Infrastructure
| Category | Technology | Rationale |
|----------|------------|-----------|
| Hosting | Railway / Render | Simple deployment, good free tier |
| Database | Railway Postgres | Managed, easy setup |
| File Storage | Cloudflare R2 | Cost-effective, S3-compatible |
| CDN | Cloudflare | Performance, DDoS protection |
| CI/CD | GitHub Actions | Integration, free for public |
| Monitoring | Sentry | Error tracking, performance |
| Analytics | Mixpanel | User behavior, funnels |

## Development Tools
| Category | Technology | Purpose |
|----------|------------|---------|
| IDE | VS Code | Team standard |
| AI Assistant | Claude/GitHub Copilot | AI-assisted development |
| Version Control | Git + GitHub | Standard |
| Package Manager | pnpm | Speed, disk efficiency |
| Linting | ESLint + Prettier | Code consistency |
| Git Hooks | Husky + lint-staged | Quality gates |
```

### Step 4.2: Architecture Design

```markdown
# System Architecture

## Architecture Overview

### High-Level Diagram
```
                    ┌─────────────────┐
                    │   CloudFlare    │
                    │   (CDN + DNS)   │
                    └────────┬────────┘
                             │
              ┌──────────────┴──────────────┐
              │                             │
    ┌─────────▼─────────┐     ┌────────────▼────────────┐
    │   Static Assets   │     │      API Server         │
    │   (React SPA)     │     │      (Express)          │
    │   - Vercel        │     │      - Railway          │
    └───────────────────┘     └────────────┬────────────┘
                                           │
                    ┌──────────────────────┼──────────────────────┐
                    │                      │                      │
          ┌─────────▼─────────┐  ┌────────▼────────┐  ┌─────────▼─────────┐
          │    PostgreSQL     │  │     Redis       │  │    SendGrid       │
          │    (Primary DB)   │  │    (Sessions,   │  │    (Email)        │
          │    - Railway      │  │     Queues)     │  └───────────────────┘
          └───────────────────┘  └─────────────────┘
```

### Component Details

#### Frontend (React SPA)
```
Responsibilities:
- User interface rendering
- Client-side routing
- Form validation (client-side)
- State management
- API communication

Key Patterns:
- Component composition
- Custom hooks for logic reuse
- TanStack Query for server state
- Zustand for UI state
- Error boundaries for resilience
```

#### Backend (Express API)
```
Responsibilities:
- Authentication / Authorization
- Business logic
- Data validation (server-side)
- Database operations
- External service integration
- Background jobs

Key Patterns:
- Controller-Service-Repository layers
- Middleware for cross-cutting concerns
- Zod schemas for validation
- Prisma for database access
- Bull for job queues
```

#### Database (PostgreSQL)
```
Responsibilities:
- Data persistence
- Data integrity (constraints)
- Efficient querying

Key Patterns:
- Normalized schema with strategic denormalization
- Indexes for common query patterns
- Soft deletes for audit
- Timestamps on all tables
```

## Data Flow Diagrams

### Authentication Flow
```
┌────────┐     ┌────────┐     ┌────────┐     ┌────────┐
│ Client │     │  API   │     │   DB   │     │ Redis  │
└───┬────┘     └───┬────┘     └───┬────┘     └───┬────┘
    │              │              │              │
    │ POST /login  │              │              │
    │─────────────▶│              │              │
    │              │ Find user    │              │
    │              │─────────────▶│              │
    │              │◀─────────────│              │
    │              │              │              │
    │              │ Verify password             │
    │              │──────┐       │              │
    │              │◀─────┘       │              │
    │              │              │              │
    │              │ Store session│              │
    │              │─────────────────────────────▶
    │              │◀─────────────────────────────
    │              │              │              │
    │◀─────────────│              │              │
    │ JWT + Refresh│              │              │
```

### Task Creation Flow
```
┌────────┐     ┌────────┐     ┌────────┐     ┌────────┐     ┌─────────┐
│ Client │     │  API   │     │   DB   │     │ Queue  │     │ SendGrid│
└───┬────┘     └───┬────┘     └───┬────┘     └───┬────┘     └────┬────┘
    │              │              │              │               │
    │ POST /tasks  │              │              │               │
    │─────────────▶│              │              │               │
    │              │ Validate     │              │               │
    │              │──────┐       │              │               │
    │              │◀─────┘       │              │               │
    │              │              │              │               │
    │              │ Create task  │              │               │
    │              │─────────────▶│              │               │
    │              │◀─────────────│              │               │
    │              │              │              │               │
    │              │ Queue notification          │               │
    │              │─────────────────────────────▶               │
    │              │              │              │               │
    │◀─────────────│              │              │               │
    │ Task created │              │              │               │
    │              │              │              │               │
    │              │              │ Process job  │               │
    │              │              │◀─────────────│               │
    │              │              │              │ Send email    │
    │              │              │              │──────────────▶│
```

## Security Architecture

### Defense Layers
```
Layer 1: Network
├── CloudFlare DDoS protection
├── Rate limiting (100 req/min per IP)
└── HTTPS only (HSTS)

Layer 2: Application
├── Input validation (Zod schemas)
├── Output encoding (React default)
├── CSRF tokens
└── Security headers (Helmet.js)

Layer 3: Authentication
├── JWT with short expiry (15 min)
├── Refresh tokens (HTTP-only cookie)
├── Password hashing (bcrypt, cost 12)
└── Session management (Redis)

Layer 4: Authorization
├── Role-based access control
├── Resource ownership checks
└── API scoping

Layer 5: Data
├── Encryption at rest
├── Encryption in transit
├── PII handling
└── Audit logging
```

## Scaling Strategy

### Horizontal Scaling Points
| Component | Scaling Method | Trigger |
|-----------|----------------|---------|
| API servers | Add instances | CPU > 70% |
| Background workers | Add workers | Queue depth > 1000 |
| Read replicas | Add replicas | Read latency > 100ms |

### Caching Strategy
| Cache | TTL | Invalidation |
|-------|-----|--------------|
| User sessions | 24h | On logout |
| Team members list | 5min | On member change |
| Task counts | 1min | On task change |
| Static assets | 1 year | On deploy (hash) |
```

### Step 4.3: Database Design

```markdown
# Database Schema

## Entity Relationship Diagram

```
┌─────────────┐       ┌─────────────┐       ┌─────────────┐
│    teams    │       │    users    │       │    tasks    │
├─────────────┤       ├─────────────┤       ├─────────────┤
│ id (PK)     │◄──────│ team_id(FK) │   ┌──▶│ id (PK)     │
│ name        │       │ id (PK)     │◄──┼───│ created_by  │
│ created_at  │       │ email       │◄──┼───│ assigned_to │
│ updated_at  │       │ password    │   │   │ team_id(FK) │──────┐
└─────────────┘       │ name        │   │   │ title       │      │
                      │ role        │   │   │ description │      │
                      │ created_at  │   │   │ status      │      │
                      │ updated_at  │   │   │ priority    │      │
                      └─────────────┘   │   │ due_date    │      │
                                        │   │ created_at  │      │
┌─────────────┐                         │   │ updated_at  │      │
│  comments   │                         │   └─────────────┘      │
├─────────────┤                         │                        │
│ id (PK)     │                         │                        │
│ task_id(FK) │─────────────────────────┘                        │
│ user_id(FK) │                                                  │
│ content     │       ┌─────────────┐                            │
│ created_at  │       │   invites   │                            │
└─────────────┘       ├─────────────┤                            │
                      │ id (PK)     │                            │
                      │ team_id(FK) │◄───────────────────────────┘
                      │ email       │
                      │ role        │
                      │ token       │
                      │ expires_at  │
                      │ created_at  │
                      └─────────────┘
```

## Table Definitions

### teams
```sql
CREATE TABLE teams (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name VARCHAR(100) NOT NULL,
  slug VARCHAR(100) UNIQUE NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  deleted_at TIMESTAMP WITH TIME ZONE -- soft delete
);

CREATE INDEX idx_teams_slug ON teams(slug) WHERE deleted_at IS NULL;
```

### users
```sql
CREATE TABLE users (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  team_id UUID REFERENCES teams(id),
  email VARCHAR(255) UNIQUE NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  name VARCHAR(100) NOT NULL,
  role VARCHAR(20) NOT NULL DEFAULT 'member'
    CHECK (role IN ('owner', 'admin', 'member')),
  email_verified_at TIMESTAMP WITH TIME ZONE,
  last_login_at TIMESTAMP WITH TIME ZONE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  deleted_at TIMESTAMP WITH TIME ZONE
);

CREATE INDEX idx_users_email ON users(email) WHERE deleted_at IS NULL;
CREATE INDEX idx_users_team ON users(team_id) WHERE deleted_at IS NULL;
```

### tasks
```sql
CREATE TABLE tasks (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  team_id UUID NOT NULL REFERENCES teams(id),
  title VARCHAR(200) NOT NULL,
  description TEXT,
  status VARCHAR(20) NOT NULL DEFAULT 'todo'
    CHECK (status IN ('todo', 'in_progress', 'done')),
  priority VARCHAR(20) NOT NULL DEFAULT 'medium'
    CHECK (priority IN ('low', 'medium', 'high', 'urgent')),
  due_date DATE,
  created_by UUID NOT NULL REFERENCES users(id),
  assigned_to UUID REFERENCES users(id),
  position INTEGER NOT NULL DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  deleted_at TIMESTAMP WITH TIME ZONE
);

-- For board view (tasks by team and status)
CREATE INDEX idx_tasks_board ON tasks(team_id, status, position)
  WHERE deleted_at IS NULL;

-- For my tasks view
CREATE INDEX idx_tasks_assignee ON tasks(assigned_to, status)
  WHERE deleted_at IS NULL;

-- For due date queries
CREATE INDEX idx_tasks_due ON tasks(due_date)
  WHERE deleted_at IS NULL AND due_date IS NOT NULL;
```

### comments
```sql
CREATE TABLE comments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  task_id UUID NOT NULL REFERENCES tasks(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES users(id),
  content TEXT NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  deleted_at TIMESTAMP WITH TIME ZONE
);

CREATE INDEX idx_comments_task ON comments(task_id, created_at)
  WHERE deleted_at IS NULL;
```

### invites
```sql
CREATE TABLE invites (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  team_id UUID NOT NULL REFERENCES teams(id),
  email VARCHAR(255) NOT NULL,
  role VARCHAR(20) NOT NULL DEFAULT 'member',
  token VARCHAR(64) UNIQUE NOT NULL,
  invited_by UUID NOT NULL REFERENCES users(id),
  expires_at TIMESTAMP WITH TIME ZONE NOT NULL,
  accepted_at TIMESTAMP WITH TIME ZONE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_invites_token ON invites(token)
  WHERE accepted_at IS NULL;
CREATE INDEX idx_invites_email ON invites(email, team_id);
```

## Migration Strategy

### Principles
1. All migrations must be reversible
2. No data-destructive changes in production
3. Large data migrations run in batches
4. Test migrations against production-like data

### Migration File Format
```typescript
// migrations/20240115_create_tasks_table.ts
export async function up(db) {
  await db.schema.createTable('tasks', (table) => {
    table.uuid('id').primary().defaultTo(db.raw('gen_random_uuid()'));
    // ... rest of schema
  });
}

export async function down(db) {
  await db.schema.dropTable('tasks');
}
```
```

### Step 4.4: API Design

```markdown
# API Specification

## Overview

### Base URL
- Development: `http://localhost:3001/api/v1`
- Staging: `https://api.staging.taskflow.app/v1`
- Production: `https://api.taskflow.app/v1`

### Versioning
- URL-based versioning: `/v1/`, `/v2/`
- Breaking changes require new version
- Old versions supported for 12 months

### Authentication
- Type: Bearer token (JWT)
- Header: `Authorization: Bearer <access_token>`
- Access token expiry: 15 minutes
- Refresh token: HTTP-only cookie, 7 days

### Request Format
```
Content-Type: application/json
Accept: application/json
```

### Response Format

#### Success Response
```json
{
  "success": true,
  "data": { ... },
  "meta": {
    "requestId": "req_abc123"
  }
}
```

#### Error Response
```json
{
  "success": false,
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Human readable message",
    "details": [
      {
        "field": "email",
        "message": "Invalid email format"
      }
    ]
  },
  "meta": {
    "requestId": "req_abc123"
  }
}
```

#### Paginated Response
```json
{
  "success": true,
  "data": [ ... ],
  "pagination": {
    "page": 1,
    "limit": 20,
    "total": 150,
    "totalPages": 8,
    "hasNext": true,
    "hasPrev": false
  }
}
```

### Error Codes
| Code | HTTP Status | Description |
|------|-------------|-------------|
| VALIDATION_ERROR | 400 | Invalid input data |
| UNAUTHORIZED | 401 | Missing or invalid token |
| FORBIDDEN | 403 | Insufficient permissions |
| NOT_FOUND | 404 | Resource not found |
| CONFLICT | 409 | Resource conflict |
| RATE_LIMITED | 429 | Too many requests |
| INTERNAL_ERROR | 500 | Server error |

### Rate Limiting
| Endpoint Type | Limit | Window |
|---------------|-------|--------|
| Authentication | 5 | 15 minutes |
| API (authenticated) | 100 | 1 minute |
| API (unauthenticated) | 20 | 1 minute |

Headers returned:
```
X-RateLimit-Limit: 100
X-RateLimit-Remaining: 95
X-RateLimit-Reset: 1642012800
```

---

## Endpoints

### Authentication

#### POST /auth/register
Create a new user account.

**Request:**
```json
{
  "email": "user@example.com",
  "password": "SecurePass123!",
  "name": "John Doe"
}
```

**Validation:**
| Field | Rules |
|-------|-------|
| email | Required, valid email, max 255 |
| password | Required, min 8, requires uppercase, lowercase, number |
| name | Required, min 2, max 100 |

**Response (201):**
```json
{
  "success": true,
  "data": {
    "user": {
      "id": "usr_abc123",
      "email": "user@example.com",
      "name": "John Doe",
      "createdAt": "2024-01-15T10:30:00Z"
    },
    "accessToken": "eyJhbG...",
    "expiresIn": 900
  }
}
```

**Errors:**
| Code | Scenario |
|------|----------|
| VALIDATION_ERROR | Invalid input |
| CONFLICT | Email already exists |

---

#### POST /auth/login
Authenticate and get tokens.

**Request:**
```json
{
  "email": "user@example.com",
  "password": "SecurePass123!"
}
```

**Response (200):**
```json
{
  "success": true,
  "data": {
    "user": {
      "id": "usr_abc123",
      "email": "user@example.com",
      "name": "John Doe",
      "team": {
        "id": "team_xyz",
        "name": "Acme Team",
        "role": "admin"
      }
    },
    "accessToken": "eyJhbG...",
    "expiresIn": 900
  }
}
```

**Cookies Set:**
```
Set-Cookie: refreshToken=xyz...; HttpOnly; Secure; SameSite=Strict; Path=/api/v1/auth; Max-Age=604800
```

**Errors:**
| Code | Scenario |
|------|----------|
| UNAUTHORIZED | Invalid credentials |
| FORBIDDEN | Account locked |

---

#### POST /auth/refresh
Get new access token using refresh token.

**Request:** (No body, uses cookie)

**Response (200):**
```json
{
  "success": true,
  "data": {
    "accessToken": "eyJhbG...",
    "expiresIn": 900
  }
}
```

---

#### POST /auth/logout
Invalidate refresh token.

**Response (200):**
```json
{
  "success": true,
  "data": {
    "message": "Logged out successfully"
  }
}
```

---

### Tasks

#### GET /tasks
List tasks for current user's team.

**Query Parameters:**
| Param | Type | Default | Description |
|-------|------|---------|-------------|
| status | string | - | Filter: todo, in_progress, done |
| priority | string | - | Filter: low, medium, high, urgent |
| assignee | string | - | Filter by user ID |
| search | string | - | Search in title/description |
| page | number | 1 | Page number |
| limit | number | 20 | Items per page (max 100) |
| sort | string | -createdAt | Sort field with direction |

**Response (200):**
```json
{
  "success": true,
  "data": [
    {
      "id": "task_abc123",
      "title": "Implement login page",
      "description": "Create the login page with...",
      "status": "in_progress",
      "priority": "high",
      "dueDate": "2024-01-20",
      "createdBy": {
        "id": "usr_xyz",
        "name": "John Doe"
      },
      "assignedTo": {
        "id": "usr_abc",
        "name": "Jane Smith"
      },
      "commentCount": 3,
      "createdAt": "2024-01-15T10:30:00Z",
      "updatedAt": "2024-01-16T14:20:00Z"
    }
  ],
  "pagination": {
    "page": 1,
    "limit": 20,
    "total": 45,
    "totalPages": 3
  }
}
```

---

#### POST /tasks
Create a new task.

**Request:**
```json
{
  "title": "Implement login page",
  "description": "Create the login page following the design...",
  "priority": "high",
  "dueDate": "2024-01-20",
  "assignedTo": "usr_abc123"
}
```

**Validation:**
| Field | Rules |
|-------|-------|
| title | Required, min 1, max 200 |
| description | Optional, max 10000 |
| priority | Optional, enum: low/medium/high/urgent, default: medium |
| dueDate | Optional, must be today or future |
| assignedTo | Optional, must be team member |

**Response (201):**
```json
{
  "success": true,
  "data": {
    "id": "task_abc123",
    "title": "Implement login page",
    "status": "todo",
    "priority": "high",
    "dueDate": "2024-01-20",
    "assignedTo": {
      "id": "usr_abc123",
      "name": "Jane Smith"
    },
    "createdBy": {
      "id": "usr_xyz",
      "name": "John Doe"
    },
    "createdAt": "2024-01-15T10:30:00Z"
  }
}
```

**Side Effects:**
- Email notification sent to assignee (async)

---

#### GET /tasks/:id
Get task details.

**Response (200):**
```json
{
  "success": true,
  "data": {
    "id": "task_abc123",
    "title": "Implement login page",
    "description": "Full markdown description...",
    "status": "in_progress",
    "priority": "high",
    "dueDate": "2024-01-20",
    "createdBy": {
      "id": "usr_xyz",
      "name": "John Doe",
      "avatar": "https://..."
    },
    "assignedTo": {
      "id": "usr_abc",
      "name": "Jane Smith",
      "avatar": "https://..."
    },
    "comments": [
      {
        "id": "com_123",
        "content": "Started working on this",
        "user": { "id": "usr_abc", "name": "Jane Smith" },
        "createdAt": "2024-01-16T09:00:00Z"
      }
    ],
    "createdAt": "2024-01-15T10:30:00Z",
    "updatedAt": "2024-01-16T14:20:00Z"
  }
}
```

---

#### PATCH /tasks/:id
Update a task.

**Request:**
```json
{
  "title": "Updated title",
  "status": "done"
}
```

**Authorization:** Creator, assignee, or admin

**Response (200):** Updated task object

---

#### DELETE /tasks/:id
Delete a task (soft delete).

**Authorization:** Creator or admin

**Response (200):**
```json
{
  "success": true,
  "data": {
    "message": "Task deleted successfully"
  }
}
```

---

[Continue for all endpoints: Teams, Users, Comments, Invites...]
```

---

## Phase 5: Testing Strategy

```markdown
# Testing Strategy

## Testing Pyramid

```
                    ┌─────────┐
                    │   E2E   │  5%  - Critical paths only
                   ─┼─────────┼─
                  / │ Integr. │ \ 15% - API, component integration
                 /  └─────────┘  \
                /   ┌───────────┐ \
               /    │   Unit    │  \ 80% - Functions, components
              ──────┴───────────┴────
```

## Testing Categories

### Unit Tests
**Scope:** Individual functions, components, hooks
**Tools:** Vitest, React Testing Library
**Coverage Target:** 80%

```typescript
// Example: Testing a validation function
describe('validateTaskTitle', () => {
  it('returns error for empty title', () => {
    expect(validateTaskTitle('')).toEqual({
      valid: false,
      error: 'Title is required'
    });
  });

  it('returns error for title over 200 chars', () => {
    const longTitle = 'a'.repeat(201);
    expect(validateTaskTitle(longTitle)).toEqual({
      valid: false,
      error: 'Title must be under 200 characters'
    });
  });

  it('returns valid for acceptable title', () => {
    expect(validateTaskTitle('Valid task title')).toEqual({
      valid: true,
      error: null
    });
  });
});
```

### Integration Tests
**Scope:** API endpoints, database operations, component trees
**Tools:** Supertest, React Testing Library
**Coverage Target:** 60%

```typescript
// Example: Testing API endpoint
describe('POST /api/tasks', () => {
  it('creates task with valid data', async () => {
    const response = await request(app)
      .post('/api/tasks')
      .set('Authorization', `Bearer ${validToken}`)
      .send({
        title: 'New task',
        priority: 'high'
      });

    expect(response.status).toBe(201);
    expect(response.body.data.title).toBe('New task');
    expect(response.body.data.status).toBe('todo');
  });

  it('returns 401 without auth', async () => {
    const response = await request(app)
      .post('/api/tasks')
      .send({ title: 'New task' });

    expect(response.status).toBe(401);
  });

  it('returns 400 for invalid data', async () => {
    const response = await request(app)
      .post('/api/tasks')
      .set('Authorization', `Bearer ${validToken}`)
      .send({ title: '' });

    expect(response.status).toBe(400);
    expect(response.body.error.code).toBe('VALIDATION_ERROR');
  });
});
```

### E2E Tests
**Scope:** Critical user journeys
**Tools:** Playwright
**Coverage:** Top 5-10 user flows

```typescript
// Example: E2E test for task creation
test('user can create and complete a task', async ({ page }) => {
  // Login
  await page.goto('/login');
  await page.fill('[name="email"]', 'test@example.com');
  await page.fill('[name="password"]', 'password123');
  await page.click('button[type="submit"]');

  // Wait for dashboard
  await expect(page).toHaveURL('/dashboard');

  // Create task
  await page.click('text=Add Task');
  await page.fill('[name="title"]', 'E2E Test Task');
  await page.selectOption('[name="priority"]', 'high');
  await page.click('text=Create Task');

  // Verify task appears
  await expect(page.locator('text=E2E Test Task')).toBeVisible();

  // Move to done
  const task = page.locator('[data-testid="task-card"]').filter({ hasText: 'E2E Test Task' });
  const doneColumn = page.locator('[data-testid="column-done"]');
  await task.dragTo(doneColumn);

  // Verify moved
  await expect(doneColumn.locator('text=E2E Test Task')).toBeVisible();
});
```

## Test Data Management

### Fixtures
```typescript
// fixtures/users.ts
export const testUsers = {
  admin: {
    id: 'usr_admin',
    email: 'admin@test.com',
    name: 'Admin User',
    role: 'admin'
  },
  member: {
    id: 'usr_member',
    email: 'member@test.com',
    name: 'Member User',
    role: 'member'
  }
};

// fixtures/tasks.ts
export const testTasks = {
  todo: {
    id: 'task_todo',
    title: 'Todo Task',
    status: 'todo',
    priority: 'medium'
  },
  // ... more fixtures
};
```

### Database Seeding
```typescript
// tests/setup.ts
beforeEach(async () => {
  await db.truncateAll();
  await db.seed('test-data');
});

afterAll(async () => {
  await db.close();
});
```

## Test Coverage Requirements

| Area | Minimum | Target |
|------|---------|--------|
| Business logic | 90% | 95% |
| API endpoints | 80% | 90% |
| React components | 70% | 80% |
| Utility functions | 90% | 95% |
| Overall | 80% | 85% |

## CI/CD Integration

```yaml
# .github/workflows/test.yml
name: Tests
on: [push, pull_request]

jobs:
  unit-tests:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
      - run: pnpm install
      - run: pnpm test:unit --coverage
      - uses: codecov/codecov-action@v3

  integration-tests:
    runs-on: ubuntu-latest
    services:
      postgres:
        image: postgres:15
        env:
          POSTGRES_PASSWORD: test
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
      - run: pnpm install
      - run: pnpm test:integration

  e2e-tests:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
      - run: pnpm install
      - run: pnpm build
      - run: pnpm test:e2e
```
```

---

## Phase 6: Deployment and Operations Planning

```markdown
# Deployment and Operations Plan

## Environment Strategy

### Environments
| Environment | Purpose | URL | Data |
|-------------|---------|-----|------|
| Local | Development | localhost:3000 | Seed data |
| Preview | PR review | pr-123.taskflow.app | Seed data |
| Staging | Pre-production testing | staging.taskflow.app | Anonymized prod |
| Production | Live users | taskflow.app | Real data |

### Environment Parity
- Same Docker images across all environments
- Same database schema (version controlled)
- Environment-specific config via env vars only

## CI/CD Pipeline

### Pipeline Stages
```
┌─────────┐    ┌─────────┐    ┌─────────┐    ┌─────────┐    ┌─────────┐
│  Code   │───▶│  Build  │───▶│  Test   │───▶│ Deploy  │───▶│ Verify  │
│  Push   │    │         │    │         │    │ Staging │    │         │
└─────────┘    └─────────┘    └─────────┘    └────┬────┘    └─────────┘
                                                  │
                                                  ▼
                                            ┌─────────┐
                                            │ Deploy  │
                                            │  Prod   │
                                            └─────────┘
```

### Stage Details

#### Build Stage
- Install dependencies
- Run linting
- Run type checking
- Build frontend
- Build backend
- Build Docker images
- Push to registry

#### Test Stage
- Run unit tests
- Run integration tests
- Run E2E tests (critical paths)
- Security scanning (Snyk)
- Generate coverage report

#### Deploy Staging
- Deploy to staging environment
- Run database migrations
- Run smoke tests
- Notify team

#### Deploy Production
- Manual approval required
- Blue-green deployment
- Run smoke tests
- Monitor for 15 minutes
- Auto-rollback on errors

## Monitoring and Alerting

### Metrics to Track

#### Application Metrics
| Metric | Target | Alert Threshold |
|--------|--------|-----------------|
| Response time (p95) | < 200ms | > 500ms |
| Error rate | < 0.1% | > 1% |
| Request rate | - | ±50% from baseline |
| Active users | - | -30% from baseline |

#### Infrastructure Metrics
| Metric | Target | Alert Threshold |
|--------|--------|-----------------|
| CPU usage | < 60% | > 80% |
| Memory usage | < 70% | > 85% |
| Disk usage | < 70% | > 85% |
| Database connections | < 80% | > 90% |

#### Business Metrics
| Metric | Description | Tracking |
|--------|-------------|----------|
| Daily active users | Unique users per day | Mixpanel |
| Tasks created | Tasks created per day | Mixpanel |
| Team signups | New teams per week | Mixpanel |

### Alerting Rules

| Severity | Response Time | Examples |
|----------|--------------|----------|
| Critical | 15 minutes | Site down, data loss risk |
| High | 1 hour | Feature broken, errors spiking |
| Medium | 4 hours | Performance degraded |
| Low | 24 hours | Non-critical warnings |

### On-Call Schedule
- Weekly rotation
- Primary and secondary on-call
- Escalation path documented
- Runbooks for common issues

## Runbooks

### Runbook: High Error Rate
```markdown
## Symptoms
- Error rate > 1% for 5+ minutes
- Sentry alerts firing

## Investigation Steps
1. Check Sentry for error details
2. Check recent deployments
3. Check external service status
4. Check database performance

## Mitigation
1. If deployment related: Rollback
2. If external service: Enable fallback
3. If database: Scale or optimize

## Resolution
1. Fix root cause
2. Deploy fix (or keep rollback)
3. Write postmortem if significant
```

### Runbook: Database Performance
```markdown
## Symptoms
- Response times increasing
- Database CPU high
- Connection pool exhausted

## Investigation Steps
1. Check slow query log
2. Check connection count
3. Check active transactions
4. Check recent schema changes

## Mitigation
1. Kill long-running queries
2. Increase connection limit temporarily
3. Scale database if needed

## Resolution
1. Optimize problematic queries
2. Add missing indexes
3. Review connection pool settings
```

## Rollback Plan

### Automated Rollback Triggers
- Error rate > 5% for 2 minutes
- Health check failures
- Response time > 5s for 5 minutes

### Manual Rollback Process
```bash
# 1. Identify last good version
git log --oneline -10

# 2. Deploy previous version
./deploy.sh rollback v1.2.3

# 3. Verify rollback
./verify.sh production

# 4. Notify team
./notify.sh "Rolled back to v1.2.3 due to [reason]"
```

### Database Rollback
- Migrations must be reversible
- Test rollback in staging first
- Keep 24-hour backup readily available
```

---

## Phase 7: AI-Ready Documentation

### Step 7.1: Project Context Document

```markdown
# AI-CONTEXT.md

## Project Overview
TaskFlow is a collaborative task management application for small teams (5-20 people). It provides a simple way to create, assign, and track tasks without the complexity of enterprise tools.

Built with React 18 + TypeScript frontend, Express.js + TypeScript backend, and PostgreSQL database.

## Quick Facts
- **Type:** Full-stack web application
- **Users:** Team managers and team members
- **Scale:** Up to 50 concurrent users per team
- **Data:** Tasks, teams, users, comments

## Technology Stack

### Frontend
- React 18 with TypeScript (strict mode)
- Tailwind CSS for styling
- Zustand for state management
- TanStack Query for server state
- React Hook Form for forms
- Vitest + React Testing Library for tests

### Backend
- Node.js 20 LTS
- Express.js 4.x with TypeScript
- Prisma ORM for database
- Zod for validation
- JWT for authentication
- Jest for tests

### Database
- PostgreSQL 15
- Key tables: users, teams, tasks, comments, invites

## Project Structure
```
taskflow/
├── frontend/
│   ├── src/
│   │   ├── components/       # Reusable UI components
│   │   │   ├── ui/           # Base components (Button, Input, etc.)
│   │   │   └── features/     # Feature-specific components
│   │   ├── pages/            # Route pages
│   │   ├── hooks/            # Custom React hooks
│   │   ├── services/         # API client functions
│   │   ├── stores/           # Zustand stores
│   │   ├── types/            # TypeScript types
│   │   ├── utils/            # Helper functions
│   │   └── App.tsx
│   ├── tests/
│   └── package.json
├── backend/
│   ├── src/
│   │   ├── routes/           # Express route definitions
│   │   ├── controllers/      # Request handlers
│   │   ├── services/         # Business logic
│   │   ├── repositories/     # Database access
│   │   ├── middleware/       # Express middleware
│   │   ├── schemas/          # Zod validation schemas
│   │   ├── types/            # TypeScript types
│   │   ├── utils/            # Helper functions
│   │   └── index.ts
│   ├── prisma/
│   │   └── schema.prisma
│   ├── tests/
│   └── package.json
└── docs/
```

## Coding Conventions

### TypeScript
- Strict mode enabled
- Explicit return types on functions
- Interfaces for object shapes (not types)
- No `any` - use `unknown` if needed

### Naming
| Item | Convention | Example |
|------|------------|---------|
| Files | kebab-case | `task-service.ts` |
| Components | PascalCase | `TaskCard.tsx` |
| Functions | camelCase | `createTask()` |
| Constants | UPPER_SNAKE | `MAX_TITLE_LENGTH` |
| Types/Interfaces | PascalCase | `TaskStatus` |
| Database tables | snake_case | `task_comments` |
| API endpoints | kebab-case | `/api/tasks/:id` |

### File Organization
- One component per file
- Co-locate tests: `Component.tsx` + `Component.test.tsx`
- Co-locate styles: `Component.tsx` + `Component.module.css`
- Index files for public exports

## Key Patterns

### API Response Format
```typescript
// Always use this format
interface ApiResponse<T> {
  success: boolean;
  data?: T;
  error?: {
    code: string;
    message: string;
    details?: Array<{ field: string; message: string }>;
  };
  meta?: {
    requestId: string;
  };
}
```

### Error Handling (Backend)
```typescript
// Use AppError for expected errors
import { AppError } from '@/utils/errors';

// In services
if (!task) {
  throw new AppError('NOT_FOUND', 'Task not found', 404);
}

// In controllers
export async function createTask(req: Request, res: Response, next: NextFunction) {
  try {
    const task = await taskService.create(req.body, req.user);
    res.status(201).json({ success: true, data: task });
  } catch (error) {
    next(error); // Error middleware handles it
  }
}
```

### React Components
```typescript
// Always use this structure
interface TaskCardProps {
  task: Task;
  onEdit?: (task: Task) => void;
  className?: string;
}

export function TaskCard({ task, onEdit, className }: TaskCardProps) {
  // Hooks first
  const [isHovered, setIsHovered] = useState(false);

  // Derived state
  const isOverdue = task.dueDate && isPast(task.dueDate);

  // Event handlers
  const handleClick = () => {
    onEdit?.(task);
  };

  // Render
  return (
    <div className={cn('task-card', className)} onClick={handleClick}>
      {/* ... */}
    </div>
  );
}
```

### Data Fetching (Frontend)
```typescript
// Use TanStack Query
import { useQuery, useMutation, useQueryClient } from '@tanstack/react-query';

// Queries
export function useTasks(filters: TaskFilters) {
  return useQuery({
    queryKey: ['tasks', filters],
    queryFn: () => taskService.list(filters),
  });
}

// Mutations with optimistic updates
export function useCreateTask() {
  const queryClient = useQueryClient();

  return useMutation({
    mutationFn: taskService.create,
    onMutate: async (newTask) => {
      // Optimistic update
      await queryClient.cancelQueries({ queryKey: ['tasks'] });
      const previous = queryClient.getQueryData(['tasks']);
      queryClient.setQueryData(['tasks'], (old) => [...old, newTask]);
      return { previous };
    },
    onError: (err, newTask, context) => {
      // Rollback on error
      queryClient.setQueryData(['tasks'], context.previous);
    },
    onSettled: () => {
      queryClient.invalidateQueries({ queryKey: ['tasks'] });
    },
  });
}
```

### Validation (Backend)
```typescript
// schemas/task.schema.ts
import { z } from 'zod';

export const createTaskSchema = z.object({
  title: z.string().min(1).max(200),
  description: z.string().max(10000).optional(),
  priority: z.enum(['low', 'medium', 'high', 'urgent']).default('medium'),
  dueDate: z.string().datetime().optional(),
  assignedTo: z.string().uuid().optional(),
});

export type CreateTaskInput = z.infer<typeof createTaskSchema>;

// In route
router.post('/tasks',
  authMiddleware,
  validate(createTaskSchema),
  taskController.create
);
```

## Key Files Reference

### Backend
- Entry point: `backend/src/index.ts`
- Routes index: `backend/src/routes/index.ts`
- Prisma schema: `backend/prisma/schema.prisma`
- Auth middleware: `backend/src/middleware/auth.ts`
- Error handler: `backend/src/middleware/error.ts`

### Frontend
- Entry point: `frontend/src/main.tsx`
- App routes: `frontend/src/App.tsx`
- API client: `frontend/src/services/api.ts`
- Auth store: `frontend/src/stores/authStore.ts`
- Type definitions: `frontend/src/types/index.ts`

## Current Implementation Status

### Completed
- [x] User authentication (login, register, logout)
- [x] Team creation and management
- [x] User invitation system
- [x] Basic UI components (Button, Input, Modal, etc.)

### In Progress
- [ ] Task CRUD operations
- [ ] Task board view

### Planned
- [ ] Team dashboard
- [ ] Email notifications
- [ ] Task comments

## Common AI Prompts for This Project

### Creating an API Endpoint
```
Create an Express route handler for [METHOD] /api/[path].

Follow these project conventions:
- Use authMiddleware for protected routes
- Validate input with Zod (schema in schemas/[name].schema.ts)
- Use service layer for business logic
- Return { success: true, data: ... } format
- Handle errors with next(error)

Reference: backend/src/routes/auth.routes.ts
```

### Creating a React Component
```
Create a React component called [Name].

Props: [list props]

Follow these project conventions:
- TypeScript with explicit interface for props
- Tailwind CSS for styling
- Use cn() utility for conditional classes
- Include loading and error states if data-fetching
- Add data-testid for testing

Reference: frontend/src/components/features/TaskCard.tsx
```

### Writing Tests
```
Write tests for [function/component].

Follow these project conventions:
- Use Vitest for backend, Vitest + RTL for frontend
- Test file: [name].test.ts(x) next to source file
- Include happy path, edge cases, and error cases
- Use fixtures from tests/fixtures/

Reference: backend/src/services/__tests__/task.service.test.ts
```
```

### Step 7.2: Feature Implementation Guides

Create one for each major feature:

```markdown
# Feature Guide: Task Management

## Overview
CRUD operations for tasks including creation, viewing, editing, deleting, and status changes.

## User Stories
- US-001: Create task
- US-002: View tasks
- US-003: Edit task
- US-004: Delete task
- US-005: Change status (drag and drop)

## Implementation Order

### Phase 1: Backend (Day 1-2)
1. Create Prisma schema for Task model
2. Create Zod validation schemas
3. Implement TaskService with CRUD operations
4. Create API routes
5. Write integration tests

### Phase 2: Frontend (Day 3-4)
1. Create TaskCard component
2. Create TaskModal (create/edit)
3. Create TaskBoard with columns
4. Implement drag and drop
5. Connect to API with TanStack Query
6. Write component tests

### Phase 3: Polish (Day 5)
1. Add optimistic updates
2. Add error handling UI
3. Add loading skeletons
4. E2E test for critical path

## Detailed Prompts

### Backend: Create Task Model
```
Add Task model to Prisma schema (backend/prisma/schema.prisma).

Fields:
- id: UUID, auto-generated
- teamId: UUID, required, FK to Team
- title: String, max 200, required
- description: String, optional (Text type)
- status: Enum (TODO, IN_PROGRESS, DONE), default TODO
- priority: Enum (LOW, MEDIUM, HIGH, URGENT), default MEDIUM
- dueDate: DateTime, optional
- position: Int, default 0 (for ordering)
- createdBy: UUID, FK to User
- assignedTo: UUID, optional, FK to User
- createdAt, updatedAt: DateTime

Add appropriate indexes for:
- team + status (board view)
- assignedTo + status (my tasks)
- dueDate (upcoming)

Reference existing models in schema for patterns.
```

### Backend: Create Task Service
```
Create TaskService in backend/src/services/task.service.ts.

Methods needed:
1. create(data: CreateTaskInput, userId: string, teamId: string): Task
2. findById(id: string, teamId: string): Task | null
3. findAll(teamId: string, filters: TaskFilters): Task[]
4. update(id: string, data: UpdateTaskInput, userId: string): Task
5. delete(id: string, userId: string): void
6. updatePosition(id: string, status: string, position: number): Task

Business rules:
- Only team members can create tasks
- Only creator, assignee, or admin can edit
- Only creator or admin can delete
- Validate assignee is team member

Follow patterns from backend/src/services/auth.service.ts.
Use TaskRepository for database access.
```

### Frontend: Create TaskCard
```
Create TaskCard component in frontend/src/components/features/TaskCard.tsx.

Props:
- task: Task (see types/task.ts)
- onClick?: () => void
- isDragging?: boolean
- className?: string

Display:
- Priority indicator (colored left border)
- Title (truncate if long)
- Description preview (2 lines max)
- Assignee avatar
- Due date (red if overdue)
- Comment count

States:
- Default
- Hover (subtle shadow)
- Dragging (elevated, slight opacity)

Make it draggable (we'll use @dnd-kit).
Add data-testid="task-card" and data-task-id={task.id}.

Follow patterns from existing components.
Use Tailwind for styling.
```

[Continue with more prompts for each component...]
```

---

## Estimation and Budgeting

```markdown
# Project Estimation

## Estimation Approach

### Story Point Scale
| Points | Complexity | Typical Duration | Example |
|--------|------------|------------------|---------|
| 1 | Trivial | < 2 hours | Fix typo, add log |
| 2 | Simple | 2-4 hours | Add validation, simple component |
| 3 | Medium | 4-8 hours | New API endpoint, form component |
| 5 | Complex | 1-2 days | Feature with multiple parts |
| 8 | Very Complex | 2-3 days | Complex feature, integration |
| 13 | Epic | 3-5 days | Major feature, should be split |

### Velocity Assumptions
| Scenario | Points/Sprint | Notes |
|----------|---------------|-------|
| Solo developer | 15-20 | 2-week sprints |
| Small team (3) | 30-40 | 2-week sprints |
| With AI assistance | +20-30% | Based on task type |

## Project Estimate

### Feature Breakdown
| Feature | Stories | Total Points | Estimated Days |
|---------|---------|--------------|----------------|
| Authentication | 4 | 13 | 3 |
| Team Management | 5 | 16 | 4 |
| Task CRUD | 6 | 21 | 5 |
| Task Board | 4 | 18 | 4 |
| Dashboard | 3 | 13 | 3 |
| Notifications | 3 | 10 | 2 |
| **Total** | **25** | **91** | **21** |

### Buffer and Risk
| Factor | Adjustment |
|--------|------------|
| Unknowns/complexity | +20% |
| Testing/QA | +15% |
| Deployment/DevOps | +10% |
| Documentation | +5% |
| **Total Buffer** | **+50%** |

### Final Estimate
- **Base:** 21 days
- **With buffer:** 32 days (~6.5 weeks)
- **Recommended timeline:** 8 weeks

## Budget Estimate

### Development Costs
| Item | Quantity | Rate | Total |
|------|----------|------|-------|
| Developer time | 320 hours | $X/hr | $X |
| Design (if external) | 40 hours | $X/hr | $X |
| QA (if external) | 20 hours | $X/hr | $X |

### Infrastructure Costs (Monthly)
| Service | Tier | Monthly Cost |
|---------|------|--------------|
| Hosting (Railway) | Pro | $20 |
| Database (Railway) | Pro | $20 |
| Email (SendGrid) | Free | $0 |
| Monitoring (Sentry) | Team | $26 |
| **Total Monthly** | | **$66** |

### Third-Party Services
| Service | Purpose | Cost |
|---------|---------|------|
| Domain | taskflow.app | $12/year |
| SSL | Included | $0 |

## ROI Considerations
[Business case and expected return]
```

---

## Risk Assessment and Mitigation

```markdown
# Risk Assessment

## Risk Matrix

### High Impact, High Probability
| Risk | Impact | Probability | Mitigation |
|------|--------|-------------|------------|
| Scope creep | Delays, budget overrun | High | Strict change control, MVP focus |
| Key person unavailable | Delays | Medium | Documentation, knowledge sharing |

### High Impact, Low Probability
| Risk | Impact | Probability | Mitigation |
|------|--------|-------------|------------|
| Security breach | Reputation, legal | Low | Security review, penetration testing |
| Data loss | User trust, legal | Low | Backups, DR testing |

### Low Impact, High Probability
| Risk | Impact | Probability | Mitigation |
|------|--------|-------------|------------|
| Third-party API changes | Rework needed | Medium | Abstraction layer, monitoring |
| Browser compatibility issues | User complaints | Medium | Testing matrix, progressive enhancement |

### Technical Risks
| Risk | Impact | Mitigation |
|------|--------|------------|
| Performance issues at scale | User experience | Load testing early, monitoring |
| Database bottlenecks | Slow queries | Indexing strategy, query optimization |
| AI-generated code quality | Bugs, security | Code review requirements, testing |

## Contingency Plans

### If Timeline Slips
1. Reduce scope to core features
2. Defer non-essential features to v1.1
3. Increase team size (if budget allows)
4. Extend deadline (if possible)

### If Budget Runs Out
1. Launch with reduced feature set
2. Use free tier services longer
3. Seek additional funding
4. Reduce quality bar (last resort)

### If Key Technology Fails
| Technology | Backup Plan |
|------------|-------------|
| Railway hosting | Switch to Render or Fly.io |
| SendGrid email | Switch to Postmark or SES |
| PostgreSQL | Schema compatible with alternatives |
```

---

## Sprint and Iteration Planning

```markdown
# Sprint Planning

## Sprint Structure
- Duration: 2 weeks
- Planning: Monday morning (2 hours)
- Daily standup: 15 minutes
- Review: Friday afternoon (1 hour)
- Retro: Friday afternoon (30 minutes)

## Sprint 1: Foundation

### Goals
- Project setup complete
- Authentication working
- Basic UI framework

### Stories
| ID | Story | Points | Assignee |
|----|-------|--------|----------|
| US-010 | User registration | 5 | Dev 1 |
| US-011 | User login | 3 | Dev 1 |
| US-012 | Logout and sessions | 2 | Dev 1 |
| TECH-001 | Project scaffolding | 3 | Dev 2 |
| TECH-002 | CI/CD setup | 3 | Dev 2 |
| TECH-003 | Design system setup | 5 | Dev 2 |

**Total: 21 points**

### Definition of Done (Sprint)
- [ ] All stories meet individual DoD
- [ ] Integration tests passing
- [ ] Deployed to staging
- [ ] Demo ready for stakeholders

## Sprint 2: Team & Tasks Foundation

### Goals
- Team creation and management
- Basic task CRUD

### Stories
| ID | Story | Points | Assignee |
|----|-------|--------|----------|
| US-015 | Create team | 5 | Dev 1 |
| US-016 | Invite team members | 5 | Dev 1 |
| US-001 | Create task | 5 | Dev 2 |
| US-002 | View task list | 3 | Dev 2 |
| US-003 | Edit task | 3 | Dev 2 |

**Total: 21 points**

[Continue for remaining sprints...]

## Backlog Prioritization

### MoSCoW Method
| Priority | Features |
|----------|----------|
| **Must Have** | Auth, Tasks CRUD, Team basics |
| **Should Have** | Dashboard, Notifications, Comments |
| **Could Have** | File attachments, Integrations |
| **Won't Have** | Time tracking, Billing, Mobile app |

### Release Plan
| Release | Features | Target |
|---------|----------|--------|
| MVP (v1.0) | Auth, Teams, Tasks | Week 6 |
| v1.1 | Dashboard, Notifications | Week 8 |
| v1.2 | Comments, Polish | Week 10 |
```

---

## Documentation Templates

[Include all templates from earlier sections plus:]

```markdown
# Template: Daily Standup Notes

## Date: [YYYY-MM-DD]

### [Developer Name]
**Yesterday:**
- [What was completed]

**Today:**
- [What will be worked on]

**Blockers:**
- [Any blockers or concerns]

### AI Assistance Notes
- [Useful prompts discovered]
- [Issues with AI-generated code]
- [Time saved estimate]
```

```markdown
# Template: Sprint Retrospective

## Sprint: [Number]
## Date: [YYYY-MM-DD]

### What Went Well
- [Item 1]
- [Item 2]

### What Could Be Improved
- [Item 1]
- [Item 2]

### Action Items
| Action | Owner | Due |
|--------|-------|-----|
| [Action 1] | [Name] | [Date] |

### AI-Specific Learnings
- **Effective prompts:** [List]
- **Patterns to avoid:** [List]
- **New prompt templates:** [List]
```

---

## Working with Existing Projects

This section covers how to plan and add new features/requirements to existing codebases using AI-assisted development.

### The Existing Project Challenge

```
New Projects vs Existing Projects:
┌──────────────────────────────────────────────────────────────────┐
│  New Project                    │  Existing Project               │
│─────────────────────────────────│─────────────────────────────────│
│  • Clean slate                  │  • Existing patterns/tech debt  │
│  • Choose any patterns          │  • Must follow existing patterns│
│  • No regression risk           │  • High regression risk         │
│  • Full control over stack      │  • Work within constraints      │
│  • Simple context for AI        │  • Complex context for AI       │
│  • Start fresh documentation    │  • Update/create documentation  │
└──────────────────────────────────────────────────────────────────┘
```

### Step 1: Codebase Assessment

Before adding features, understand what you're working with.

#### Current State Analysis

```markdown
## Codebase Assessment Checklist

### Architecture Overview
- [ ] What is the overall architecture? (Monolith, microservices, serverless)
- [ ] What frameworks/libraries are used?
- [ ] What are the main modules/components?
- [ ] How is code organized? (by feature, by layer, hybrid)
- [ ] Where is the entry point?

### Code Quality
- [ ] Is there existing documentation?
- [ ] Are there coding standards/style guides?
- [ ] What's the test coverage? (run coverage report)
- [ ] Is there technical debt? Where?
- [ ] Are dependencies up to date?

### Existing Patterns
- [ ] How is state management handled?
- [ ] How are API calls structured?
- [ ] How is error handling done?
- [ ] How is authentication/authorization implemented?
- [ ] What UI component patterns exist?

### Infrastructure
- [ ] How is the project built/bundled?
- [ ] What's the deployment process?
- [ ] What environments exist? (dev, staging, prod)
- [ ] What monitoring/logging exists?
```

#### Code Audit Template

```markdown
## Codebase Audit Report

**Project:** [Name]
**Date:** [Date]
**Auditor:** [Name]

### Quick Stats
- **Lines of code:** [Count]
- **Number of files:** [Count]
- **Primary language:** [Language]
- **Framework version:** [Version]
- **Last major update:** [Date]
- **Test coverage:** [Percentage]

### Architecture Summary
[2-3 paragraph description of how the system is structured]

### Key Dependencies
| Dependency | Version | Current Latest | Notes |
|------------|---------|----------------|-------|
| React | 18.2.0 | 18.2.0 | Current |
| Express | 4.18.0 | 4.19.2 | Minor update available |
| [etc] | | | |

### Code Patterns Identified
1. **API Calls:** [Describe pattern - e.g., "Custom hooks with fetch"]
2. **State Management:** [Describe - e.g., "React Context + useReducer"]
3. **Error Handling:** [Describe - e.g., "Try-catch with ErrorBoundary"]
4. **Component Structure:** [Describe - e.g., "Container/Presenter pattern"]

### Technical Debt Inventory
| Location | Issue | Severity | Effort to Fix |
|----------|-------|----------|---------------|
| /src/auth | Deprecated auth library | High | 3-5 days |
| /src/utils | No types | Medium | 1-2 days |
| [etc] | | | |

### Recommended Improvements
- [Priority 1]: [Description]
- [Priority 2]: [Description]

### AI-Readiness Score
- Documentation: [1-5] /5
- Code consistency: [1-5] /5
- Test coverage: [1-5] /5
- Pattern clarity: [1-5] /5
- **Overall:** [Average] /5
```

### Step 2: Creating AI Context for Existing Projects

Generate documentation that helps AI understand your existing codebase.

#### Reverse-Engineering Documentation

```markdown
## AI-CONTEXT.md for Existing Project

### Project Overview
[Brief description of what the project does]

### Architecture
```
[ASCII diagram of current architecture]
```

### Directory Structure
```
/src
├── components/      # [What's here and how organized]
├── pages/           # [Routing approach]
├── hooks/           # [Custom hooks pattern]
├── services/        # [API layer]
├── utils/           # [Helpers]
├── types/           # [TypeScript types]
└── [other dirs]     # [Explanation]
```

### Existing Patterns - MUST FOLLOW

#### API Calls
```typescript
// Current pattern - ALL new API calls must follow this
export const fetchUser = async (id: string) => {
  const response = await apiClient.get(`/users/${id}`);
  if (!response.ok) throw new ApiError(response);
  return response.data;
};
```

#### Components
```typescript
// Current pattern - ALL new components must follow this
interface Props {
  // Always define interface for props
}

export const ComponentName: React.FC<Props> = ({ props }) => {
  // Component logic
  return <div>{/* JSX */}</div>;
};
```

#### State Management
```typescript
// Using [Context/Redux/Zustand] - pattern:
[Example code showing current state pattern]
```

### Naming Conventions
- Files: [camelCase/PascalCase/kebab-case]
- Components: [Convention]
- Functions: [Convention]
- Variables: [Convention]
- CSS classes: [Convention]

### Things NOT to Change
- [ ] [Critical pattern that must not be altered]
- [ ] [Legacy code area - why]
- [ ] [Third-party integration - constraints]

### Known Issues and Workarounds
1. **Issue:** [Description]
   **Workaround:** [How it's currently handled]
```

#### Quick Context Generator Prompt

Use this prompt with AI to help document existing code:

```
Analyze this codebase and create documentation for AI-assisted development:

1. Identify and document:
   - Architecture pattern
   - Directory structure and purpose
   - Code patterns for: API calls, components, state, error handling
   - Naming conventions
   - Key dependencies and their usage

2. Create examples of each pattern from existing code

3. Note any inconsistencies or technical debt

Files to analyze:
- [List key files]

Focus on patterns I MUST follow when adding new code.
```

### Step 3: Feature Planning for Existing Projects

#### Feature Impact Analysis

Before implementing, assess how the new feature affects existing code.

```markdown
## Feature Impact Analysis

**Feature:** [Name]
**Date:** [Date]
**Analyst:** [Name]

### Feature Description
[What the feature does]

### Affected Areas

#### Files to Modify
| File | Change Type | Risk | Notes |
|------|-------------|------|-------|
| /src/api/users.ts | Add endpoint | Low | New function only |
| /src/pages/Dashboard.tsx | Modify UI | Medium | Touches existing layout |
| /src/hooks/useAuth.ts | Extend | High | Core auth logic |

#### Files to Create
| File | Purpose | Similar To |
|------|---------|------------|
| /src/components/FeatureX.tsx | New component | Similar to FeatureY.tsx |
| /src/hooks/useFeatureX.ts | New hook | Similar to useFeatureY.ts |

#### Database Changes
| Change | Type | Migration Needed | Rollback Plan |
|--------|------|------------------|---------------|
| Add column X to users | Schema | Yes | Remove column |
| Add index on column Y | Index | Yes | Drop index |

### Dependency Analysis

#### Downstream Impact
```
New Feature
    │
    ├── Affects: UserProfile component
    │       └── Affects: Dashboard page
    │               └── Affects: User experience on /dashboard
    │
    └── Affects: Auth hook
            └── Affects: All authenticated pages
```

#### Risk Assessment
| Risk | Probability | Impact | Mitigation |
|------|-------------|--------|------------|
| Breaks existing auth flow | Medium | High | Extensive testing |
| Performance degradation | Low | Medium | Load testing |
| [etc] | | | |

### Integration Points
- API: [Which endpoints are affected]
- UI: [Which pages/components are affected]
- Data: [Which tables/stores are affected]
- External: [Which third-party services are affected]

### Testing Requirements
- [ ] Unit tests for new code
- [ ] Integration tests for modified code
- [ ] Regression tests for affected areas
- [ ] Manual testing checklist
- [ ] Performance testing needed: [Yes/No]
```

#### Incremental Implementation Plan

```markdown
## Incremental Implementation Plan

**Feature:** [Name]
**Total Phases:** [Number]

### Phase 1: Foundation (Non-Breaking)
**Goal:** Add infrastructure without changing existing behavior

**Changes:**
- Add new database tables/columns (nullable)
- Add new API endpoints (not connected to UI)
- Add new components (not rendered)
- Add feature flags (disabled by default)

**Verification:**
- [ ] All existing tests pass
- [ ] No UI changes visible
- [ ] Can deploy safely

### Phase 2: Backend Integration
**Goal:** Connect new backend to existing systems

**Changes:**
- Implement new business logic
- Connect to existing services
- Add/update API responses

**Verification:**
- [ ] New endpoints return expected data
- [ ] Existing endpoints unchanged
- [ ] Integration tests pass

### Phase 3: Frontend Integration
**Goal:** Connect UI to new functionality

**Changes:**
- Enable feature flag
- Add UI components
- Connect to new endpoints

**Verification:**
- [ ] Feature works as expected
- [ ] Existing UI unaffected
- [ ] Cross-browser testing

### Phase 4: Cleanup and Polish
**Goal:** Remove temporary code, optimize

**Changes:**
- Remove feature flags
- Clean up any shims/compatibility code
- Optimize performance
- Complete documentation

**Verification:**
- [ ] All tests pass
- [ ] Documentation updated
- [ ] Performance acceptable
```

### Step 4: Requirements Documentation for Existing Projects

#### Context-Aware User Stories

```markdown
## User Story: [Feature Name]

### Context
**Existing Behavior:** [What currently happens]
**Why Change:** [Business reason for the change]
**Affected Users:** [Who will be impacted]

### Story
As a [user type],
I want [new capability],
So that [benefit].

### Current vs New Behavior
| Scenario | Current | New |
|----------|---------|-----|
| User clicks X | Shows A | Shows B |
| [etc] | | |

### Acceptance Criteria
- [ ] Given [existing context], when [action], then [new result]
- [ ] Existing [functionality] continues to work
- [ ] [Performance requirement]

### Backward Compatibility
- [ ] Existing API consumers not affected
- [ ] Existing UI flows still work
- [ ] Data migration handles existing records

### Feature Flag
**Flag Name:** `FEATURE_[NAME]`
**Default:** Disabled
**Rollout Plan:** [Percentage rollout strategy]
```

#### Change Request Template

```markdown
## Change Request: [Title]

### Request Information
- **Requester:** [Name]
- **Date:** [Date]
- **Priority:** [Critical/High/Medium/Low]
- **Target Release:** [Version/Date]

### Current State
[Description of how the system currently works]

### Requested Change
[Description of the desired change]

### Business Justification
[Why this change is needed]

### Technical Analysis

#### Feasibility
- [ ] Technically possible: [Yes/No/With modifications]
- [ ] Estimated effort: [Size]
- [ ] Dependencies: [List]

#### Impact Assessment
- **Code changes:** [Summary]
- **Database changes:** [Summary]
- **API changes:** [Summary]
- **UI changes:** [Summary]

#### Risks
| Risk | Mitigation |
|------|------------|
| [Risk 1] | [Plan] |

### Implementation Recommendation
[Accept/Reject/Accept with modifications]

[Reasoning]
```

### Step 5: Testing Strategy for Existing Projects

#### Regression Testing Framework

```markdown
## Regression Testing Plan

### Critical Paths to Test
These user flows MUST work after any change:

1. **User Authentication**
   - [ ] Login with email/password
   - [ ] Login with OAuth (Google, GitHub)
   - [ ] Password reset
   - [ ] Session management

2. **Core Feature: [Name]**
   - [ ] [Critical step 1]
   - [ ] [Critical step 2]
   - [ ] [etc]

3. **Data Operations**
   - [ ] Create [entity]
   - [ ] Read [entity]
   - [ ] Update [entity]
   - [ ] Delete [entity]

### Automated Regression Suite

```javascript
// regression.test.ts
describe('Critical Path Regression', () => {
  describe('Authentication', () => {
    it('should allow login with valid credentials', async () => {
      // Test implementation
    });

    it('should reject invalid credentials', async () => {
      // Test implementation
    });
  });

  describe('Core Feature', () => {
    it('should [critical behavior]', async () => {
      // Test implementation
    });
  });
});
```

### Manual Testing Checklist
Before each release, manually verify:

```
□ Login/logout flow
□ Main dashboard loads
□ [Critical feature 1] works
□ [Critical feature 2] works
□ Mobile responsive
□ Error states display correctly
□ Loading states appear
□ No console errors
```

### Smoke Test Script
Quick verification after deployment:

```bash
#!/bin/bash
# smoke-test.sh

BASE_URL="${1:-https://staging.example.com}"

echo "Running smoke tests against $BASE_URL"

# Health check
curl -f "$BASE_URL/health" || exit 1

# Auth endpoint
curl -f "$BASE_URL/api/auth/status" || exit 1

# Main page loads
curl -f "$BASE_URL" | grep -q "<title>" || exit 1

echo "Smoke tests passed!"
```
```

#### Test Coverage for Modified Code

```markdown
## Test Requirements for Changes

### Rule: Modified Code Must Have Tests

When modifying existing code:

1. **If tests exist:** Update tests to cover new behavior
2. **If no tests:** Add tests for both existing AND new behavior
3. **Minimum coverage for changed files:** 80%

### Test Categories Required

| Change Type | Unit Tests | Integration Tests | E2E Tests |
|-------------|------------|-------------------|-----------|
| New function | Required | If API-related | No |
| Modified function | Required | If behavior changed | If user-facing |
| New component | Required | No | If critical path |
| Modified component | Required | No | If critical path |
| API endpoint | Required | Required | If critical path |
| Database schema | Required | Required | No |

### Regression Test Requirement
Any change to these areas requires full regression suite:

- Authentication/Authorization
- Payment processing
- Data export/import
- Admin functions
- Third-party integrations
```

### Step 6: Safe Deployment Strategies

#### Feature Flags

```typescript
// Feature flag implementation
interface FeatureFlags {
  NEW_DASHBOARD: boolean;
  ENHANCED_SEARCH: boolean;
  BETA_ANALYTICS: boolean;
}

const defaultFlags: FeatureFlags = {
  NEW_DASHBOARD: false,
  ENHANCED_SEARCH: false,
  BETA_ANALYTICS: false,
};

// Usage in code
export const Dashboard: React.FC = () => {
  const flags = useFeatureFlags();

  if (flags.NEW_DASHBOARD) {
    return <NewDashboard />;
  }

  return <LegacyDashboard />;
};
```

#### Canary Deployment

```markdown
## Canary Release Plan

### Phase 1: Internal (Day 1)
- Deploy to internal/staging
- All internal users test
- Monitor error rates

### Phase 2: Canary 5% (Day 2-3)
- Enable feature flag for 5% of users
- Monitor:
  - Error rate < 0.1%
  - Response time < baseline + 10%
  - No spike in support tickets
- Rollback criteria: Any of above exceeded

### Phase 3: Canary 25% (Day 4-5)
- Increase to 25% of users
- Same monitoring criteria
- Allow 48 hours for issues to surface

### Phase 4: General Availability (Day 6+)
- Enable for 100% of users
- Keep feature flag active for 1 week
- Remove flag after confirmed stable
```

#### Rollback Procedures

```markdown
## Rollback Procedures

### Immediate Rollback (< 5 minutes)

**For feature-flagged changes:**
```bash
# Disable feature flag
./scripts/toggle-feature.sh FEATURE_NAME off

# Verify
curl https://api.example.com/features | jq '.FEATURE_NAME'
```

**For deployment rollback:**
```bash
# Kubernetes
kubectl rollout undo deployment/app-name

# Docker
docker-compose up -d --scale app=0
docker-compose up -d previous-version

# Serverless (AWS Lambda)
aws lambda update-function-configuration \
  --function-name my-function \
  --environment "Variables={VERSION=previous}"
```

### Database Rollback

**If migration was applied:**
```bash
# Prisma
npx prisma migrate resolve --rolled-back "migration_name"

# Rails
rails db:rollback STEP=1

# Manual SQL
psql -f rollback/migration_001_down.sql
```

### Communication Template
```
Subject: [INCIDENT] Feature X Rolled Back

Status: Resolved
Duration: [Time]
Impact: [Description]
Root Cause: [Brief]
Resolution: Feature disabled, investigating
Next Update: [Time]
```
```

### Step 7: Managing Technical Debt During Feature Work

#### Technical Debt Decision Framework

```markdown
## Technical Debt vs. Feature Balance

### Decision Matrix

| Situation | Recommendation |
|-----------|----------------|
| Tech debt blocks feature | Fix debt first |
| Tech debt in same file | Fix if < 20% extra time |
| Tech debt nearby | Document, create ticket |
| Tech debt elsewhere | Ignore for now |

### "Boy Scout Rule" Guidelines
Leave code better than you found it, BUT:

✅ DO:
- Fix obvious bugs you encounter
- Improve names if you're already changing a function
- Add types to code you're modifying
- Update outdated comments in your changes

❌ DON'T:
- Refactor unrelated code
- Upgrade dependencies not related to your feature
- Change coding patterns in files you're not modifying
- "While I'm here" changes that expand scope

### Technical Debt Log
When you encounter debt but shouldn't fix it now:

| Location | Debt Type | Severity | Ticket |
|----------|-----------|----------|--------|
| /src/auth/login.ts | No error handling | High | TECH-123 |
| /src/utils/date.ts | Moment.js (deprecated) | Medium | TECH-124 |

```

### Step 8: AI Prompting for Existing Projects

#### Context-Rich Prompts for Modifications

```markdown
## Effective AI Prompts for Existing Code

### Pattern 1: Adding to Existing File

"I need to add a new function to this existing file.
Here's the file:
[paste file content]

IMPORTANT: Match the existing patterns:
- Use the same error handling approach
- Follow the same naming conventions
- Use the same import style

New function requirements:
- Name: calculateDiscount
- Input: price (number), userType (string)
- Output: discounted price (number)
- Logic: Premium users get 20%, regular get 10%"

### Pattern 2: Modifying Existing Function

"I need to modify this existing function:
[paste function]

Current behavior: [describe]
Required change: [describe]

Constraints:
- MUST remain backward compatible
- MUST not break these callers: [list]
- MUST maintain existing tests
- SHOULD add support for [new feature]

Show me the modified function and explain what changed."

### Pattern 3: Feature Addition with Context

"Project context:
- Framework: React 18 with TypeScript
- State: Zustand
- API: REST with fetch wrapper
- UI: Tailwind CSS

Existing patterns (MUST follow):
[paste relevant code examples]

Feature to add:
[describe feature]

Requirements:
- Follow existing patterns exactly
- Match current error handling
- Use existing UI components where possible
- Add necessary types

Generate the implementation."

### Pattern 4: Bug Fix with Preservation

"Bug report:
[describe bug]

Affected code:
[paste code]

Related code that MUST NOT break:
[paste related code]

Tests that must continue passing:
[paste test descriptions or code]

Fix the bug while:
1. Making minimal changes
2. Not affecting unrelated functionality
3. Maintaining backward compatibility"
```

#### Anti-Patterns to Avoid

```markdown
## AI Prompting Anti-Patterns for Existing Code

❌ DON'T: "Improve this code"
✅ DO: "Add error handling following our existing pattern: [example]"

❌ DON'T: "Make this better"
✅ DO: "Modify this to also handle the case where user is null"

❌ DON'T: "Add a feature to do X"
✅ DO: "Add function X that follows the same pattern as function Y in the same file"

❌ DON'T: Paste code without context
✅ DO: Explain what the code does, what patterns it follows, what constraints exist

❌ DON'T: Ask for complete rewrites
✅ DO: Ask for specific, targeted changes
```

### Step 9: Documentation Updates

#### Keeping Documentation in Sync

```markdown
## Documentation Update Checklist

When adding features to existing projects:

### Code Documentation
- [ ] Update inline comments if logic changed
- [ ] Update JSDoc/docstrings for modified functions
- [ ] Update type definitions
- [ ] Update README if setup process changed

### API Documentation
- [ ] Add new endpoints to API docs
- [ ] Update modified endpoint documentation
- [ ] Update request/response examples
- [ ] Update error code documentation

### User Documentation
- [ ] Update user guide if UI changed
- [ ] Add documentation for new features
- [ ] Update screenshots if applicable
- [ ] Update FAQ if common issues expected

### AI Context Updates
- [ ] Update AI-CONTEXT.md with new patterns
- [ ] Add new components to examples
- [ ] Update architecture diagram if changed
- [ ] Document new conventions
```

#### Change Log Maintenance

```markdown
## CHANGELOG.md Update

### Format
```
## [Version] - YYYY-MM-DD

### Added
- New feature description (#PR-number)

### Changed
- Modified behavior description (#PR-number)

### Fixed
- Bug fix description (#PR-number)

### Deprecated
- Feature being phased out

### Removed
- Removed feature

### Security
- Security fix description
```

### Example Entry
```
## [2.1.0] - 2024-01-15

### Added
- User dashboard analytics (#142)
- Export to CSV functionality (#145)

### Changed
- Improved search performance by 40% (#143)
- Updated user profile layout (#144)

### Fixed
- Fixed date picker timezone issue (#141)
```
```

### Step 10: Existing Project Planning Checklist

```markdown
## Checklist: Adding Features to Existing Projects

### Before Starting
□ Codebase assessment completed
□ AI context document created/updated
□ Existing patterns documented
□ Impact analysis performed
□ Feature requirements written (with backward compatibility)

### Planning
□ Incremental implementation plan created
□ Feature flags strategy defined
□ Rollback procedures documented
□ Testing requirements identified
□ Team notified of changes

### Development
□ Following existing patterns
□ Tests written for new code
□ Regression tests passing
□ Code reviewed for pattern consistency
□ Documentation updated

### Deployment
□ Feature flag enabled for testing
□ Staging deployment successful
□ Smoke tests passing
□ Canary deployment plan ready
□ Rollback tested

### Post-Deployment
□ Monitoring dashboards checked
□ Error rates normal
□ Performance acceptable
□ User feedback collected
□ Documentation finalized
□ Feature flag removed (after stable period)
```

---

## Development and Enhancement Workflow with AI

This section provides a complete end-to-end workflow for developing new features or enhancing existing ones using AI-assisted development.

### Overview: The AI Development Lifecycle

```
┌─────────────────────────────────────────────────────────────────────────┐
│                    AI Development Lifecycle                              │
│                                                                         │
│  ┌──────────┐   ┌──────────┐   ┌──────────┐   ┌──────────┐            │
│  │ 1. SCOPE │──▶│ 2. PLAN  │──▶│ 3. BUILD │──▶│ 4. TEST  │            │
│  │ & DEFINE │   │ & DESIGN │   │ WITH AI  │   │ & VERIFY │            │
│  └──────────┘   └──────────┘   └──────────┘   └──────────┘            │
│       │              │              │              │                     │
│       ▼              ▼              ▼              ▼                     │
│  ┌──────────┐   ┌──────────┐   ┌──────────┐   ┌──────────┐            │
│  │ 5. CODE  │──▶│ 6. STAGE │──▶│7. DEPLOY │──▶│ 8. LEARN │            │
│  │  REVIEW  │   │ & QA     │   │& MONITOR │   │& ITERATE │            │
│  └──────────┘   └──────────┘   └──────────┘   └──────────┘            │
│                                                      │                  │
│                          ◀───────── Next Feature ────┘                  │
└─────────────────────────────────────────────────────────────────────────┘
```

### Workflow by Project Scenario

```
Scenario                         Start At          Key Focus
─────────────────────────────────────────────────────────────────────
New feature (greenfield)         Step 1             Full lifecycle
Enhancement to existing feature  Step 1             Impact analysis
Bug fix                          Step 3             Minimal changes
Refactoring                      Step 2             Preserve behavior
Performance optimization         Step 1             Benchmarking
UI/UX improvement                Step 1             Visual validation
API addition/modification        Step 1             Contract compatibility
Database migration               Step 2             Data safety
```

---

### Step 1: Scope and Define

#### 1.1 Gather Requirements

**For new features:**
```markdown
## Feature Brief

### What
[One sentence describing the feature]

### Why
[Business value / user need]

### Who
[Target users affected]

### Success Metrics
- [Metric 1: e.g., "Users can complete checkout in < 3 steps"]
- [Metric 2: e.g., "Error rate < 0.5%"]

### Scope Boundaries
**In Scope:**
- [Item 1]
- [Item 2]

**Out of Scope:**
- [Item 1]
- [Item 2]
```

**For enhancements:**
```markdown
## Enhancement Brief

### Current Behavior
[What the system does now]

### Desired Behavior
[What it should do after enhancement]

### Gap Analysis
| Aspect | Current | Desired | Gap |
|--------|---------|---------|-----|
| [Feature A] | [State] | [State] | [What's missing] |
| [Feature B] | [State] | [State] | [What's missing] |

### Constraints
- Must maintain backward compatibility with [X]
- Cannot break existing [Y] integration
- Must work within current [Z] architecture
```

#### 1.2 Create AI-Ready Requirements

Transform requirements into a format AI can act on effectively.

```markdown
## AI-Ready Feature Specification

### Feature: [Name]

### Context for AI
Project: [Name] - [Brief description]
Framework: [e.g., Next.js 14 with App Router]
Language: [e.g., TypeScript strict mode]
Styling: [e.g., Tailwind CSS]
State Management: [e.g., Zustand]
Database: [e.g., PostgreSQL with Prisma ORM]
Testing: [e.g., Vitest + Testing Library]

### Existing Patterns to Follow
[Paste 2-3 code examples showing current patterns for similar features]

### Detailed Requirements

#### Requirement 1: [Name]
- **Input:** [What triggers this]
- **Process:** [What should happen step by step]
- **Output:** [Expected result]
- **Error cases:** [What can go wrong and how to handle]
- **Edge cases:** [Unusual scenarios]

#### Requirement 2: [Name]
[Same structure]

### Acceptance Criteria
- [ ] [Given/When/Then format]
- [ ] [Given/When/Then format]

### Non-Functional Requirements
- Performance: [Specific target]
- Accessibility: [Standard to meet]
- Security: [Considerations]
```

---

### Step 2: Plan and Design

#### 2.1 Technical Design with AI

Use AI to help design the solution before writing code.

**Prompt template for design:**
```
I need to design a solution for the following feature in an existing project.

PROJECT CONTEXT:
[Paste your AI-CONTEXT.md or key sections]

FEATURE REQUIREMENTS:
[Paste your AI-Ready Feature Specification]

EXISTING RELATED CODE:
[Paste relevant existing code that the new feature will interact with]

Please help me design:
1. Architecture approach - how this integrates with existing code
2. Data model changes needed
3. API changes/additions needed
4. Component breakdown (if frontend)
5. Key algorithms or business logic
6. Potential risks or gotchas

Do NOT write implementation code yet.
Focus on the design and approach.
```

#### 2.2 Break Down into Tasks

```markdown
## Implementation Task Breakdown

### Feature: [Name]
### Total Tasks: [Count]
### Dependencies: [List]

### Task 1: [Database/Schema Changes]
**Type:** Backend - Data Layer
**Files to create/modify:**
- `prisma/migrations/xxx_add_feature.sql`
- `src/types/feature.ts`
**Depends on:** Nothing
**AI Prompt Strategy:** Schema generation with constraints

### Task 2: [API Endpoint]
**Type:** Backend - API Layer
**Files to create/modify:**
- `src/api/routes/feature.ts`
- `src/api/middleware/featureValidation.ts`
- `src/services/featureService.ts`
**Depends on:** Task 1
**AI Prompt Strategy:** Follow existing API patterns

### Task 3: [Frontend Component]
**Type:** Frontend - UI
**Files to create/modify:**
- `src/components/Feature/FeatureForm.tsx`
- `src/components/Feature/FeatureList.tsx`
- `src/hooks/useFeature.ts`
**Depends on:** Task 2
**AI Prompt Strategy:** Component with existing design system

### Task 4: [Integration and Wiring]
**Type:** Full Stack - Integration
**Files to modify:**
- `src/pages/Dashboard.tsx` (add feature entry point)
- `src/navigation/routes.ts` (add route)
**Depends on:** Task 3
**AI Prompt Strategy:** Minimal changes to existing files

### Task 5: [Tests]
**Type:** Testing
**Files to create:**
- `src/__tests__/feature.test.ts`
- `src/__tests__/featureApi.test.ts`
- `src/__tests__/FeatureForm.test.tsx`
**Depends on:** Task 4
**AI Prompt Strategy:** Test generation with coverage targets
```

#### 2.3 Risk and Impact Check

```markdown
## Pre-Development Checklist

### Impact Assessment
- [ ] Identified all files that will be modified
- [ ] Checked no breaking changes to existing APIs
- [ ] Verified database changes are backward compatible
- [ ] Confirmed UI changes don't break existing layouts
- [ ] Reviewed third-party service limits/constraints

### Risk Mitigation
- [ ] Feature flag prepared (if needed)
- [ ] Rollback plan documented
- [ ] Data backup strategy confirmed
- [ ] Team notified of upcoming changes
```

---

### Step 3: Build with AI

This is the core development phase. Follow this cycle for each task.

#### 3.1 The AI Development Loop

```
┌────────────────────────────────────────────────────────────────┐
│                  AI Development Loop                            │
│                                                                 │
│    ┌─────────────┐                                              │
│    │  PROMPT AI  │◀─────────── Refine Prompt ──────┐            │
│    │  with context│                                 │            │
│    └──────┬──────┘                                  │            │
│           ▼                                         │            │
│    ┌─────────────┐                                  │            │
│    │ REVIEW CODE │──── Not Acceptable ──────────────┘            │
│    │  critically  │                                              │
│    └──────┬──────┘                                               │
│           │ Acceptable                                           │
│           ▼                                                      │
│    ┌─────────────┐                                               │
│    │ INTEGRATE   │                                               │
│    │  into code  │                                               │
│    └──────┬──────┘                                               │
│           ▼                                                      │
│    ┌─────────────┐                                               │
│    │ TEST locally│──── Failing ─── Fix ──┐                       │
│    │             │                       │                       │
│    └──────┬──────┘                       │                       │
│           │ Passing              ┌───────┘                       │
│           ▼                      ▼                               │
│    ┌─────────────┐        ┌─────────────┐                        │
│    │  COMMIT     │        │ DEBUG with  │                        │
│    │  changes    │        │    AI       │                        │
│    └─────────────┘        └─────────────┘                        │
└────────────────────────────────────────────────────────────────┘
```

#### 3.2 Prompting Strategy by Task Type

##### Database/Schema Changes

```
TASK: Create database migration for [feature]

EXISTING SCHEMA:
[Paste relevant existing schema]

REQUIREMENTS:
- Add [table/columns] for [purpose]
- Maintain referential integrity with existing [tables]
- Include indexes for [query patterns]

CONSTRAINTS:
- Must be backward compatible (additive only)
- Use [database type] syntax
- Follow existing naming convention: [describe]

Generate:
1. Migration SQL (up and down)
2. Updated Prisma schema (if using Prisma)
3. TypeScript types for the new entities
```

##### API Endpoints

```
TASK: Create API endpoint for [feature]

EXISTING API PATTERNS:
[Paste an example of a similar existing endpoint]

REQUIREMENTS:
- Method: [GET/POST/PUT/DELETE]
- Path: [/api/v1/...]
- Request body: [schema]
- Response format: [schema]
- Authentication: [required/optional]
- Authorization: [roles/permissions]

MUST FOLLOW:
- Same error handling pattern as existing code
- Same validation approach
- Same response format
- Same middleware chain

Generate the complete endpoint implementation.
```

##### Frontend Components

```
TASK: Create [component name] component

EXISTING COMPONENT EXAMPLE (follow this pattern):
[Paste a similar existing component]

DESIGN SYSTEM TOKENS:
[Paste relevant design tokens / Tailwind classes used]

REQUIREMENTS:
- Props: [list with types]
- States: [loading, error, empty, populated]
- Events: [onClick, onSubmit, etc.]
- Accessibility: [ARIA requirements]

MUST USE:
- Existing UI components: [Button, Input, Modal, etc.]
- Existing hooks: [useAuth, useApi, etc.]
- Existing utilities: [formatDate, cn, etc.]

Generate the component with TypeScript types.
```

##### Bug Fixes

```
TASK: Fix [bug description]

BUG DETAILS:
- Expected: [behavior]
- Actual: [behavior]
- Reproduction: [steps]

AFFECTED CODE:
[Paste the relevant code]

RELATED CODE (must not break):
[Paste code that depends on the affected area]

EXISTING TESTS:
[Paste relevant tests that must still pass]

Fix the bug with:
1. Minimal changes
2. Backward compatibility
3. Explain root cause
4. Include a regression test
```

#### 3.3 Code Review Checklist (Before Accepting AI Output)

```markdown
## AI Code Review Checklist

### Understanding
- [ ] I understand every line of generated code
- [ ] I can explain why this approach was chosen
- [ ] I understand the edge cases it handles (and doesn't)

### Pattern Consistency
- [ ] Follows existing project patterns
- [ ] Uses same naming conventions
- [ ] Uses same error handling approach
- [ ] Uses same import style and organization
- [ ] Uses existing utilities (not reinventing)

### Quality
- [ ] No unnecessary complexity
- [ ] No over-engineering
- [ ] No dead code or unused imports
- [ ] Proper TypeScript types (no `any`)
- [ ] Error cases handled appropriately

### Security
- [ ] No SQL injection vulnerabilities
- [ ] No XSS vulnerabilities
- [ ] Input validation present
- [ ] No sensitive data exposed
- [ ] Authentication/authorization checked

### Performance
- [ ] No obvious N+1 queries
- [ ] No unnecessary re-renders (React)
- [ ] No memory leaks
- [ ] Appropriate data fetching strategy

### Compatibility
- [ ] Doesn't break existing functionality
- [ ] API changes are backward compatible
- [ ] Database changes are safe to migrate
```

---

### Step 4: Test and Verify

#### 4.1 Testing Flow

```
┌──────────────────────────────────────────────────────────────────┐
│                    Testing Pyramid for AI Code                    │
│                                                                   │
│                         ╱╲                                        │
│                        ╱  ╲     E2E Tests                         │
│                       ╱ 10%╲    Critical paths only               │
│                      ╱──────╲                                     │
│                     ╱        ╲                                    │
│                    ╱   30%    ╲  Integration Tests                │
│                   ╱            ╲ API + Component integration      │
│                  ╱──────────────╲                                 │
│                 ╱                ╲                                │
│                ╱      60%        ╲ Unit Tests                    │
│               ╱                   ╲ Functions, hooks, utils      │
│              ╱─────────────────────╲                             │
│                                                                   │
│  PLUS: Manual verification for ALL AI-generated code             │
└──────────────────────────────────────────────────────────────────┘
```

#### 4.2 AI-Assisted Test Generation

```
TASK: Generate tests for the following code

CODE TO TEST:
[Paste the implementation]

EXISTING TEST PATTERNS:
[Paste an example test from the project]

REQUIREMENTS:
- Test framework: [Vitest/Jest/etc.]
- Assertion style: [expect/assert/etc.]
- Mock approach: [vi.mock/jest.mock/etc.]

GENERATE TESTS FOR:
1. Happy path - normal inputs produce expected outputs
2. Edge cases - empty inputs, null, undefined, boundary values
3. Error cases - invalid inputs, API failures, timeouts
4. Integration - interaction with existing components/services

IMPORTANT:
- Follow existing test file naming: [pattern]
- Follow existing test structure: [describe/it pattern]
- Use existing test helpers: [list any]
```

#### 4.3 Verification Protocol

```markdown
## Verification Protocol

### Automated Checks
- [ ] All new tests pass
- [ ] All existing tests pass (regression)
- [ ] Linter passes with no new warnings
- [ ] Type checking passes
- [ ] Build completes successfully

### Manual Checks
- [ ] Feature works as specified
- [ ] UI looks correct across screen sizes
- [ ] Loading states display properly
- [ ] Error states display properly
- [ ] Empty states display properly
- [ ] Keyboard navigation works
- [ ] Screen reader compatible (if applicable)

### Edge Case Verification
- [ ] Works with no data
- [ ] Works with maximum data
- [ ] Works with special characters
- [ ] Works with slow network (throttled)
- [ ] Works when backend is unavailable
- [ ] Concurrent usage doesn't cause issues
```

---

### Step 5: Code Review

#### 5.1 Self-Review with AI

Before requesting peer review, do a self-review assisted by AI.

```
TASK: Review this code change for a pull request

CONTEXT:
Feature: [Name]
Files changed: [List]

CHANGES:
[Paste diff or changed code]

Review for:
1. Bugs or logic errors
2. Security vulnerabilities
3. Performance issues
4. Missing edge cases
5. Deviation from project patterns
6. Missing tests
7. Documentation needs

Be critical. I want to catch issues before peer review.
```

#### 5.2 Peer Review Preparation

```markdown
## Pull Request Template

### Summary
[1-2 sentences about what this PR does]

### Changes
- [Change 1]: [Why]
- [Change 2]: [Why]

### How to Test
1. [Step 1]
2. [Step 2]
3. [Expected result]

### Screenshots/Recordings
[If UI changes]

### AI Usage Notes
- **AI-generated code:** [List files/sections]
- **Human-modified:** [List files/sections]
- **Fully human-written:** [List files/sections]

### Checklist
- [ ] Tests pass locally
- [ ] Code follows project conventions
- [ ] Self-reviewed with AI assistance
- [ ] Documentation updated
- [ ] No console.log or debug code
- [ ] Feature flag added (if applicable)
```

---

### Step 6: Stage and QA

#### 6.1 Staging Deployment

```markdown
## Staging Checklist

### Pre-Staging
- [ ] All tests passing on CI
- [ ] PR approved by reviewer(s)
- [ ] Merged to staging branch
- [ ] Database migrations ready

### Staging Deployment
- [ ] Deploy to staging environment
- [ ] Run database migrations
- [ ] Verify deployment health check
- [ ] Run smoke tests

### QA Testing
- [ ] Feature tested against acceptance criteria
- [ ] Cross-browser testing (Chrome, Firefox, Safari)
- [ ] Mobile responsive testing
- [ ] Performance testing (Lighthouse, Core Web Vitals)
- [ ] Accessibility testing (axe, keyboard nav)
- [ ] Security testing (OWASP checks)

### QA Sign-off
- [ ] QA approved
- [ ] Product owner approved
- [ ] Ready for production
```

#### 6.2 QA Prompt for AI

```
Help me create a comprehensive QA test plan for:

FEATURE: [Name]
REQUIREMENTS: [Paste acceptance criteria]

Generate:
1. Functional test cases (happy path)
2. Negative test cases (invalid input, errors)
3. Boundary test cases (limits, extremes)
4. Compatibility test cases (browsers, devices)
5. Usability test cases (user experience)

Format each test case as:
- ID: TC-[number]
- Title: [Short description]
- Steps: [1, 2, 3...]
- Expected Result: [What should happen]
- Priority: [High/Medium/Low]
```

---

### Step 7: Deploy and Monitor

#### 7.1 Deployment Workflow

```
For New Features:
┌──────────────────────────────────────────────────────────────────┐
│                                                                   │
│  Merge PR ──▶ CI/CD ──▶ Deploy ──▶ Enable  ──▶ Monitor ──▶ Done │
│                         Staging    Feature       24-48h           │
│                           │        Flag            │              │
│                           ▼          │             ▼              │
│                        Smoke       Canary      All Clear?         │
│                        Tests       5% ▶ 25%     │    │            │
│                                    ▶ 100%      Yes   No           │
│                                                  │    │            │
│                                                  ▼    ▼            │
│                                               Remove  Rollback    │
│                                               Flag                │
└──────────────────────────────────────────────────────────────────┘

For Bug Fixes (Hotfix):
┌──────────────────────────────────────────────────────────────────┐
│                                                                   │
│  Merge PR ──▶ CI/CD ──▶ Deploy ──▶ Verify ──▶ Monitor ──▶ Done  │
│                         Prod       Fix          1-2h              │
│                                                                   │
└──────────────────────────────────────────────────────────────────┘

For Enhancements:
┌──────────────────────────────────────────────────────────────────┐
│                                                                   │
│  Merge PR ──▶ CI/CD ──▶ Staging ──▶ QA ──▶ Prod ──▶ Monitor     │
│                                     Sign    Deploy   24h         │
│                                     Off                          │
└──────────────────────────────────────────────────────────────────┘
```

#### 7.2 Post-Deployment Monitoring

```markdown
## Monitoring Checklist (First 24 Hours)

### Immediate (First 30 minutes)
- [ ] Application health check passing
- [ ] No 5xx errors in logs
- [ ] Response times normal
- [ ] No spike in error tracking (Sentry, etc.)

### First 2 Hours
- [ ] User-facing features working
- [ ] Background jobs running
- [ ] Database performance normal
- [ ] Memory usage stable
- [ ] CPU usage stable

### First 24 Hours
- [ ] Error rate remains below baseline
- [ ] No user-reported issues
- [ ] Analytics tracking correctly
- [ ] Performance metrics within targets
- [ ] No unexpected resource scaling

### Alerts to Set Up
| Metric | Threshold | Action |
|--------|-----------|--------|
| Error rate | > 1% | Page on-call |
| Response time p95 | > 500ms | Alert team |
| CPU usage | > 80% | Alert team |
| Memory usage | > 85% | Alert team |
| Failed health checks | > 3 consecutive | Auto-rollback |
```

---

### Step 8: Learn and Iterate

#### 8.1 Retrospective Template

```markdown
## Feature Retrospective

### Feature: [Name]
### Date: [Date]
### Team: [Members]

### Metrics
- **Development time:** [Actual vs Estimated]
- **AI usage:** [% of code AI-generated]
- **Bugs found in QA:** [Count]
- **Bugs found in production:** [Count]
- **User satisfaction:** [Metric]

### What Went Well
- [Item 1]
- [Item 2]

### What Didn't Go Well
- [Item 1]
- [Item 2]

### AI-Specific Observations
- **Most effective AI usage:** [Description]
- **Least effective AI usage:** [Description]
- **Prompts that worked well:** [Save to library]
- **Prompts that didn't work:** [Document why]

### Process Improvements
| Improvement | Priority | Owner |
|-------------|----------|-------|
| [Improvement 1] | High | [Name] |
| [Improvement 2] | Medium | [Name] |

### Documentation Updates Needed
- [ ] Update AI-CONTEXT.md with new patterns
- [ ] Add new prompt templates to library
- [ ] Update onboarding docs
- [ ] Update architecture diagrams
```

#### 8.2 Prompt Library Maintenance

After each feature, capture effective prompts.

```markdown
## Prompt Library Entry

### Prompt Name: [Descriptive name]
### Category: [API/Frontend/Database/Testing/etc.]
### Date Added: [Date]
### Used For: [Feature name]
### Effectiveness: [High/Medium/Low]

### The Prompt
```
[Complete prompt text]
```

### Context Required
- [What context must be provided]

### Example Output
[What good output looks like]

### Tips
- [Tip 1]
- [Tip 2]

### Variations
- For [scenario]: [Variation]
- For [scenario]: [Variation]
```

---

### Complete Workflow Example: Adding Search Feature

Here's the entire workflow applied to adding a search feature to an existing e-commerce app.

```markdown
## Step 1: Scope and Define

Feature: Product Search with Filters
Type: New Feature (Enhancement to existing product listing)

Requirements:
- Full-text search across product name and description
- Filter by: category, price range, rating, availability
- Sort by: relevance, price (asc/desc), newest, rating
- Search suggestions as user types
- Must work with existing product listing page

## Step 2: Plan and Design

### Task Breakdown:
1. Database: Add search indexes, create search view
2. API: New /api/products/search endpoint
3. Service: Search service with filter/sort logic
4. Frontend: SearchBar, FilterPanel, SearchResults components
5. Integration: Wire into existing product listing page
6. Tests: Unit + integration + E2E for search flow

### Impact: Modifies ProductListing page, adds 6 new files, 1 migration

## Step 3: Build with AI

### Task 1 - Database (prompt AI with existing schema)
"Add full-text search index to products table..."
→ Review migration, test up/down

### Task 2 - API (prompt AI with existing API pattern)
"Create search endpoint following this existing pattern..."
→ Review endpoint, test with curl

### Task 3 - Frontend (prompt AI with existing component)
"Create SearchBar component following this existing pattern..."
→ Review component, test in browser

### Task 4 - Integration
"Add SearchBar to existing ProductListing page..."
→ Review changes, verify existing page still works

### Task 5 - Tests
"Generate tests following this existing test pattern..."
→ Review tests, verify coverage

## Step 4: Test and Verify
- All tests pass (42 new, 186 existing unchanged)
- Manual testing on Chrome, Firefox, Safari, mobile
- Search returns relevant results
- Filters work correctly
- Performance: search < 200ms

## Step 5: Code Review
- Self-review caught missing debounce on search input
- Peer review caught missing pagination on results
- Both fixed and re-tested

## Step 6: Stage and QA
- Deployed to staging
- QA tested 28 test cases, all passed
- Product owner approved

## Step 7: Deploy and Monitor
- Feature flag: PRODUCT_SEARCH enabled for 5%
- 24 hours: no errors, response times normal
- Increased to 25%, then 100%
- Flag removed after 1 week

## Step 8: Learn and Iterate
- AI was most effective for: boilerplate API code, test generation
- AI was least effective for: search relevance tuning (needed manual work)
- Saved prompt templates for search-related features
- Updated AI-CONTEXT.md with new search patterns
```

---

### Quick Reference: AI Workflow Commands

Common AI prompting sequences for development workflow:

```markdown
### Start of Day
"Here's my project context [AI-CONTEXT.md].
Today I'm working on [feature/task].
Here are the relevant files: [list].
Let's start with [first subtask]."

### Switching Tasks
"New task context: I'm now working on [different feature].
Relevant files: [list].
Existing pattern to follow: [paste example].
Task: [description]."

### Continuing Work
"Continuing from where we left off on [feature].
Last completed: [what was done].
Next step: [what needs to happen].
Here's the current state of the code: [paste]."

### End of Session
"Let's wrap up the current task.
Summarize what we've done:
1. Changes made
2. Files modified
3. Tests added
4. What's left to do
Generate a status update I can share with my team."

### Getting Unstuck
"I'm stuck on [problem].
What I've tried: [list attempts].
Current code: [paste].
Error/issue: [describe].
Constraints: [what I can't change].
Suggest 3 different approaches to fix this."
```

---

## Common Planning Mistakes

### Mistake 1: Skipping Requirements
**Problem:** Jumping into coding without clear requirements.
**Solution:** Document what, who, and acceptance criteria for every feature.

### Mistake 2: Vague Specifications
**Problem:** "The system should be fast" - not measurable.
**Solution:** Specific numbers: "API responses under 200ms (p95)."

### Mistake 3: Ignoring AI Context
**Problem:** Not providing AI with project-specific information.
**Solution:** Create and maintain AI-CONTEXT.md with all patterns.

### Mistake 4: No Iteration Planning
**Problem:** Planning everything at once, never updating.
**Solution:** Plan in phases, update weekly.

### Mistake 5: Missing Technical Decisions
**Problem:** Making tech decisions on the fly.
**Solution:** Document decisions with ADRs before implementation.

### Mistake 6: Underestimating Testing
**Problem:** Testing as afterthought.
**Solution:** Include testing in every estimate (add 20-30%).

### Mistake 7: No Rollback Plan
**Problem:** No plan when things go wrong.
**Solution:** Document rollback procedures before first deployment.

### Mistake 8: Over-Planning
**Problem:** Spending too long planning, not building.
**Solution:** Time-box planning phase. Plan MVP in detail, outline rest.

---

## Tools and Resources

### Planning Tools
| Tool | Purpose | Cost |
|------|---------|------|
| Notion | Documentation, planning | Free-$10/mo |
| Linear | Issue tracking | Free-$8/mo |
| Figma | Design, wireframes | Free |
| Excalidraw | Diagrams | Free |
| Miro | Collaboration | Free tier |

### AI Tools for Development
| Tool | Best For | Cost |
|------|----------|------|
| GitHub Copilot | Code completion | $10-19/mo |
| Claude | Complex reasoning, planning | Pay per use |
| Cursor | AI-native IDE | $20/mo |
| v0.dev | UI component generation | Free tier |

### Reference Resources
- [The Twelve-Factor App](https://12factor.net/)
- [OWASP Cheat Sheets](https://cheatsheetseries.owasp.org/)
- [React Documentation](https://react.dev/)
- [Prisma Documentation](https://www.prisma.io/docs/)

---

## Checklist: Ready for AI Development

### Requirements Complete
```
□ Project vision documented with success criteria
□ User personas defined
□ User stories written with acceptance criteria
□ Feature specifications complete
□ Non-functional requirements defined
□ Edge cases and error scenarios identified
□ Scope clearly defined (in/out)
```

### Design Complete
```
□ Information architecture documented
□ Wireframes or mockups available
□ Design system/tokens defined
□ Interaction specifications written
□ Responsive behavior documented
□ Accessibility requirements specified
```

### Technical Planning Complete
```
□ Technology stack selected and documented
□ Architecture designed with diagrams
□ Database schema defined
□ API specification written
□ Key technical decisions recorded (ADRs)
□ Testing strategy defined
□ Deployment strategy planned
```

### AI Preparation Complete
```
□ AI-CONTEXT.md created with full project details
□ Coding conventions documented with examples
□ Project structure defined and explained
□ Key patterns identified with code samples
□ Project-specific prompt templates created
□ Feature implementation guides written
```

### Development Environment Ready
```
□ Repository created and configured
□ Initial project structure set up
□ Development dependencies installed
□ Linting and formatting configured
□ Environment variables documented
□ Local development working
□ CI/CD pipeline configured
```

### Team Alignment
```
□ Team has reviewed all requirements
□ Technical approach agreed by all
□ AI tool usage guidelines clear
□ Workflow and ceremonies defined
□ Communication channels set up
□ Escalation paths documented
```

### Risk Management
```
□ Risks identified and assessed
□ Mitigation strategies documented
□ Contingency plans in place
□ Rollback procedures defined
```

---

## Next Steps

After completing your planning:

1. **Set up your project** using the structure defined
2. **Create the AI context document** for your project
3. **Start Sprint 1** with foundation tasks
4. **Build features incrementally** using the feature guides
5. **Update documentation** as you learn
6. **Share learnings** with your team

---

## Related Guides

- **[Beginner Guide](./AI-CODING-BEGINNER-GUIDE.md)** — AI prompting fundamentals
- **[Advanced Guide](./AI-CODING-ADVANCED-GUIDE.md)** — Advanced development workflows
- **[Agent Guide](./AI-CODING-AGENT-GUIDE.md)** — AI agent workflows and safety
- **[Security Guide](./AI-CODING-SECURITY-GUIDE.md)** — Security considerations
- **[Team Guide](./AI-CODING-TEAM-GUIDE.md)** — Team collaboration
