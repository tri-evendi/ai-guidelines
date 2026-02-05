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

For Detailed Examples:
See the examples/ directory for filled-out templates, workflows, and configuration files.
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

Document your component variants (buttons, inputs, cards, modals) at this level of detail for your own project. Include visual states, dimensions, spacing, and interaction behaviors. For each key page, document the layout (header, navigation, content areas, sidebars) and specify individual components with dimensions, spacing, and interaction behaviors.

> **Tip:** See `examples/context/AI-CONTEXT-new-project.md` for a filled-out example with component specs, page layouts, and modal specifications.
```

### Step 3.3: Interaction Design

For each interactive element, document:
- **Visual states:** idle, hover, active, disabled, dragging, error
- **Transitions:** animation durations and easing functions
- **Form behavior:** validation timing, error display, loading states
- **Notifications:** toast types, durations, positioning, and stacking
- **Loading patterns:** skeleton screens, spinners, optimistic updates

---

## Phase 4: Technical Planning

### Step 4.1: Technology Stack Selection

**Template: Architecture Decision Record (ADR)**

```markdown
# ADR-001: [Decision Title]

## Status
[Proposed / Accepted / Deprecated / Superseded]

## Context
[What is the issue or decision that needs to be made?]

## Decision
[What is the decision and why?]

## Options Considered

### Option A: [Name]
**Pros:**
- [Pro 1]
- [Pro 2]

**Cons:**
- [Con 1]
- [Con 2]

### Option B: [Name]
**Pros:**
- [Pro 1]
- [Pro 2]

**Cons:**
- [Con 1]
- [Con 2]

## Consequences
**Positive:**
- [Consequence 1]

**Negative:**
- [Consequence 1]

**Risks:**
- [Risk 1]
```

**Template: Tech Stack Summary**

```markdown
# Technology Stack

## Frontend
| Category | Choice | Version | Rationale |
|----------|--------|---------|-----------|
| Framework | [e.g., React] | [18.x] | [Why] |
| Language | [e.g., TypeScript] | [5.x] | [Why] |
| Styling | [e.g., Tailwind CSS] | [3.x] | [Why] |
| State Management | [e.g., Zustand] | [4.x] | [Why] |
| Forms | [e.g., React Hook Form] | [7.x] | [Why] |
| HTTP Client | [e.g., Axios] | [1.x] | [Why] |
| Testing | [e.g., Vitest] | [1.x] | [Why] |

## Backend
| Category | Choice | Version | Rationale |
|----------|--------|---------|-----------|
| Runtime | [e.g., Node.js] | [20.x] | [Why] |
| Framework | [e.g., Express] | [4.x] | [Why] |
| Language | [e.g., TypeScript] | [5.x] | [Why] |
| ORM | [e.g., Prisma] | [5.x] | [Why] |
| Validation | [e.g., Zod] | [3.x] | [Why] |
| Auth | [e.g., JWT] | [-] | [Why] |
| Testing | [e.g., Jest] | [29.x] | [Why] |

## Database
| Category | Choice | Version | Rationale |
|----------|--------|---------|-----------|
| Primary | [e.g., PostgreSQL] | [15.x] | [Why] |
| Cache | [e.g., Redis] | [7.x] | [Why] |
| Search | [e.g., PostgreSQL FTS] | [-] | [Why] |

## Infrastructure
| Category | Choice | Rationale |
|----------|--------|-----------|
| Hosting | [e.g., Railway/AWS] | [Why] |
| CDN | [e.g., CloudFlare] | [Why] |
| Email | [e.g., SendGrid] | [Why] |
| Monitoring | [e.g., Sentry] | [Why] |
| CI/CD | [e.g., GitHub Actions] | [Why] |
```

### Step 4.2: Architecture Design

```markdown
# Architecture Design

## High-Level Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                        Client Layer                          │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐   │
│  │  React   │  │  React   │  │  React   │  │  React   │   │
│  │  Pages   │  │Components│  │  Hooks   │  │  State   │   │
│  └────┬─────┘  └────┬─────┘  └────┬─────┘  └────┬─────┘   │
│       └──────────────┴─────────────┴──────────────┘         │
│                          │ HTTP/REST                          │
└──────────────────────────┼──────────────────────────────────┘
                           │
┌──────────────────────────┼──────────────────────────────────┐
│                    API Layer (Express)                        │
│  ┌──────────┐  ┌────────┴───┐  ┌──────────┐  ┌──────────┐ │
│  │  Routes  │  │ Middleware  │  │ Services │  │Validators│ │
│  └────┬─────┘  └────────────┘  └────┬─────┘  └──────────┘ │
│       └───────────────────────────────┘                      │
│                          │ Prisma ORM                         │
└──────────────────────────┼──────────────────────────────────┘
                           │
