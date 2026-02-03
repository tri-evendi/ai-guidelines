# AI-Assisted Coding: Beginner Guide

A practical introduction to effective AI-assisted development.

## Table of Contents

- [Quick Start (5-Minute Overview)](#quick-start-5-minute-overview)
- [Understanding AI Capabilities](#understanding-ai-capabilities)
- [Setting Up Your Environment](#setting-up-your-environment)
- [Your First AI Coding Session](#your-first-ai-coding-session)
- [Prompt Fundamentals](#prompt-fundamentals)
- [Context Management](#context-management)
- [Reading AI Responses](#reading-ai-responses)
- [Common Mistakes to Avoid](#common-mistakes-to-avoid)
- [Verification Checklist](#verification-checklist)
- [When NOT to Use AI](#when-not-to-use-ai)
- [Troubleshooting Common Problems](#troubleshooting-common-problems)
- [Practice Exercises](#practice-exercises)
- [Glossary](#glossary)
- [Next Steps](#next-steps)

---

## Quick Start (5-Minute Overview)

### The Core Philosophy

**Intent-driven development** means describing WHAT you want rather than HOW to implement it. You provide requirements and constraints; AI handles implementation details.

### Five Essential Principles

1. **Be Specific** - Vague prompts produce vague results
2. **Provide Context** - AI doesn't know your codebase without you sharing it
3. **Iterate** - Start broad, then refine through conversation
4. **Verify** - Never accept code you don't understand
5. **Stay in Control** - You make architectural decisions, AI assists with implementation

### The Basic Prompt Formula

```
[Context] + [Task] + [Constraints] + [Expected Output]
```

**Example:**
```
I have a React TypeScript app using Material-UI.
Create a login form component with email/password fields.
It should validate inputs and show loading state during submission.
Return the component with proper TypeScript types.
```

### Your First Prompt (Try This Now)

```
I'm learning to use AI for coding.
Explain what a "good prompt" looks like with 3 examples,
comparing poor prompts vs improved versions.
Keep the explanation beginner-friendly.
```

---

## Understanding AI Capabilities

### What AI Does Well

| Task | Why It Works | Example |
|------|--------------|---------|
| Writing boilerplate code | Repetitive patterns are well-documented | "Create a REST API CRUD endpoint" |
| Implementing common patterns | Authentication, validation are standard | "Add JWT authentication" |
| Converting formats | Mechanical transformation | "Convert this callback to async/await" |
| Generating test cases | Test patterns are predictable | "Write unit tests for this function" |
| Explaining unfamiliar code | Pattern recognition | "Explain what this regex does" |
| Finding bugs and edge cases | Systematic analysis | "What edge cases should I test?" |
| Writing documentation | Understands code structure | "Add JSDoc comments to this function" |
| Refactoring repetitive code | Pattern extraction | "Extract common logic into a helper" |

### What AI Struggles With

| Task | Why It's Difficult | What to Do |
|------|-------------------|------------|
| Understanding your business logic | Requires domain knowledge | Explain the business rules explicitly |
| Knowing your codebase architecture | Can only see what you provide | Share relevant file snippets |
| Making subjective decisions | Needs your preferences | State your preferences clearly |
| Understanding implicit requirements | Can't read your mind | Be explicit about all requirements |
| Knowing team conventions | Unless you specify | Reference existing code patterns |
| Real-time information | Training data has cutoff | Verify package versions, API docs |
| Complex multi-file refactoring | Limited context window | Break into smaller tasks |

### Your Role vs AI's Role

```
┌─────────────────────────────────────────────────────────────┐
│                        YOU (Human)                          │
│  • Define requirements        • Make architectural decisions│
│  • Provide business context   • Review and validate output  │
│  • Set constraints            • Ensure code quality         │
│  • Choose between options     • Maintain consistency        │
│  • Understand the "why"       • Test thoroughly             │
└─────────────────────────────────────────────────────────────┘
                              ↕
┌─────────────────────────────────────────────────────────────┐
│                      AI (Assistant)                         │
│  • Generate implementation    • Suggest improvements        │
│  • Write boilerplate          • Explain patterns            │
│  • Create test cases          • Find potential issues       │
│  • Refactor code              • Document code               │
│  • Handle the "how"           • Offer alternatives          │
└─────────────────────────────────────────────────────────────┘
```

---

## Setting Up Your Environment

### IDE Extensions and Tools

#### VS Code
```
Recommended Extensions:
1. GitHub Copilot - AI code completion
2. Continue - Open-source AI assistant
3. Cody - AI coding assistant by Sourcegraph

Setup Steps:
1. Install extension from VS Code marketplace
2. Sign in / configure API key
3. Configure keyboard shortcuts (Cmd/Ctrl + K for inline chat)
4. Set up file exclusions for sensitive files
```

#### JetBrains IDEs (IntelliJ, PyCharm, WebStorm)
```
Recommended Plugins:
1. GitHub Copilot
2. AI Assistant (JetBrains built-in)
3. Tabnine

Setup Steps:
1. Install from Settings → Plugins → Marketplace
2. Configure authentication
3. Set up keybindings in Settings → Keymap
```

#### Terminal/CLI Tools
```
Options:
1. Claude Code (Anthropic CLI)
2. GitHub Copilot CLI
3. Aider (open-source)

Benefits:
- Works with any editor
- Full file system access
- Can run commands and tests
```

### Configuration Best Practices

```yaml
# Recommended settings for any AI tool:

# 1. File Exclusions (don't let AI see these)
exclude:
  - .env
  - .env.*
  - **/secrets/**
  - **/*.pem
  - **/*.key
  - **/credentials.*

# 2. Context Settings
max_context_files: 10
include_related_files: true
respect_gitignore: true

# 3. Suggestion Settings
inline_suggestions: true
suggestion_delay_ms: 300
auto_accept: false  # Always review!
```

### Keyboard Shortcuts to Learn

| Action | VS Code | JetBrains | Purpose |
|--------|---------|-----------|---------|
| Inline suggestion | `Tab` | `Tab` | Accept AI completion |
| Trigger suggestion | `Ctrl+Space` | `Ctrl+Space` | Request completion |
| Open chat | `Cmd/Ctrl+K` | `Cmd/Ctrl+\` | Start conversation |
| Explain code | Select + chat | Select + `Alt+Enter` | Get explanation |
| Fix error | `Cmd/Ctrl+.` | `Alt+Enter` | AI fix suggestion |

---

## Your First AI Coding Session

### Step 1: Start Small

Build confidence with simple, low-risk tasks:

```
"Add a console.log to debug the return value of this function"
"Fix the typo in this error message: 'Unathorized' → 'Unauthorized'"
"Add a comment explaining what this regex does: /^[a-zA-Z0-9+_.-]+@[a-zA-Z0-9.-]+$/"
```

### Step 2: Progress to Medium Tasks

Once comfortable, try tasks requiring more context:

```
"Refactor this callback-based function to use async/await:
[paste function]"

"Add input validation to this form field - email format required:
[paste component]"

"Write unit tests for this helper function using Jest:
[paste function]"
```

### Step 3: Tackle Larger Features

Now you're ready for bigger challenges:

```
"Implement a password reset flow:
- Generate secure token
- Send email with reset link
- Validate token and update password
- Follow our existing auth patterns in src/auth/"
```

### Real Conversation Example

Here's what an actual AI coding conversation looks like:

```
You: I have a React component that fetches user data.
     It's currently causing infinite re-renders.
     Here's the code:

     function UserProfile({ userId }) {
       const [user, setUser] = useState(null);

       useEffect(() => {
         fetch(`/api/users/${userId}`)
           .then(res => res.json())
           .then(data => setUser(data));
       });

       return <div>{user?.name}</div>;
     }

AI:  The issue is that your useEffect has no dependency array,
     so it runs on every render, which triggers a state update,
     causing another render, creating an infinite loop.

     Fix: Add userId to the dependency array:

     useEffect(() => {
       fetch(`/api/users/${userId}`)
         .then(res => res.json())
         .then(data => setUser(data));
     }, [userId]);  // ← Add this

     Now the effect only runs when userId changes.

You: Thanks! What about error handling?

AI:  Good catch! Here's the improved version with error handling
     and loading state:

     function UserProfile({ userId }) {
       const [user, setUser] = useState(null);
       const [loading, setLoading] = useState(true);
       const [error, setError] = useState(null);

       useEffect(() => {
         setLoading(true);
         setError(null);

         fetch(`/api/users/${userId}`)
           .then(res => {
             if (!res.ok) throw new Error('Failed to fetch user');
             return res.json();
           })
           .then(data => setUser(data))
           .catch(err => setError(err.message))
           .finally(() => setLoading(false));
       }, [userId]);

       if (loading) return <div>Loading...</div>;
       if (error) return <div>Error: {error}</div>;
       return <div>{user?.name}</div>;
     }
```

---

## Prompt Fundamentals

### The Four Components of an Effective Prompt

#### 1. Context
Tell AI what it's working with:
```
I'm working on a Node.js Express API (v4.18) with TypeScript.
We use Prisma for database access and Zod for validation.
```

#### 2. Task
State clearly what you want:
```
Create an endpoint to update a user's profile.
```

#### 3. Constraints
Define boundaries and requirements:
```
- Only allow users to update their own profile
- Validate email format and username length (3-30 chars)
- Return 400 for validation errors, 403 for unauthorized
- Follow RESTful conventions
```

#### 4. Expected Output
Describe what you want back:
```
Provide the route handler with proper TypeScript types,
validation schema, and error handling.
```

### Complete Example

**Poor Prompt:**
```
make a login page
```

**Good Prompt:**
```
Context: React 18 application with TypeScript, using React Hook Form
for forms and Tailwind CSS for styling. We have an existing AuthContext
at src/context/AuthContext.tsx.

Task: Create a login page component.

Requirements:
- Email and password fields with validation
- Show inline validation errors
- Loading state during form submission
- Error message display for failed login
- "Remember me" checkbox
- Link to forgot password page
- Redirect to /dashboard on success

Constraints:
- Use our existing AuthContext for the login function
- Follow accessibility best practices (labels, ARIA)
- Mobile-responsive design

Output: The LoginPage component with all necessary imports.
```

### Prompt Templates for Common Tasks

#### Debugging
```
Error: [PASTE ERROR MESSAGE]
File: [FILENAME:LINE_NUMBER]
Occurs when: [DESCRIBE SCENARIO]
Expected behavior: [WHAT SHOULD HAPPEN]
Actual behavior: [WHAT HAPPENS INSTEAD]

Relevant code:
[PASTE CODE]

What's causing this and how do I fix it?
```

#### Adding a Feature
```
I want to add [FEATURE] to [COMPONENT/MODULE].

Current implementation:
[PASTE EXISTING CODE]

New requirements:
- [REQUIREMENT 1]
- [REQUIREMENT 2]

Constraints:
- [CONSTRAINT 1]
- [CONSTRAINT 2]

Show me the implementation.
```

#### Refactoring
```
This code works but needs improvement:
[PASTE CODE]

Problems:
- [ISSUE 1]
- [ISSUE 2]

Refactor to:
- [GOAL 1]
- [GOAL 2]

Maintain backward compatibility with existing callers.
```

#### Code Review Request
```
Review this code for:
- Security vulnerabilities
- Performance issues
- Edge cases not handled
- Best practice violations

[PASTE CODE]

For each issue found, explain the risk and provide a fix.
```

#### Learning/Explanation
```
Explain [CONCEPT/CODE] as if teaching a junior developer.

Include:
- What it does
- Why it's used
- Common use cases
- Common mistakes to avoid
- A simple example
```

---

## Context Management

### What Context to Provide

**Always Include:**
- Language and framework versions
- Relevant file paths and names
- Related function/class names
- Error messages (full stack traces)
- Current behavior vs expected behavior

**Include When Relevant:**
- Database schema or types
- API response formats
- Existing patterns in your codebase
- Dependencies and their versions
- Environment (browser, Node.js, etc.)

### How to Reference Code

**By File Path:**
```
In src/services/payment.ts, the processPayment function...
```

**With Line Numbers:**
```
The error occurs at src/api/users.ts:45 in the validateUser function.
```

**With Code Snippet:**
```
This function in our codebase:

// src/utils/format.ts
export function formatCurrency(amount: number): string {
  return `$${amount.toFixed(2)}`;
}

How do I add support for different currencies?
```

### Managing Long Conversations

#### Signs You Need to Start Fresh
- AI responses become inconsistent with earlier decisions
- AI "forgets" context from earlier in conversation
- Responses reference code that doesn't exist
- Quality of suggestions decreases
- AI starts repeating itself

#### How to Preserve Context
```
Before continuing, let me summarize our progress:
- We decided to use Redis for caching
- The User model is at src/models/User.ts
- We're following the repository pattern from src/repos/

Now, let's implement the caching layer...
```

#### When to Start Fresh vs Continue
| Start Fresh | Continue |
|-------------|----------|
| New unrelated task | Follow-up on same feature |
| AI seems confused | Iterating on a solution |
| Major context shift | Refining implementation |
| Different part of codebase | Debugging same issue |
| Long conversation (50+ messages) | Short focused exchange |

---

## Reading AI Responses

### Understanding Response Structure

AI responses typically follow patterns. Learn to recognize them:

**Code Explanation Pattern:**
```
AI provides:
1. Brief description of what the code does
2. The code itself
3. Explanation of key parts
4. Potential issues or alternatives
```

**Problem-Solving Pattern:**
```
AI provides:
1. Analysis of the problem
2. Root cause identification
3. Solution with code
4. Explanation of why this fixes it
```

### Red Flags in AI Responses

Watch for these warning signs:

| Red Flag | What It Looks Like | What To Do |
|----------|-------------------|------------|
| Hallucinated packages | `import { magic } from 'super-helper'` | Verify package exists on npm/pypi |
| Deprecated APIs | `componentWillMount()` in React | Ask: "Is this current for [version]?" |
| Over-confidence | "This will definitely work" | Test it anyway |
| Vague explanations | "This handles the edge cases" | Ask: "Which edge cases specifically?" |
| Inconsistency | Different approach than earlier | Point it out, ask for clarification |

### Questions to Ask AI for Clarification

```
"Can you explain why you used [PATTERN] instead of [ALTERNATIVE]?"
"What happens if [EDGE CASE] occurs?"
"Is there a simpler way to achieve this?"
"What are the trade-offs of this approach?"
"Is this approach current for [FRAMEWORK] version [X]?"
"What could go wrong with this implementation?"
```

---

## Common Mistakes to Avoid

### 1. Vague Requests

**Don't:**
```
fix this code
make it better
optimize this
```

**Do:**
```
Fix the null pointer exception when user.address is undefined
Improve readability by extracting the validation logic into a separate function
Optimize this query to avoid the N+1 problem by using a JOIN
```

### 2. Missing Context

**Don't:**
```
How do I add authentication?
```

**Do:**
```
How do I add JWT authentication to my Express.js API?
I'm using Prisma with PostgreSQL, and I have a User model
with email and hashedPassword fields at prisma/schema.prisma.
```

### 3. Accepting Without Understanding

**Don't:**
- Copy-paste AI code without reading it
- Skip testing because "AI wrote it"
- Ignore code you don't understand

**Do:**
- Read every line before using
- Ask AI to explain unfamiliar patterns
- Test thoroughly, especially edge cases
- Understand the security implications

### 4. Over-Engineering Requests

**Don't:**
```
Create a highly scalable, microservices-based, event-driven
architecture with CQRS pattern for a todo list app
```

**Do:**
```
Create a simple todo list API with:
- Add, edit, delete, list todos
- RESTful endpoints
- SQLite for storage
- This is a prototype, keep it simple
```

### 5. Not Verifying AI Claims

**AI might suggest:**
```javascript
import { validateEmail } from 'super-validator';
```

**You should verify:**
- Does this package actually exist?
- Is it maintained and secure?
- Is there a more standard solution?

### 6. Using Different Patterns Than Your Codebase

**Don't:**
Accept AI code that uses different patterns than your existing code

**Do:**
```
Implement this following the pattern we use in src/services/UserService.ts
```

---

## Verification Checklist

### Before Using AI-Generated Code

```
□ Can I explain what every line does?
□ Have I tested the happy path?
□ Have I tested edge cases?
□ Have I tested error conditions?
□ Does it follow our coding standards?
□ Does it match existing patterns in our codebase?
□ Are there security implications I need to consider?
□ Is the error handling appropriate?
□ Would I approve this in a code review?
□ Have I checked that imports/packages exist?
```

### Quick Verification Questions

Ask yourself:
1. **What does this code do?** (If you can't explain it, don't use it)
2. **What could go wrong?** (Think about failures)
3. **What are the inputs and outputs?** (Trace the data flow)
4. **Does this match our patterns?** (Consistency matters)

---

## When NOT to Use AI

### Cases Where Human Implementation is Better

- **Learning fundamentals** - Writing code yourself builds understanding
- **Security-critical cryptography** - Use vetted libraries, don't generate
- **Regulatory compliance code** - Requires domain expertise and review
- **Performance-critical hot paths** - Measure first, then optimize deliberately
- **When you don't understand the problem** - AI can't solve unclear problems

### Cases Requiring Extra Caution

- Authentication and authorization logic
- Payment processing
- Data encryption/decryption
- Input sanitization for security
- Database migrations on production data

For these cases: Use AI for initial drafts, but have security review before deployment.

---

## Troubleshooting Common Problems

### Problem: AI Gives Generic/Unhelpful Responses

**Symptoms:** Vague answers, boilerplate code, doesn't address your specific situation

**Solutions:**
```
1. Add more context:
   - What framework/version?
   - What have you already tried?
   - What specific outcome do you need?

2. Ask follow-up questions:
   "This is too generic. Given our specific use case of [X],
   how would you modify this?"

3. Provide an example:
   "Here's a similar pattern we use: [CODE]
   Adapt this approach for my new feature."
```

### Problem: AI Suggests Code That Doesn't Work

**Symptoms:** Syntax errors, undefined imports, deprecated APIs

**Solutions:**
```
1. Verify the error:
   "This code gives error: [ERROR]. How do I fix it?"

2. Specify versions:
   "Using React 18 and TypeScript 5.0"

3. Ask for alternatives:
   "This import doesn't exist. What's the correct package/method?"
```

### Problem: AI Forgets Earlier Context

**Symptoms:** Contradicts previous answers, suggests different patterns

**Solutions:**
```
1. Summarize before continuing:
   "To recap: we're using X approach with Y pattern..."

2. Start fresh with consolidated context:
   New conversation with all key decisions stated upfront

3. Reference explicitly:
   "Continuing from the UserService we discussed, now add..."
```

### Problem: AI Over-Complicates Simple Tasks

**Symptoms:** 100 lines when 10 would do, unnecessary abstractions

**Solutions:**
```
1. Request simplicity:
   "Show me the simplest solution that works."

2. Set constraints:
   "Keep this under 20 lines. No external dependencies."

3. Ask why:
   "Why is this complexity necessary? Can we simplify?"
```

### Problem: AI Suggests Insecure Code

**Symptoms:** SQL string concatenation, no input validation, hardcoded secrets

**Solutions:**
```
1. Ask for security review:
   "Review this for security vulnerabilities"

2. Specify security requirements:
   "Use parameterized queries. Validate all inputs."

3. Request explanation:
   "Explain the security implications of this approach"
```

---

## Practice Exercises

### Exercise 1: Basic Prompting (15 minutes)

**Task:** Add input validation to a form

**Starting code:**
```javascript
function handleSubmit(formData) {
  saveUser(formData.name, formData.email, formData.age);
}
```

**Your challenge:**
1. Write a prompt asking AI to add validation
2. Include context about what validation you need
3. Review the response critically
4. Identify any issues with the suggested code

**Validation rules needed:**
- Name: required, 2-50 characters
- Email: required, valid format
- Age: optional, must be 0-150 if provided

### Exercise 2: Debugging with AI (20 minutes)

**Task:** Find the bug in this code

```javascript
async function getUserPosts(userId) {
  const user = await db.users.find(userId);
  const posts = await db.posts.findMany({ authorId: user.id });
  return posts.map(post => ({
    ...post,
    authorName: user.name
  }));
}

// Error: Cannot read property 'id' of null
```

**Your challenge:**
1. Write a debugging prompt following the template
2. Include the error message and context
3. Ask AI to explain the bug AND suggest a fix
4. Evaluate if the fix handles all edge cases

### Exercise 3: Code Review Practice (15 minutes)

**Task:** Ask AI to review this code

```javascript
app.post('/login', async (req, res) => {
  const user = await User.findOne({
    email: req.body.email,
    password: req.body.password
  });

  if (user) {
    const token = jwt.sign({ userId: user.id }, 'secret123');
    res.json({ token });
  } else {
    res.status(401).json({ error: 'Invalid credentials' });
  }
});
```

**Your challenge:**
1. Write a prompt asking for security review
2. See how many issues AI identifies
3. Verify the issues are real
4. Ask for fixed code

**Hint:** There are at least 4 security issues.

### Exercise 4: Refactoring (25 minutes)

**Task:** Refactor this repetitive code

```javascript
function formatUserForDisplay(user) {
  return {
    name: user.name || 'Unknown',
    email: user.email || 'No email',
    phone: user.phone || 'No phone',
    address: user.address || 'No address',
    company: user.company || 'No company'
  };
}

function formatProductForDisplay(product) {
  return {
    name: product.name || 'Unknown',
    price: product.price || 'No price',
    description: product.description || 'No description',
    category: product.category || 'Uncategorized',
    brand: product.brand || 'No brand'
  };
}
```

**Your challenge:**
1. Ask AI to identify the pattern
2. Request a reusable solution
3. Evaluate if the refactored code is actually better
4. Consider trade-offs (readability vs DRY)

---

## Glossary

| Term | Definition |
|------|------------|
| **Prompt** | The text you send to AI describing what you want |
| **Context** | Background information that helps AI understand your situation |
| **Hallucination** | When AI confidently provides incorrect information |
| **Token** | A unit of text (roughly 4 characters) that AI processes |
| **Context window** | Maximum amount of text AI can consider at once |
| **Completion** | AI's response to your prompt |
| **Few-shot prompting** | Providing examples before your actual request |
| **Zero-shot prompting** | Asking directly without examples |
| **Chain of thought** | Asking AI to explain its reasoning step by step |
| **Agentic AI** | AI that can take actions (run code, edit files, etc.) |
| **Copilot** | AI that suggests code as you type |
| **RAG** | Retrieval-Augmented Generation - AI that can search your codebase |

---

## Next Steps

### Build Your Prompt Library

Start saving prompts that work well for you:
- Create a document with templates for common tasks
- Note which context details produce better results
- Track patterns that work for your specific stack

### Daily Practice

```
Week 1: Use AI for one task per day
Week 2: Use AI for debugging and explaining code
Week 3: Use AI for writing tests
Week 4: Use AI for refactoring
```

---

## Quick Reference Card

### Prompt Formula
```
[Context] + [Task] + [Constraints] + [Expected Output]
```

### Essential Context
- Language/framework version
- File paths involved
- Current vs expected behavior
- Relevant existing patterns

### Red Flags to Watch For
- Code you don't understand
- Packages that don't exist
- Patterns different from your codebase
- Missing error handling
- Security-sensitive operations

### Questions to Always Ask
- "What happens if this fails?"
- "Are there edge cases I should test?"
- "Can you explain this approach?"
- "Is there a simpler way?"

---

## Related Guides

- **[Planning Guide](./AI-DEVELOPMENT-PLANNING-GUIDE.md)** — Requirements, project planning, documentation
- **[Advanced Guide](./AI-CODING-ADVANCED-GUIDE.md)** — Workflows, language-specific tips, optimization techniques
- **[Agent Guide](./AI-CODING-AGENT-GUIDE.md)** — AI agent workflows, autonomous coding, safety guardrails
- **[Security Guide](./AI-CODING-SECURITY-GUIDE.md)** — Privacy, sensitive data, compliance
- **[Team Guide](./AI-CODING-TEAM-GUIDE.md)** — Collaboration, code review, team standards
