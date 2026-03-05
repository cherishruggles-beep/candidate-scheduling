# Technical Guidance

**Project-specific technical decisions. Created during onboarding, updated as the project evolves.**
**For standard patterns (API client, testing, linting, Makefile), see `.cursor/reference/PROJECT_PATTERNS.md`.**

---

## Stack

**Language:** [e.g. Python 3.11+]
**Framework:** [e.g. None — script collection pattern, or FastAPI]
**Database:** [e.g. None, or SQLite, or PostgreSQL]

---

## Data Flow

**Input:** [where data comes from]
**Processing:** [what happens to it]
**Output:** [where it goes]

```
[describe the flow in plain terms]
        ↓
[step 2]
        ↓
[result]
```

---

## APIs and Integrations

[List each external tool or API the project connects to. For each:]

### [Tool or API name]

- **Pattern:** [reference to PROJECT_PATTERNS.md section if applicable]
- **Auth:** [how authentication works — API key in .env, OAuth, webhook URL, etc.]
- **Rate limits:** [any limits to be aware of]

---

## Project-Specific Decisions

[Document choices made during onboarding and why. Examples:]

- **Why [approach]** — [plain-English reason]
- **Why not [alternative]** — [plain-English reason]

---

## Constraints

- [Any hard constraints — secrets handling, data sensitivity, performance requirements, etc.]