┌──────────────────────────┼──────────────────────────────────┐
│                    Data Layer                                 │
│  ┌──────────┐  ┌────────┴───┐  ┌──────────┐               │
│  │PostgreSQL│  │   Redis    │  │  S3/CDN  │               │
│  │  (Data)  │  │  (Cache)   │  │ (Files)  │               │
│  └──────────┘  └────────────┘  └──────────┘               │
└─────────────────────────────────────────────────────────────┘
```

## Component Details

### Frontend Architecture
```
src/
├── components/
│   ├── ui/              # Base components (Button, Input, Modal)
│   └── features/        # Feature components (TaskCard, TeamList)
├── pages/               # Route pages
├── hooks/               # Custom hooks (useAuth, useTasks)
├── services/            # API client functions
├── stores/              # State management (Zustand stores)
├── types/               # TypeScript type definitions
├── utils/               # Utility functions
└── styles/              # Global styles, theme
```

### Backend Architecture
```
src/
├── routes/              # Express route definitions
├── controllers/         # Request handlers
├── services/            # Business logic
├── models/              # Prisma schema, types
├── middleware/           # Auth, validation, error handling
├── utils/               # Shared utilities
├── jobs/                # Background jobs (emails, cleanup)
└── config/              # Environment configuration
```

### Database Architecture
```
Primary Database (PostgreSQL)
├── users                # User accounts
├── teams                # Team entities
├── team_members         # User-team relationships
├── tasks                # Task entities
├── comments             # Task comments
├── invites              # Team invitations
└── audit_log            # Activity tracking

Cache (Redis)
├── session:*            # User sessions
├── team:*:members       # Team member cache
└── rate:*               # Rate limiting
```

## Security Architecture

### Authentication Flow
```
Client                    Server                    Database
  │                         │                         │
  │  POST /auth/login       │                         │
  │  {email, password}      │                         │
  │────────────────────────▶│                         │
  │                         │  Find user by email     │
  │                         │────────────────────────▶│
  │                         │  User record            │
  │                         │◀────────────────────────│
  │                         │                         │
  │                         │  Verify password (bcrypt)│
  │                         │  Generate JWT tokens    │
  │                         │                         │
  │  {accessToken}          │                         │
  │  Set-Cookie: refreshToken│                        │
  │◀────────────────────────│                         │
  │                         │                         │
  │  GET /api/tasks         │                         │
  │  Authorization: Bearer  │                         │
  │────────────────────────▶│                         │
  │                         │  Verify JWT             │
  │                         │  Check permissions      │
  │                         │────────────────────────▶│
  │                         │  Query results          │
  │                         │◀────────────────────────│
  │  {tasks}                │                         │
  │◀────────────────────────│                         │
```

## Data Flow Diagrams

Document sequence diagrams for your critical flows (authentication, data creation, etc.) showing how requests travel through Client → API → Database → External Services.

## Scaling Strategy

| Component | Current | Growth Strategy | Trigger |
|-----------|---------|-----------------|---------|
| Web Server | 1 instance | Auto-scale to 4 | CPU > 70% |
| Database | Single instance | Add read replicas | Connections > 80% |
| Cache | Single Redis | Redis Cluster | Memory > 80% |
| Files | Local storage | S3 + CDN | Storage > 10GB |
```

### Step 4.3: Database Design

```markdown
# Database Design

## Entity Relationship Diagram

```
┌──────────────┐       ┌──────────────┐       ┌──────────────┐
│    users     │       │    teams     │       │    tasks     │
├──────────────┤       ├──────────────┤       ├──────────────┤
│ id (PK)      │       │ id (PK)      │       │ id (PK)      │
│ email        │       │ name         │       │ title        │
│ password_hash│       │ slug         │       │ description  │
│ name         │       │ created_by   │──┐    │ status       │
│ avatar_url   │       │ created_at   │  │    │ priority     │
│ created_at   │       │ updated_at   │  │    │ due_date     │
│ updated_at   │       └──────────────┘  │    │ team_id (FK) │
│ deleted_at   │              │          │    │ assignee (FK)│
└──────────────┘              │          │    │ created_by   │
       │               ┌──────┴───────┐  │    │ created_at   │
       │               │ team_members │  │    │ updated_at   │
       │               ├──────────────┤  │    │ deleted_at   │
       └───────────────│ user_id (FK) │  │    └──────────────┘
                       │ team_id (FK) │  │           │
                       │ role         │  │    ┌──────┴───────┐
                       │ joined_at    │  │    │   comments   │
                       └──────────────┘  │    ├──────────────┤
                                         │    │ id (PK)      │
                       ┌──────────────┐  │    │ task_id (FK) │
                       │   invites    │  │    │ user_id (FK) │
                       ├──────────────┤  │    │ content      │
                       │ id (PK)      │  │    │ created_at   │
                       │ team_id (FK) │  │    │ updated_at   │
                       │ email        │  │    └──────────────┘
                       │ role         │  │
                       │ token        │  │
                       │ invited_by   │──┘
                       │ expires_at   │
                       │ accepted_at  │
                       └──────────────┘
