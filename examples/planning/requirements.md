# Requirements & Feature Plan Template

<!-- Template from AI-DEVELOPMENT-PLANNING-GUIDE.md — Phases 1-2 + Feature Planning Workflow -->
<!-- Copy this file into your project and fill in the sections relevant to your feature. -->
<!-- Delete any sections that don't apply. -->

---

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

---

## Enhancement Brief (for changes to existing features)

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

---

## User Stories

### User Story: [ID]

#### Summary
**As a** [specific user type]
**I want** [specific goal]
**So that** [measurable benefit]

#### Story Details

**Background/Context**
[Why does this user need this? What's the current pain?]

**User Flow**
1. User [starting state/trigger]
2. User [action 1]
3. System [response 1]
4. User [action 2]
5. System [response 2]
6. [End state]

#### Acceptance Criteria

**Functional Criteria**
- [ ] **Given** [precondition] **When** [action] **Then** [result]
- [ ] **Given** [precondition] **When** [action] **Then** [result]

**UI/UX Criteria**
- [ ] [UI requirement with specifics]
- [ ] [Accessibility requirement]

**Performance Criteria**
- [ ] [Performance requirement with numbers]

**Security Criteria**
- [ ] [Security requirement]

#### Edge Cases and Error Handling

| Scenario | Expected Behavior | Error Message |
|----------|-------------------|---------------|
| [Edge case 1] | [Behavior] | [Message if applicable] |
| [Invalid input] | [Rejection behavior] | [Error message] |

#### Technical Considerations
- Dependencies: [Other stories this depends on]
- Data requirements: [What data is needed]
- API changes: [Backend changes needed]
- Third-party: [External services involved]

#### Design References
- Wireframe: [Link]
- Final design: [Link]
- Design system components: [List]

#### Testing Notes
- Test scenarios: [Key test cases]
- Test data needed: [Specific data requirements]

#### Priority and Sizing
- Priority: [Must Have / Should Have / Nice to Have]
- Story Points: [Estimate]
- Sprint Target: [Sprint number]

#### Definition of Done
- [ ] Code complete and reviewed
- [ ] Unit tests written (>80% coverage)
- [ ] Integration tests passing
- [ ] UI matches design
- [ ] Accessibility verified
- [ ] Documentation updated
- [ ] Product owner approved

---

## Feature Requirements Matrix

### Overview
| Feature | User Stories | Priority | Sprint | Status |
|---------|--------------|----------|--------|--------|
| [Feature 1] | US-001, US-002 | Must Have | 1 | Planned |
| [Feature 2] | US-003 to US-005 | Must Have | 2 | Planned |
| [Feature 3] | US-010, US-011 | Should Have | 3 | Planned |

### Capabilities Breakdown
| Capability | User Story | Complexity | Dependencies |
|------------|------------|------------|--------------|
| [Capability 1] | US-001 | Medium | [Deps] |
| [Capability 2] | US-002 | Low | [Deps] |
| [Capability 3] | US-003 | Medium | US-001 |

### Data Requirements
| Entity | Fields | Validation | Relationships |
|--------|--------|------------|---------------|
| [Entity] | [field list] | [See schema] | [Related entities] |

### API Endpoints
| Method | Endpoint | Purpose | Auth |
|--------|----------|---------|------|
| POST | /api/[resource] | Create | Required |
| GET | /api/[resource] | List (filtered) | Required |
| GET | /api/[resource]/:id | Get details | Required |
| PATCH | /api/[resource]/:id | Update | Required (owner/admin) |
| DELETE | /api/[resource]/:id | Delete | Required (owner/admin) |

### UI Components
| Component | Purpose | Reusable | Design Link |
|-----------|---------|----------|-------------|
| [Component 1] | [Purpose] | Yes | [Link] |
| [Component 2] | [Purpose] | Yes | [Link] |
| [Component 3] | [Purpose] | No | [Link] |

---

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

---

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
