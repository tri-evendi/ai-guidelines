# AI-Assisted Coding: Security Guide

Best practices for privacy, security, and compliance when using AI coding assistants.

## Table of Contents

- [Security Principles](#security-principles)
- [Sensitive Data Handling](#sensitive-data-handling)
- [Data Sanitization](#data-sanitization)
- [AI Tool Security](#ai-tool-security)
- [Secure Code Generation](#secure-code-generation)
- [Threat Modeling with AI](#threat-modeling-with-ai)
- [Supply Chain Security](#supply-chain-security)
- [Compliance Considerations](#compliance-considerations)
- [Security Automation](#security-automation)
- [Code Ownership and Licensing](#code-ownership-and-licensing)
- [Incident Response](#incident-response)
- [Real-World Security Scenarios](#real-world-security-scenarios)
- [Security Checklist](#security-checklist)
- [Quick Reference](#quick-reference)

---

## Security Principles

### The Three Rules

1. **Never share secrets** - API keys, passwords, tokens stay out of AI conversations
2. **Sanitize all data** - Replace real data with realistic fake data
3. **Verify security-sensitive code** - Extra review for auth, crypto, and data handling

### Trust Model

```
┌─────────────────────────────────────────────────────────────┐
│                    WHAT YOU SHARE WITH AI                    │
├─────────────────────────────────────────────────────────────┤
│  SAFE                          │  REQUIRES CAUTION           │
│  ─────                         │  ────────────────           │
│  • Code structure              │  • Error logs (sanitize)    │
│  • Algorithm logic             │  • Database schemas         │
│  • Open-source code            │  • API structures           │
│  • Generic patterns            │  • Business logic           │
│  • Public documentation        │  • Internal architecture    │
├─────────────────────────────────────────────────────────────┤
│                         NEVER SHARE                          │
│  ──────────────────────────────────────────────────────────  │
│  • API keys, passwords, secrets    • Customer PII            │
│  • Authentication tokens           • Production data         │
│  • Database credentials            • Proprietary algorithms  │
│  • Private keys / certificates     • Trade secrets           │
│  • Session tokens                  • Internal URLs/IPs       │
│  • Encryption keys                 • Security configurations │
└─────────────────────────────────────────────────────────────┘
```

### Defense in Depth

Apply multiple layers of protection:

```
Layer 1: Prevention
├── File exclusions (.env, secrets/)
├── Pre-commit hooks to detect secrets
└── Developer training

Layer 2: Detection
├── Audit logging of AI interactions
├── Secret scanning in prompts
└── Anomaly detection

Layer 3: Response
├── Incident response procedures
├── Credential rotation capability
└── Communication plans
```

---

## Sensitive Data Handling

### What to Never Share

#### Credentials and Secrets
```javascript
// NEVER share real credentials

// DON'T:
const apiKey = "sk_live_abc123xyz789";
const dbPassword = "production_password_123";
const jwtSecret = "my-super-secret-key";

// DO:
const apiKey = process.env.API_KEY;  // Reference only
const dbPassword = process.env.DB_PASSWORD;
const jwtSecret = process.env.JWT_SECRET;
```

#### Personal Identifiable Information (PII)
```javascript
// NEVER share real customer data

// DON'T:
const user = {
  email: "john.doe@company.com",
  phone: "+1-555-123-4567",
  ssn: "123-45-6789",
  address: "123 Main St, Springfield, USA"
};

// DO:
const user = {
  email: "user@example.com",
  phone: "+1-555-000-0000",
  ssn: "XXX-XX-XXXX",
  address: "123 Example St, City, ST 00000"
};
```

#### Internal Infrastructure
```javascript
// NEVER share internal URLs or IPs

// DON'T:
const dbHost = "prod-db-01.internal.company.com";
const apiUrl = "https://api.internal.company.com/v2";
const serverIp = "10.0.1.45";

// DO:
const dbHost = "database.internal";
const apiUrl = "https://api.example.com/v2";
const serverIp = "10.0.0.1";  // Generic RFC 1918 address
```

### Recognizing Sensitive Data

**Automated Detection Patterns:**

| Pattern | Example | Risk Level |
|---------|---------|------------|
| `sk_live_`, `sk_test_` | Stripe API keys | Critical |
| `AKIA`, `ASIA` prefix | AWS access keys | Critical |
| `ghp_`, `gho_` prefix | GitHub tokens | High |
| `xox[baprs]-` | Slack tokens | High |
| `-----BEGIN.*KEY-----` | Private keys | Critical |
| `Bearer [a-zA-Z0-9-._~+/]+=*` | JWT/OAuth tokens | Critical |
| Email patterns | john@company.com | Medium |
| Phone patterns | +1-555-123-4567 | Medium |
| SSN patterns | 123-45-6789 | Critical |
| Credit card patterns | 4111-1111-1111-1111 | Critical |
| IP addresses (internal) | 192.168.x.x, 10.x.x.x | Medium |

### Data Classification Framework

| Level | Description | AI Sharing | Examples |
|-------|-------------|------------|----------|
| **Public** | Already publicly available | Yes | Open-source code, public docs |
| **Internal** | Not public but not sensitive | With caution | Architecture docs, non-secret configs |
| **Confidential** | Business-sensitive | Sanitize first | Customer data, business logic |
| **Restricted** | Critical/regulated | Never | Credentials, PII, PHI, financial data |

---

## Data Sanitization

### Sanitization Techniques

#### For Error Logs
```
BEFORE:
Error: Connection failed for user john.smith@company.com
at 192.168.1.45:5432 with password authentication

AFTER:
Error: Connection failed for user [USER_EMAIL]
at [DATABASE_HOST] with password authentication
```

#### For Database Queries
```sql
-- BEFORE:
SELECT * FROM users WHERE api_key = 'sk_live_abc123xyz789';

-- AFTER:
SELECT * FROM users WHERE api_key = '[REDACTED]';
```

#### For Configuration Files
```yaml
# BEFORE:
database:
  host: prod-db-01.internal.company.com
  password: supersecret123

# AFTER:
database:
  host: database.example.com
  password: ${DB_PASSWORD}  # Environment variable reference
```

#### For API Responses
```json
// BEFORE:
{
  "user": {
    "id": 12345,
    "email": "real.customer@gmail.com",
    "credit_card": "4532-1234-5678-9012"
  }
}

// AFTER:
{
  "user": {
    "id": 12345,
    "email": "user@example.com",
    "credit_card": "XXXX-XXXX-XXXX-9012"
  }
}
```

### Automated Sanitization Script

```python
# sanitize_for_ai.py
import re

PATTERNS = {
    'email': (r'[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}', 'user@example.com'),
    'api_key': (r'sk_(live|test)_[a-zA-Z0-9]+', 'sk_test_xxxxxxxxxxxx'),
    'aws_key': (r'AKIA[A-Z0-9]{16}', 'AKIAXXXXXXXXXXXXXXXX'),
    'phone': (r'\+?1?[-.\s]?\(?[0-9]{3}\)?[-.\s]?[0-9]{3}[-.\s]?[0-9]{4}', '+1-555-000-0000'),
    'ip_internal': (r'(192\.168\.[0-9]+\.[0-9]+|10\.[0-9]+\.[0-9]+\.[0-9]+)', '10.0.0.1'),
    'ssn': (r'[0-9]{3}-[0-9]{2}-[0-9]{4}', 'XXX-XX-XXXX'),
}

def sanitize(text):
    for name, (pattern, replacement) in PATTERNS.items():
        text = re.sub(pattern, replacement, text)
    return text
```

### Creating Realistic Fake Data

**Use Consistent Fake Data:**
```javascript
// Create a sanitization mapping you use consistently:
const SANITIZED = {
  email: "user@example.com",
  phone: "+1-555-000-0000",
  name: "Jane Doe",
  company: "Acme Corp",
  address: "123 Main St, Anytown, ST 00000",
  ip: "192.0.2.1",  // TEST-NET-1, reserved for documentation
  domain: "example.com",  // Reserved for examples
  apiKey: "sk_test_xxxxxxxxxxxx"
};
```

**Reserved Domains/IPs for Examples:**
- `example.com`, `example.org`, `example.net` - Reserved for documentation
- `192.0.2.0/24` (TEST-NET-1) - Reserved for documentation
- `198.51.100.0/24` (TEST-NET-2) - Reserved for documentation
- `203.0.113.0/24` (TEST-NET-3) - Reserved for documentation

---

## AI Tool Security

### Evaluating AI Coding Tools

**Security Evaluation Checklist:**

```markdown
## AI Tool Security Assessment

### Data Handling
□ Where is data processed? (geography, jurisdiction)
□ Is data encrypted in transit? (TLS 1.3?)
□ Is data encrypted at rest?
□ What is the data retention policy?
□ Is data used for model training? (can you opt out?)
□ Can you request data deletion?

### Access Controls
□ SSO/SAML support?
□ Can you control which files AI can access?
□ Are there audit logs of AI interactions?
□ Role-based access controls?
□ IP allowlisting available?

### Compliance & Certifications
□ SOC 2 Type II certified?
□ ISO 27001 certified?
□ GDPR compliant?
□ HIPAA eligible? (if needed)
□ FedRAMP authorized? (if needed)
□ DPA (Data Processing Agreement) available?

### Incident Response
□ What's the notification process for breaches?
□ SLA for security incident response?
□ Published security contact/process?
```

### Tool Configuration Best Practices

```yaml
# Recommended security settings for AI tools:

# 1. File Exclusions (gitignore-style)
exclude:
  - "**/.env"
  - "**/.env.*"
  - "**/secrets/**"
  - "**/*.pem"
  - "**/*.key"
  - "**/*.p12"
  - "**/credentials.*"
  - "**/config/production.*"
  - "**/.aws/**"
  - "**/.ssh/**"

# 2. Project-Level Settings
settings:
  telemetry: false  # If privacy is a concern
  auto_complete_sensitive_files: false
  require_approval_for_changes: true
  log_interactions: true  # For audit

# 3. Network Controls
network:
  proxy: "http://security-proxy:8080"  # If required
  allowed_domains:
    - "api.anthropic.com"
    - "api.openai.com"
```

### Self-Hosted vs Cloud Options

| Factor | Cloud AI | Self-Hosted AI |
|--------|----------|----------------|
| Data privacy | Data leaves your network | Data stays on-premise |
| Compliance | Depends on vendor | Full control |
| Setup complexity | Minimal | Significant |
| Cost | Subscription-based | Infrastructure + maintenance |
| Model quality | Latest models | May lag behind |
| Suitable for | General development | Sensitive codebases |

**When to Consider Self-Hosted:**
- Healthcare (HIPAA requirements)
- Finance (PCI-DSS, SOX)
- Government (FedRAMP, ITAR)
- Defense contractors (CMMC)
- Highly proprietary codebases
- Air-gapped environments

---

## Secure Code Generation

### Security Review Requirements

**AI-generated code in these areas requires extra review:**

| Category | Concerns | Review Focus |
|----------|----------|--------------|
| Authentication | Session management, token handling | OWASP ASVS |
| Authorization | Access control, permission checks | Principle of least privilege |
| Input validation | Injection attacks, XSS | Allow-list validation |
| Cryptography | Algorithm choice, key management | Use standard libraries only |
| File operations | Path traversal, permissions | Sandbox, validate paths |
| Database queries | SQL injection, data exposure | Parameterized queries |
| API endpoints | Rate limiting, authentication | Security headers |
| Logging | Sensitive data exposure | Data minimization |
| Deserialization | Remote code execution | Avoid untrusted data |
| File uploads | Malware, path traversal | Type validation, scanning |

### Common Security Issues in AI-Generated Code

#### 1. SQL Injection
```javascript
// AI might generate (VULNERABLE):
const query = `SELECT * FROM users WHERE id = ${userId}`;

// Should be (SAFE):
const query = 'SELECT * FROM users WHERE id = $1';
const result = await db.query(query, [userId]);
```

#### 2. XSS Vulnerabilities
```javascript
// AI might generate (VULNERABLE):
element.innerHTML = userInput;

// Should be (SAFE):
element.textContent = userInput;
// Or use a proper sanitization library like DOMPurify
```

#### 3. Insecure Randomness
```javascript
// AI might generate (VULNERABLE):
const token = Math.random().toString(36);

// Should be (SAFE):
const token = crypto.randomBytes(32).toString('hex');
```

#### 4. Hardcoded Secrets
```javascript
// AI might generate (VULNERABLE):
const apiKey = "sk_live_abc123";

// Should be (SAFE):
const apiKey = process.env.API_KEY;
if (!apiKey) throw new Error('API_KEY not configured');
```

#### 5. Missing Input Validation
```javascript
// AI might generate (VULNERABLE):
app.post('/user', (req, res) => {
  db.insert(req.body);  // Direct insertion
});

// Should be (SAFE):
app.post('/user', (req, res) => {
  const { error, value } = userSchema.validate(req.body);
  if (error) return res.status(400).json({ error: error.message });
  db.insert(value);
});
```

#### 6. Path Traversal
```javascript
// AI might generate (VULNERABLE):
const filePath = `uploads/${req.params.filename}`;
fs.readFile(filePath, callback);

// Should be (SAFE):
const filename = path.basename(req.params.filename);  // Remove path components
const filePath = path.join(UPLOAD_DIR, filename);
if (!filePath.startsWith(UPLOAD_DIR)) {
  return res.status(403).send('Forbidden');
}
```

### Security Prompt Templates

**For Authentication Code:**
```
Implement user authentication with these security requirements:
- Password hashing using bcrypt (cost factor 12+)
- JWT tokens with appropriate expiration (15 min access, 7 day refresh)
- Secure session management (HttpOnly, Secure, SameSite cookies)
- Protection against timing attacks in password comparison
- Rate limiting on login attempts (5 attempts per 15 minutes)
- Account lockout after 10 failed attempts

Follow OWASP Authentication Cheat Sheet guidelines.
Explain any security decisions made.
```

**For API Endpoints:**
```
Create this API endpoint with security best practices:
- Input validation using [Zod/Joi/class-validator]
- SQL injection prevention (parameterized queries only)
- Authentication required (verify JWT)
- Authorization check for resource ownership
- Rate limiting (100 requests per minute per user)
- Security headers (CORS, CSP, X-Frame-Options, etc.)
- Audit logging (without sensitive data)
- Error messages that don't leak internal details

[ENDPOINT SPECIFICATION]
```

**For Security Review:**
```
Review this code for security vulnerabilities:

Check specifically for:
- Injection attacks (SQL, NoSQL, Command, XSS, LDAP)
- Broken authentication/authorization
- Sensitive data exposure
- CSRF vulnerabilities
- Insecure deserialization
- Using components with known vulnerabilities
- Missing input validation
- Cryptographic weaknesses
- Logging of sensitive data
- Race conditions

For each issue found:
1. Explain the vulnerability
2. Show how it could be exploited
3. Provide the secure fix
4. Rate severity (Critical/High/Medium/Low)

[CODE]
```

---

## Threat Modeling with AI

### Using AI for Threat Analysis

```
Help me threat model this feature:

Feature: User file upload and sharing

Components:
- Web frontend (React)
- API server (Node.js)
- File storage (S3)
- Database (PostgreSQL)
- CDN for file delivery

User flow:
1. User uploads file via web interface
2. API validates and stores file
3. User can share file with others via link
4. Recipients can download via CDN

Using STRIDE methodology, identify:
1. Spoofing threats
2. Tampering threats
3. Repudiation threats
4. Information disclosure threats
5. Denial of service threats
6. Elevation of privilege threats

For each threat:
- Describe the attack scenario
- Rate likelihood and impact
- Suggest mitigations
```

### Attack Surface Analysis

```
Analyze the attack surface for this API:

Endpoints:
[LIST ENDPOINTS]

For each endpoint, identify:
1. Authentication requirements
2. Input vectors (parameters, headers, body)
3. Potential attack types
4. Current protections
5. Recommended additional protections
```

---

## Supply Chain Security

### Dependency Security

```
Review these dependencies for security concerns:

package.json:
[PASTE DEPENDENCIES]

Check:
1. Are any packages deprecated or unmaintained?
2. Known vulnerabilities (CVE lookup)
3. Suspicious packages (typosquatting, etc.)
4. Packages with excessive permissions
5. Alternatives for high-risk dependencies
```

### Verifying AI-Suggested Packages

Before using any package AI suggests:

```
1. Verify it exists:
   npm view [package-name]

2. Check popularity/maintenance:
   - Weekly downloads
   - Last publish date
   - Open issues count
   - GitHub stars

3. Security check:
   npm audit [package-name]

4. Review on Snyk or Socket.dev

5. Check for typosquatting:
   - Similar names to popular packages?
   - Recently created?
   - Unusual publisher?
```

### Lockfile Best Practices

```
Always commit lockfiles:
- package-lock.json (npm)
- yarn.lock (Yarn)
- pnpm-lock.yaml (pnpm)
- Gemfile.lock (Ruby)
- poetry.lock (Python)
- go.sum (Go)

Enable lockfile-only installs in CI:
npm ci  # Not npm install
```

---

## Compliance Considerations

### Regulatory Requirements

#### GDPR (General Data Protection Regulation)
```
When using AI tools in EU context:
□ Understand where data is processed (geography)
□ Review vendor's DPA (Data Processing Agreement)
□ Ensure data minimization (only share what's needed)
□ Consider right to deletion implications
□ Document AI tool usage in processing records
□ Conduct DPIA if processing sensitive data
```

#### HIPAA (Healthcare)
```
For healthcare code:
□ Use self-hosted or HIPAA-compliant AI tools only
□ Never share PHI (Protected Health Information) with AI
□ Document AI assistance in development records
□ Review BAA (Business Associate Agreement) with AI tool vendors
□ Extra security review for all AI-generated code
□ Encrypt all PHI at rest and in transit
```

#### PCI-DSS (Payment Card)
```
For payment-related code:
□ Never share cardholder data with AI
□ Use AI only for non-CDE (Cardholder Data Environment) functions
□ Document AI tool usage for audit
□ Security review all payment-related AI code
□ Verify AI tools don't log cardholder data
□ Maintain PCI-DSS scope documentation
```

#### SOC 2
```
For SOC 2 compliance:
□ Document AI tool vetting process
□ Include AI tools in vendor management program
□ Log AI interactions for audit trail
□ Review AI tool access controls
□ Include AI in security awareness training
□ Monitor AI usage for anomalies
```

#### ISO 27001
```
For ISO 27001 compliance:
□ Include AI tools in asset inventory
□ Assess AI tools in risk assessment
□ Document AI usage in ISMS policies
□ Include AI in business continuity planning
□ Monitor AI tool compliance
□ Regular review of AI tool security
```

#### NIST Cybersecurity Framework
```
Alignment with NIST CSF:

IDENTIFY:
□ Inventory AI tools in use
□ Assess data flows to AI services
□ Risk assessment for AI usage

PROTECT:
□ Access controls for AI tools
□ Data security in transit
□ Security awareness training

DETECT:
□ Monitor AI tool usage
□ Anomaly detection in AI interactions
□ Audit logging

RESPOND:
□ Incident response procedures
□ Communication plans
□ Mitigation strategies

RECOVER:
□ Recovery planning
□ Lessons learned process
```

### Documentation Requirements

**Maintain Records Of:**
- Which AI tools are approved for use
- What types of code AI can assist with
- Security review requirements for AI code
- Training provided to developers
- Incidents involving AI-generated code
- Data shared with AI tools (categories, not content)

---

## Security Automation

### Pre-commit Hooks for Secret Detection

```yaml
# .pre-commit-config.yaml
repos:
  - repo: https://github.com/gitleaks/gitleaks
    rev: v8.18.0
    hooks:
      - id: gitleaks

  - repo: https://github.com/Yelp/detect-secrets
    rev: v1.4.0
    hooks:
      - id: detect-secrets
        args: ['--baseline', '.secrets.baseline']
```

### CI/CD Security Scanning

```yaml
# .github/workflows/security.yml
name: Security Scan

on: [push, pull_request]

jobs:
  security:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - name: Run Gitleaks
        uses: gitleaks/gitleaks-action@v2

      - name: Run Trivy
        uses: aquasecurity/trivy-action@master
        with:
          scan-type: 'fs'
          severity: 'CRITICAL,HIGH'

      - name: Run Semgrep
        uses: returntocorp/semgrep-action@v1
        with:
          config: p/security-audit
```

### SAST Integration

```
Integrate static analysis for AI-generated code:

Tools to consider:
- Semgrep (multi-language, custom rules)
- SonarQube (comprehensive analysis)
- CodeQL (GitHub's analysis engine)
- Bandit (Python security)
- ESLint security plugins (JavaScript)
- Brakeman (Ruby on Rails)
- gosec (Go)
```

---

## Code Ownership and Licensing

### Ownership Questions

**Key Considerations:**
1. Who owns AI-generated code?
2. What license applies to AI outputs?
3. Could AI output contain copyrighted code?
4. What are your company's policies?

### Best Practices

```
1. Review your AI tool's Terms of Service
   - Understand who owns generated code
   - Check for usage restrictions

2. Company Policy Alignment
   - Follow your organization's AI guidelines
   - Get approval for new AI tools

3. Attribution
   - Consider noting AI assistance in commits
   - Example: "Co-authored-by: AI Assistant"

4. License Verification
   - AI might reproduce licensed code
   - Verify novel code doesn't match existing projects
   - Be cautious with distinctive code patterns

5. Proprietary Code Protection
   - Don't share proprietary algorithms with AI
   - Keep trade secrets out of AI conversations
```

### Commit Message Guidance

**When Significant AI Assistance Used:**
```
feat: Add user authentication system

Implements JWT-based authentication with refresh tokens.

AI assistance used for:
- Initial boilerplate generation
- Test case creation

Human-written:
- Security decisions
- Business logic validation
- Final review and modifications

Co-authored-by: AI Assistant
```

---

## Incident Response

### If Sensitive Data Was Shared

**Immediate Steps:**

```
1. STOP sharing additional information

2. DOCUMENT what was shared:
   - What type of data? (credentials, PII, etc.)
   - Which AI tool?
   - When did it happen?
   - What was the full content?
   - Who was involved?

3. ASSESS the risk:
   - Was it PII? → Notify privacy team
   - Was it credentials? → Rotate immediately
   - Was it proprietary? → Assess business impact

4. ROTATE any exposed credentials:
   - API keys (generate new, revoke old)
   - Passwords (force reset)
   - Tokens (invalidate sessions)
   - Certificates (reissue)

5. NOTIFY appropriate parties:
   - Security team (immediately)
   - Privacy officer (if PII)
   - Management (if significant)
   - Legal (if customer data or contractual implications)
   - Affected users (if required by regulation)

6. REVIEW AI tool's data handling:
   - Can data be deleted?
   - What's the retention period?
   - Was data used for training?
   - Request deletion if possible

7. DOCUMENT the incident:
   - Root cause
   - Actions taken
   - Timeline
   - Prevention measures
```

### If AI-Generated Code Causes Security Issue

```
1. CONTAIN the issue
   - Patch, rollback, or disable affected code
   - Block attack vectors if actively exploited

2. ASSESS impact:
   - What vulnerability existed?
   - Was it exploited?
   - What data was at risk?
   - How long was it exposed?

3. FIX and verify:
   - Apply proper fix
   - Security review the fix
   - Test thoroughly
   - Deploy safely

4. ROOT CAUSE analysis:
   - Why wasn't this caught in review?
   - What process improvement is needed?
   - Was AI guidance inadequate?

5. UPDATE practices:
   - Add to security review checklist
   - Consider additional training
   - Update AI usage guidelines
   - Improve automated scanning
```

---

## Real-World Security Scenarios

### Scenario 1: Accidental Secret Exposure

**What happened:**
Developer copied production .env file into AI chat to debug configuration issue.

**Secrets exposed:**
- Database credentials
- API keys for 3 third-party services
- JWT signing secret

**Response:**
1. Immediately rotated all exposed credentials
2. Reviewed AI tool's data policy (data deleted after 30 days)
3. Audited for any unauthorized access
4. Implemented pre-commit hooks
5. Updated developer training

**Prevention:**
```bash
# Add pre-commit hook
#!/bin/bash
if git diff --cached --name-only | grep -E '\.env|secrets'; then
  echo "ERROR: Attempting to commit sensitive files"
  exit 1
fi
```

### Scenario 2: Insecure Code in Production

**What happened:**
AI-generated authentication code had SQL injection vulnerability.
Discovered by security researcher via bug bounty.

**Vulnerability:**
```javascript
// AI generated this (vulnerable):
const user = await db.query(
  `SELECT * FROM users WHERE email = '${email}' AND active = true`
);
```

**Response:**
1. Immediate hotfix deployed
2. Audit of all AI-generated auth code
3. No evidence of exploitation
4. Enhanced code review process

**Prevention:**
- Mandatory security review for auth code
- Automated SAST in CI/CD
- Security-focused prompts when requesting auth code

### Scenario 3: Data Leak via Context

**What happened:**
AI tool with "project context" feature indexed a file containing customer data that was accidentally committed.

**Data exposed:**
- 500 customer email addresses
- Some customer names

**Response:**
1. Removed file from repository
2. Contacted AI vendor about data deletion
3. GDPR notification assessment
4. Implemented .gitignore improvements

**Prevention:**
```gitignore
# .gitignore additions
*.csv
*.xlsx
data/
exports/
customer_*
```

---

## Security Checklist

### Before Using AI Coding Assistant

```
□ Tool is approved by security/IT
□ Reviewed data handling/privacy policy
□ Configured file exclusions for sensitive content
□ Know how to report incidents
□ Completed required security training
□ Understand data retention policies
```

### Before Each AI Interaction

```
□ No secrets or credentials in prompt
□ No real PII in code samples
□ Internal URLs/IPs sanitized
□ Error logs sanitized
□ No proprietary algorithms
□ No customer data
```

### Before Using AI-Generated Code

```
□ Understand what the code does
□ Checked for hardcoded secrets
□ Validated input handling
□ Reviewed for injection vulnerabilities
□ Verified authentication/authorization logic
□ Tested error handling
□ Confirmed no sensitive data logging
□ Matches team security standards
□ Passed SAST scanning
□ Verified dependencies are legitimate
```

### For Security-Sensitive Code

```
□ Secondary security review completed
□ Security-focused tests written
□ Documented security decisions
□ Verified cryptographic implementations use standard libraries
□ Checked against OWASP guidelines
□ Penetration testing for high-risk features
```

### Periodic Review (Monthly/Quarterly)

```
□ Review approved AI tools list
□ Update file exclusion patterns
□ Refresh team on security practices
□ Audit recent AI-assisted code
□ Review any security incidents
□ Update threat model
□ Check for new compliance requirements
```

---

## Quick Reference

### Data Classification

| Classification | Can Share? | Examples |
|---------------|------------|----------|
| Public | Yes | Open-source code, public docs |
| Internal | Caution | Architecture, business logic |
| Confidential | Sanitize | Customer data, internal systems |
| Restricted | Never | Credentials, PII, trade secrets |

### Sanitization Quick Reference

| Data Type | Replace With |
|-----------|--------------|
| Email | user@example.com |
| Phone | +1-555-000-0000 |
| Name | Jane Doe |
| SSN | XXX-XX-XXXX |
| Credit Card | XXXX-XXXX-XXXX-1234 |
| API Key | sk_test_xxxxxxxxxxxx |
| Password | [REDACTED] |
| Internal URL | https://api.example.com |
| Internal IP | 192.0.2.1 |
| JWT | [TOKEN_REDACTED] |

### Security Review Triggers

Extra review required when AI code involves:
- Authentication or authorization
- Cryptography or secrets
- User input handling
- Database operations
- File system access
- External API calls
- Payment processing
- Logging or monitoring
- Deserialization
- File uploads

### Emergency Contacts Template

```
Security Incident Contacts:
- Security Team: security@company.com
- On-call: +1-XXX-XXX-XXXX
- Privacy Officer: privacy@company.com
- Legal: legal@company.com
- AI Tool Vendor: [vendor support]
```

---

## Related Guides

- **[Planning Guide](./AI-DEVELOPMENT-PLANNING-GUIDE.md)** — Requirements, project planning, documentation
- **[Beginner Guide](./AI-CODING-BEGINNER-GUIDE.md)** — Getting started with AI coding
- **[Advanced Guide](./AI-CODING-ADVANCED-GUIDE.md)** — Advanced techniques and workflows
- **[Agent Guide](./AI-CODING-AGENT-GUIDE.md)** — AI agent workflows, autonomous coding, safety
- **[Team Guide](./AI-CODING-TEAM-GUIDE.md)** — Team collaboration practices