```

## Table Definitions

For each table, document:
- Column definitions with types and constraints
- Primary keys and foreign key relationships
- Indexes for common query patterns
- Soft delete strategy if applicable

### Migration Strategy

1. All migrations must be reversible
2. No data-destructive changes in production
3. Large data migrations run in batches
4. Test migrations against production-like data

> See `examples/context/AI-CONTEXT-new-project.md` for complete SQL table definitions.
```

### Step 4.4: API Design

```markdown
# API Specification

## Overview

### Base URL
```
Production: https://api.taskflow.app/v1
Staging:    https://api-staging.taskflow.app/v1
Local:      http://localhost:3001/v1
```

### Versioning
- URL-based: `/v1/`, `/v2/`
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
    "perPage": 20,
    "total": 150,
    "totalPages": 8
  }
}
```

### Error Codes
| Code | HTTP Status | Description |
|------|-------------|-------------|
| VALIDATION_ERROR | 400 | Invalid input data |
| UNAUTHORIZED | 401 | Not authenticated |
| FORBIDDEN | 403 | Not authorized |
| NOT_FOUND | 404 | Resource not found |
| CONFLICT | 409 | Resource conflict |
| RATE_LIMITED | 429 | Too many requests |
| INTERNAL_ERROR | 500 | Server error |

### Rate Limiting
| Endpoint | Limit | Window |
|----------|-------|--------|
| Authentication | 5 requests | 15 minutes |
| API (authenticated) | 100 requests | 1 minute |
| File uploads | 10 requests | 1 minute |

## Endpoints

Document each endpoint following this template:

### [METHOD] /path
[Brief description]

**Request:** JSON body with field types and validation rules
**Response:** JSON response following the standard format above
**Authorization:** Required roles/permissions
**Side Effects:** Async operations triggered (emails, notifications)
**Errors:** Specific error codes for this endpoint

> See `examples/context/AI-CONTEXT-new-project.md` for a complete filled-out API specification with all endpoints documented.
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

### E2E Tests
**Scope:** Critical user journeys
**Tools:** Playwright
**Coverage Target:** Critical paths

## Test Coverage Requirements

| Area | Minimum | Target | Focus |
|------|---------|--------|-------|
| Business logic | 90% | 95% | All edge cases |
| API endpoints | 80% | 90% | Success + error paths |
| UI components | 70% | 80% | Rendering + interactions |
| Utilities | 95% | 100% | All inputs |
| Overall | 80% | 85% | Balanced |

## CI/CD Integration

Configure your CI pipeline to run tests automatically on push and pull request. See `examples/workflows/test.yml` for a complete GitHub Actions workflow configuration.
```

---

## Phase 6: Deployment and Operations Planning

```markdown
# Deployment and Operations

## Environments

| Environment | Purpose | URL | Deploy Method |
|-------------|---------|-----|---------------|
| Local | Development | localhost:3000 | Manual |
| Staging | Testing | staging.taskflow.app | Auto on merge to main |
| Production | Live users | taskflow.app | Manual trigger |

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
| Database connections | < 80% pool | > 90% pool |

### Alerting Rules
| Severity | Response Time | Channel | Escalation |
|----------|---------------|---------|------------|
| Critical | 5 minutes | PagerDuty + Slack | CTO after 15 min |
| High | 30 minutes | Slack #alerts | Lead after 1 hour |
| Medium | 4 hours | Slack #monitoring | Next standup |
| Low | Next business day | Email | Weekly review |

## Runbooks

### Runbook: High Error Rate
```
1. Check Sentry for error details
2. Check recent deployments (rollback if within 1 hour)
3. Check external service status
4. Check database connection pool
5. If resolved: document root cause
6. If not resolved: escalate to on-call
```

### Runbook: Database Connection Issues
```
1. Check connection pool usage: SELECT * FROM pg_stat_activity;
2. Check for long-running queries
3. Kill idle connections if pool exhausted
4. Check if connection limit needs increasing
5. Verify no connection leaks in application code
```

### Runbook: High Memory Usage
```
1. Check application memory profile
2. Identify memory-heavy processes
3. Check for memory leaks (growing over time)
4. Restart affected service if critical
5. Scale up if consistent growth
```

## Rollback Procedures

### Application Rollback
```
1. Identify the issue (monitoring, user reports)
2. Decision: Rollback vs. hotfix
3. If rollback:
   a. Switch blue-green deployment
   b. Verify old version working
   c. Communicate to team
4. If hotfix:
   a. Create hotfix branch
   b. Fix, test, deploy with expedited review
```

### Database Rollback
```
1. Never rollback without data backup verification
2. Run reverse migration
3. Verify data integrity
4. Test application with rolled-back schema
```
```

---

## Phase 7: AI-Ready Documentation

### Step 7.1: Project Context Document

Your project should include an AI-CONTEXT.md file with these sections:

1. **Project Overview** — What the project does, quick facts
2. **Technology Stack** — Frontend, backend, database, infrastructure
3. **Project Structure** — Directory layout with explanations
4. **Coding Conventions** — TypeScript/language rules, naming conventions, file organization
5. **Key Patterns** — API response format, error handling, component structure, data fetching, validation (with code examples from your project)
6. **Key Files Reference** — Entry points, config files, critical modules
7. **Current Implementation Status** — What's done, in progress, planned
8. **Common AI Prompts** — Template prompts for creating endpoints, components, tests

> See `examples/context/AI-CONTEXT-new-project.md` for a complete filled-out example.
> See `examples/context/AI-CONTEXT-existing-project.md` for adapting to existing projects.

### Step 7.2: Feature Implementation Guides

```markdown
# Feature Implementation Guide

## Overview
This guide provides the implementation order and AI prompts for building features.

## Implementation Order

### Sprint 1: Foundation
1. Project setup and configuration
2. Database schema and migrations
3. Authentication system
4. Base API structure

### Sprint 2: Core Features
1. Team management (CRUD)
2. Task management (CRUD)
3. Task board view
4. Task assignment

### Sprint 3: Enhancement
1. Dashboard with metrics
2. Email notifications
3. Task comments
4. Search and filtering

### Implementation Prompts

For each task in your implementation plan, create targeted AI prompts that include:
- The specific task description
- Relevant existing code patterns to follow
- Schema/type definitions needed
- References to similar existing code in the project

Keep prompts focused on one task at a time, and always include project context and pattern examples.
```

---

## Phase 8: Development Preparation

### Step 8.1: Development Environment Setup

```markdown
# Development Environment

## Prerequisites
| Tool | Version | Purpose |
|------|---------|---------|
| Node.js | 20 LTS | Runtime |
| pnpm | 8.x | Package manager |
| PostgreSQL | 15.x | Database |
| Redis | 7.x | Cache |
| Docker | Latest | Containers |

## Initial Setup
```bash
# Clone and install
git clone [repo-url]
cd taskflow
pnpm install

# Environment setup
cp .env.example .env
# Edit .env with local values

# Database setup
docker-compose up -d postgres redis
pnpm db:migrate
pnpm db:seed

# Start development
pnpm dev         # Starts frontend + backend
```

## Environment Variables
| Variable | Purpose | Example |
|----------|---------|---------|
| DATABASE_URL | PostgreSQL connection | postgresql://user:pass@localhost:5432/taskflow |
| REDIS_URL | Redis connection | redis://localhost:6379 |
| JWT_SECRET | Token signing | [random 64 char string] |
| SENDGRID_KEY | Email service | SG.xxx |
| FRONTEND_URL | CORS origin | http://localhost:3000 |

## IDE Setup
- Install ESLint extension
- Install Prettier extension
- Install Tailwind CSS IntelliSense
- Install Prisma extension
- Enable format on save
- Enable TypeScript strict mode
```

### Step 8.2: Project Structure Setup

```markdown
# Initial Project Structure

## Repository Setup
```
taskflow/
├── .github/
│   └── workflows/       # CI/CD pipelines
├── frontend/
│   ├── src/
│   │   ├── components/  # React components
│   │   ├── pages/       # Route pages
│   │   ├── hooks/       # Custom hooks
│   │   ├── services/    # API client
│   │   ├── stores/      # State management
│   │   ├── types/       # TypeScript types
│   │   ├── utils/       # Utilities
│   │   └── styles/      # Global styles
│   ├── public/          # Static assets
│   ├── package.json
│   └── tsconfig.json
├── backend/
│   ├── src/
│   │   ├── routes/      # API routes
│   │   ├── controllers/ # Request handlers
│   │   ├── services/    # Business logic
│   │   ├── middleware/  # Express middleware
│   │   ├── models/      # Data models
│   │   ├── utils/       # Utilities
│   │   ├── jobs/        # Background jobs
│   │   └── config/      # Configuration
│   ├── prisma/
│   │   ├── schema.prisma
│   │   └── migrations/
│   ├── package.json
│   └── tsconfig.json
├── docs/                # Documentation
├── docker-compose.yml
├── .env.example
├── AI-CONTEXT.md        # AI context document
└── README.md
```

## Configuration Files

### ESLint Configuration
Use shared config across frontend and backend with TypeScript rules.

### Prettier Configuration
Standard formatting: single quotes, semicolons, trailing commas.

### TypeScript Configuration
Strict mode enabled with path aliases.
```

---

## Estimation and Budgeting

```markdown
# Estimation

## Estimation Approach

### T-Shirt Sizing
| Size | Story Points | Typical Duration | Example |
|------|-------------|------------------|---------|
| XS | 1 | 1-2 hours | Fix typo, update config |
| S | 2-3 | 2-4 hours | Simple CRUD endpoint |
| M | 5 | 1-2 days | Feature with tests |
| L | 8 | 2-3 days | Complex feature |
| XL | 13 | 3-5 days | Major feature, break down further |

### AI Development Adjustment
| Task Type | Traditional | With AI | Savings |
|-----------|------------|---------|---------|
| Boilerplate code | 2 hours | 15 min | 87% |
| CRUD operations | 4 hours | 1 hour | 75% |
| Unit tests | 2 hours | 30 min | 75% |
| Complex logic | 8 hours | 6 hours | 25% |
| UI components | 4 hours | 1 hour | 75% |
| Bug investigation | 2 hours | 1 hour | 50% |
| Code review | 1 hour | 30 min | 50% |

### Feature Estimation Template
| Feature | Tasks | Base Est. | AI Adj. | Buffer | Final |
|---------|-------|-----------|---------|--------|-------|
| [Feature 1] | [#] | [hours] | [-X%] | [+20%] | [hours] |
| [Feature 2] | [#] | [hours] | [-X%] | [+20%] | [hours] |

## Budget Template
| Category | Monthly | 6 Months | Annual |
|----------|---------|----------|--------|
| Infrastructure | $100 | $600 | $1,200 |
| Third-party APIs | $50 | $300 | $600 |
| AI tools | $40 | $240 | $480 |
| Domain/SSL | $2 | $12 | $24 |
| **Total** | **$192** | **$1,152** | **$2,304** |
```

---

## Risk Assessment and Mitigation

```markdown
# Risk Assessment

## Risk Matrix

| Risk | Likelihood | Impact | Score | Mitigation |
|------|-----------|--------|-------|------------|
| Key developer leaves | Medium | High | High | Documentation, pair programming |
| Third-party API changes | Medium | Medium | Medium | Abstract integrations, version pins |
| Scope creep | High | Medium | High | Strict scope definition, change process |
| Security breach | Low | Critical | High | Security audit, OWASP compliance |
| Performance issues | Medium | Medium | Medium | Load testing, monitoring |
| AI generates bad code | Medium | Low | Medium | Code review process, testing |

## Mitigation Strategies

### Technical Risks
| Risk | Strategy | Owner | Status |
|------|----------|-------|--------|
| Database scaling | Design for read replicas from day 1 | Lead Dev | Planned |
| API versioning | Version in URL from start | Lead Dev | Planned |
| Browser compatibility | Automated cross-browser testing | QA | Planned |

### Process Risks
| Risk | Strategy | Owner | Status |
|------|----------|-------|--------|
| Communication gaps | Daily standup, async updates | PM | Active |
| Estimation accuracy | Track actuals, adjust | Team | Active |
| AI dependency | Team can code without AI | Lead Dev | Active |

## Contingency Plans
| Scenario | Trigger | Plan | Owner |
|----------|---------|------|-------|
| Major bug in production | Critical bug found | Rollback, hotfix process | On-call |
| Missed sprint goal | < 80% completion | Scope reduction, extra sprint | PM |
| Team member unavailable | Unplanned absence | Redistribute, prioritize | PM |
```

---

## Sprint and Iteration Planning

```markdown
# Sprint Planning

## Sprint Structure

### Sprint Duration: 2 Weeks

| Day | Activity |
|-----|----------|
| Day 1 | Sprint planning, task breakdown |
| Day 2-4 | Development (Sprint focus 1) |
| Day 5-6 | Development (Sprint focus 2) |
| Day 7-8 | Development + integration |
| Day 9 | Testing, bug fixes |
| Day 10 | Demo, retrospective, planning |

## Sprint 1: Foundation

### Goals
- Project setup complete
- Authentication working
- Basic API structure established

### Stories
| ID | Story | Points | Assignee |
|----|-------|--------|----------|
| US-010 | User registration | 3 | Dev 1 |
| US-011 | User login | 3 | Dev 1 |
| US-012 | JWT token management | 5 | Dev 1 |
| US-013 | Project setup (frontend) | 3 | Dev 2 |
| US-014 | Project setup (backend) | 3 | Dev 2 |

**Total: 17 points**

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
| [Action 2] | [Name] | [Date] |

### AI Development Retrospective
- **Most effective prompts:** [Examples]
- **Time saved by AI:** [Estimate]
- **Areas where AI struggled:** [Examples]
- **Prompt library updates needed:** [List]
```

```markdown
# Template: Change Request

## Change: [Title]
## Date: [Date]
## Requester: [Name]

### Description
[What change is being requested]

### Justification
[Why is this change needed]

### Impact Assessment
| Area | Impact | Risk |
|------|--------|------|
| Timeline | [Impact] | [Risk level] |
| Budget | [Impact] | [Risk level] |
| Scope | [Impact] | [Risk level] |
| Technical | [Impact] | [Risk level] |

### Decision
- [ ] Approved
- [ ] Rejected
- [ ] Deferred

### Notes
[Any conditions or modifications]
```

---

## Working with Existing Projects

This section covers how to prepare an existing project for AI-assisted development and how to safely plan new features.

### Step 1: Codebase Assessment

#### Project Health Check

Before adding AI to your workflow, assess the current state:

```markdown
## Codebase Health Assessment

### Code Quality
- [ ] Consistent coding style: [Yes/No - details]
- [ ] TypeScript/type safety: [Full/Partial/None]
- [ ] Linting configured: [Yes/No - tool]
- [ ] Formatting configured: [Yes/No - tool]

### Testing
- [ ] Unit tests exist: [Yes/No - coverage %]
- [ ] Integration tests exist: [Yes/No]
- [ ] E2E tests exist: [Yes/No]
- [ ] CI pipeline runs tests: [Yes/No]

### Documentation
- [ ] README is current: [Yes/No]
- [ ] API documentation exists: [Yes/No]
- [ ] Architecture documented: [Yes/No]
- [ ] Key decisions recorded: [Yes/No]

### Dependencies
- [ ] Dependencies up to date: [Yes/No - how old]
- [ ] Known vulnerabilities: [Count]
- [ ] License compliance: [Checked/Not checked]

### Technical Debt
- [ ] Known tech debt items: [List]
- [ ] Critical debt: [Items that must be fixed first]
- [ ] Estimated debt cost: [Time to fix]
```

#### Architecture Understanding

```markdown
## Current Architecture Map

### System Overview
[Diagram showing current architecture]

### Technology Stack
| Layer | Technology | Version | Status |
|-------|-----------|---------|--------|
| Frontend | [Technology] | [Version] | [Current/Outdated] |
| Backend | [Technology] | [Version] | [Current/Outdated] |
| Database | [Technology] | [Version] | [Current/Outdated] |
| Hosting | [Platform] | - | [Active] |

### Key Architectural Patterns
- **Routing:** [Pattern used]
- **State management:** [Approach]
- **Data fetching:** [Pattern]
- **Error handling:** [Approach]
- **Authentication:** [Method]

### Critical Paths
| Path | Importance | Complexity | Risk of Change |
|------|-----------|------------|----------------|
| Authentication flow | Critical | High | High |
| Payment processing | Critical | High | Very High |
| User registration | High | Medium | Medium |
| Dashboard rendering | Medium | Medium | Low |
```

### Step 2: Create AI Context for Existing Code

```markdown
## AI Context Document for Existing Project

### Project Overview
**Name:** [Project name]
**Description:** [What it does]
**Age:** [How old]
**Team size:** [Current team]
**Users:** [Active user count]

### Architecture
[Brief architecture description]

### Code Patterns
Document the ACTUAL patterns used in the project, even if they aren't ideal.

#### API Pattern
```typescript
// This is how we CURRENTLY handle API routes:
[Paste an actual example from your codebase]
```

#### Component Pattern
```typescript
// This is how we CURRENTLY structure components:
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

#### Upstream Dependencies
```
New Feature
    │
    ├── Needs: Auth system (stable)
    ├── Needs: User API (stable)
    └── Needs: Database schema (needs migration)
```

### Risk Assessment
| Risk | Likelihood | Impact | Mitigation |
|------|-----------|--------|------------|
| Breaks existing auth | Low | Critical | Feature flag, thorough testing |
| Dashboard layout shift | Medium | Medium | Visual regression tests |
| Performance regression | Low | Medium | Performance benchmarks |

### Testing Requirements
| Area | Current Coverage | Additional Tests Needed |
|------|-----------------|------------------------|
| Auth hook | 85% | Test new role permissions |
| Dashboard | 60% | Test with new component added |
| New API endpoint | 0% | Full test suite needed |
```

#### Regression Testing Strategy

```markdown
## Regression Testing Plan

### Critical Paths to Verify
| Path | Test Type | Automated | Manual Check |
|------|-----------|-----------|--------------|
| Login → Dashboard | E2E | Yes | Visual check |
| Create task | E2E | Yes | Form behavior |
| Team settings | E2E | No | Full walkthrough |

### Database Migration Testing
```
1. Backup production database
2. Restore to staging
3. Run migration forward
4. Run full test suite
5. Run migration backward
6. Verify data integrity
```

### Performance Baseline
| Metric | Current | After Feature | Acceptable |
|--------|---------|---------------|------------|
| Page load (Dashboard) | 1.2s | [Measure] | < 2s |
| API response (/tasks) | 85ms | [Measure] | < 200ms |
| Memory usage | 65MB | [Measure] | < 100MB |
```

### Step 4: Safe Deployment for Existing Projects

```markdown
## Deployment Checklist for Existing Projects

### Pre-Deployment
□ All tests passing (existing + new)
□ No new linting warnings
□ Database migration tested on staging
□ Feature flag configured (if applicable)
□ Rollback plan documented
□ Team notified of deployment
□ Monitoring alerts configured

### Deployment
□ Deploy to staging first
□ Run full regression suite
□ Manual QA on staging
□ Deploy to production (off-peak hours)
□ Enable feature flag for internal users
□ Monitor error rates for 30 minutes
□ Gradually roll out to all users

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

### Task 1: Database Changes
**Scope:** Create migration for new tables/columns
**Files:**
- `prisma/schema.prisma`
- `prisma/migrations/[timestamp]/`
**Depends on:** Nothing
**AI Prompt Strategy:** Schema design with constraints

### Task 2: Backend Service
**Scope:** Business logic for the feature
**Files:**
- `src/services/featureService.ts`
- `src/types/feature.ts`
**Depends on:** Task 1
**AI Prompt Strategy:** Service with existing patterns

### Task 3: API Endpoint
**Scope:** REST endpoint with validation
**Files:**
- `src/routes/feature.ts`
- `src/controllers/featureController.ts`
**Depends on:** Task 2
**AI Prompt Strategy:** Route + controller following existing patterns

### Task 4: Frontend Component
**Scope:** UI component with state management
**Files:**
- `src/components/features/FeatureName.tsx`
- `src/hooks/useFeature.ts`
**Depends on:** Task 3
**AI Prompt Strategy:** Component with design system

### Task 5: Tests
**Scope:** Unit + integration tests
**Files:**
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
- [ ] Authentication/authorization checked
- [ ] No sensitive data exposed

### Performance
- [ ] No unnecessary re-renders (React)
- [ ] No N+1 query issues
- [ ] Appropriate use of indexing
- [ ] No memory leaks (event listeners, subscriptions)
```

---

### Step 4: Test and Verify

#### 4.1 Testing Strategy per Task

```markdown
## Test Plan: [Feature Name]

### Unit Tests
| Component | Test Cases | Priority |
|-----------|------------|----------|
| [Service function] | Happy path, validation errors, edge cases | High |
| [UI Component] | Renders correctly, interaction events | Medium |
| [Utility] | All input variations | High |

### Integration Tests
| Flow | Test Cases | Priority |
|------|------------|----------|
| [API endpoint] | Auth, success, error responses | High |
| [Component tree] | Parent-child interaction | Medium |

### Manual Testing
| Scenario | Steps | Expected Result |
|----------|-------|-----------------|
| [Scenario 1] | [Step by step] | [Expected] |
| [Scenario 2] | [Step by step] | [Expected] |
```

---

### Step 5: Code Review

#### 5.1 Self-Review with AI

```
Review this code I'm about to submit as a PR.

CONTEXT:
[What the feature does]

CODE CHANGES:
[Paste the diff or changed files]

EXISTING PATTERNS:
[Paste project conventions]

Review for:
1. Bugs or logic errors
2. Security issues
3. Performance concerns
4. Pattern violations
5. Missing error handling
6. Missing edge cases
7. Test coverage gaps
```

#### 5.2 PR Template

```markdown
## Description
[What this PR does]

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Enhancement
- [ ] Refactoring
- [ ] Documentation

## Changes Made
- [Change 1]
- [Change 2]

## Testing
- [ ] Unit tests added/updated
- [ ] Integration tests added/updated
- [ ] Manual testing completed

## Screenshots (if UI changes)
[Before/After screenshots]

## Checklist
- [ ] Code follows project conventions
- [ ] Self-review completed
- [ ] AI-generated code reviewed line-by-line
- [ ] No console.logs or debug code
- [ ] Types properly defined (no `any`)
- [ ] Error handling complete
```

---

### Step 6: Stage and QA

```markdown
## Staging Verification Checklist

### Functionality
- [ ] Feature works as specified
- [ ] Edge cases handled
- [ ] Error states display correctly
- [ ] Loading states work

### Compatibility
- [ ] Chrome: Works
- [ ] Firefox: Works
- [ ] Safari: Works
- [ ] Mobile: Works

### Regression
- [ ] Existing features still work
- [ ] No console errors
- [ ] No visual regressions
- [ ] Performance acceptable
```

---

### Step 7: Deploy and Monitor

```markdown
## Deployment Checklist

### Pre-Deploy
- [ ] Staging QA approved
- [ ] Database migrations ready
- [ ] Feature flags configured
- [ ] Rollback plan documented
- [ ] Team notified

### Deploy
- [ ] Deploy during low-traffic window
- [ ] Monitor error rates for 30 minutes
- [ ] Check key metrics dashboards
- [ ] Verify feature flag behavior

### Post-Deploy
- [ ] All monitoring green
- [ ] Sample user flows verified
- [ ] Stakeholders notified
```

---

### Step 8: Learn and Iterate

#### 8.1 Feature Retrospective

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

```markdown
## Prompt Library Update

### New Prompts to Add
| Prompt | Category | Success Rate | Notes |
|--------|----------|-------------|-------|
| [Prompt summary] | [Backend/Frontend/Testing] | [High/Medium] | [When to use] |

### Prompts to Retire
| Prompt | Reason | Replacement |
|--------|--------|-------------|
| [Prompt summary] | [Why remove] | [Better alternative] |

### Pattern Updates
| Pattern | Change | Reason |
|---------|--------|--------|
| [Pattern name] | [What changed] | [Why] |
```

---

### Complete Workflow Example

Apply steps 1-8 above to your feature. A typical flow looks like:

1. **Scope:** Write feature brief with requirements and constraints
2. **Plan:** Break into tasks, assess impact, design with AI assistance
3. **Build:** Implement each task using the AI development loop (prompt → review → integrate → test → commit)
4. **Test:** Run automated tests, do manual verification, check edge cases
5. **Review:** Self-review with AI, then peer review with PR template
6. **Stage:** Deploy to staging, run QA testing, get sign-off
7. **Deploy:** Use feature flags for gradual rollout, monitor metrics
8. **Learn:** Run retrospective, capture effective prompts, update docs

---

### Quick Reference: AI Workflow Commands

When working with AI on development tasks, structure your sessions:
- **Start of session:** Provide project context (AI-CONTEXT.md), state today's task, list relevant files
- **Switching tasks:** Reset context with new task description and relevant patterns
- **Getting unstuck:** Describe the problem, what you've tried, constraints, and ask for multiple approaches
- **End of session:** Ask AI to summarize changes made, files modified, and what's left to do

---

## Common Planning Mistakes

### Mistake 1: Not Enough Detail in Requirements
**Problem:** "Build a login page" gives AI too little to work with.
**Solution:** Include all fields, validation rules, error messages, edge cases.

### Mistake 2: No Existing Code Context
**Problem:** AI generates code that doesn't match your project style.
**Solution:** Always include examples of existing patterns in your prompts.

### Mistake 3: Skipping Non-Functional Requirements
**Problem:** App works but is slow, inaccessible, or insecure.
**Solution:** Define performance, security, and accessibility requirements upfront.

### Mistake 4: Planning Everything at Once
**Problem:** Analysis paralysis, outdated plans.
**Solution:** Plan in detail for the next 2-4 weeks. Outline the rest.

### Mistake 5: No Architecture Decisions Recorded
**Problem:** Team doesn't know why choices were made.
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
