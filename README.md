# Task-by-Task Build System

**A skill-driven development process for building with Cursor. Works with new or existing projects.**

This repo contains the **process engine** — skills, reference docs, and document templates. It does not contain project-specific infrastructure (Makefile, test config, linting, etc.). The `scaffold` skill generates that based on what your project actually needs.

No coding experience required. Describe your problem in plain English — the AI figures out the rest.

---

## Quick Start

### Prerequisites (one-time setup)

Run `install.sh` from the terminal. It installs Homebrew, git, and the GitHub CLI — your Mac may ask for your password partway through, that's normal:

```bash
bash install.sh
```

When it finishes, it will tell you exactly what to run next (`gh auth login`) to connect to GitHub.

### New project

**If you're in the instawork GitHub org:**

1. Go to [github.com/Instawork/cursor-build-template](https://github.com/Instawork/cursor-build-template)
2. Click **"Use this template"** → **"Create a new repository"** (not "Open in a codespace" — that's browser-only and won't work with Cursor)
3. Name your project, set it to **Internal**, click **Create**
4. Clone your new repo locally:

```bash
gh repo clone Instawork/your-project-name
cd your-project-name
```

**If you're not in the instawork org yet:**

Get `cursor-build-template.zip` from your workshop facilitator, unzip it, and open the folder in Cursor. Everything works the same — you just won't have a GitHub remote until you're added to the org.

Open in Cursor and say: **"Set up my project"**

The onboarding skill asks what you want to stop doing manually, then creates your project plan. Scaffold sets up the infrastructure.

### Existing project

Clone the template and copy the process engine into your existing project:

```bash
gh repo clone Instawork/cursor-build-template cursor-build-template
cp -r cursor-build-template/.cursor /path/to/your/project/
cp -r cursor-build-template/docs /path/to/your/project/
cp cursor-build-template/.cursorrules /path/to/your/project/
```

Open in Cursor and say: **"Set up my project"**

Onboarding detects what exists and adapts. Scaffold only adds what's missing.

---

## What's Included

```
.cursor/
├── skills/                     # Workflow skills (the process engine)
│   ├── onboarding/SKILL.md     # Interview → project plan + docs
│   ├── scaffold/SKILL.md       # Generate missing infrastructure
│   ├── feature-plan/SKILL.md   # Scope new ideas, add to tracker
│   ├── session-start/SKILL.md  # Begin a work session
│   ├── task-create/SKILL.md    # Plan a task, create branch
│   ├── task-verify/SKILL.md    # Quality gate before closing
│   ├── task-close/SKILL.md     # Close task, update docs, merge
│   ├── session-end/SKILL.md    # End a work session
│   └── doc-reference/SKILL.md  # Where everything lives
└── reference/
    └── PROJECT_PATTERNS.md     # Templates for Makefile, testing, linting,
                                # API client, .env, .gitignore, etc.

docs/                           # Document templates (filled in by onboarding)
├── CONTEXT.md                  # What you're working on now (plain English summary + state)
├── TRACKER.md                  # All tasks and status
├── TECHNICAL_GUIDANCE.md       # Project-specific decisions
└── task_breakdowns/
    └── TASK_TEMPLATE.md        # Plan template for each task

.cursorrules                    # Rules the AI always follows
.gitignore                      # Covers .env, caches, OS files, data exports
install.sh                      # One-time Mac setup: Homebrew, git, gh CLI
update-template.sh              # Pull latest skills and rules from the template
```

## The Workflow

| Say this | What happens |
|---|---|
| "Set up my project" | Onboarding: plain-English interview → project plan + docs |
| "Scaffold" | Generate missing Makefile, tests, lint, .gitignore, etc. |
| "Start session" | Read context, pick task, orient |
| "I want to add [X]" / "what should I build next?" | Scope idea, add to tracker, hand off to task |
| "Start task" | Create branch + task plan with tests |
| "Check my work" | Run tests, lint, review quality |
| "Close task" | Update all docs, commit, merge to main |
| "End session" | Save progress, update context |
| "Where is..." / "what's the status of..." | Find anything in docs, tracker, or context |

## Updating the Process Files

When the template gets improvements (better skills, new patterns, updated rules), pull them into your project without touching your code or docs:

```bash
bash update-template.sh
```

This overwrites `.cursor/skills/`, `.cursor/reference/`, and `.cursorrules` only. Your `docs/`, scripts, and `.env` are never touched. Review the diff, then commit.

---

## Keeping GitHub Tidy

Every project created from this template makes a new repo in the instawork org. That's fine — but practice repos and abandoned experiments add up.

**Good habit:** if you spun up a repo to try something and it didn't go anywhere, delete it.

> Settings → scroll to the bottom → "Delete this repository"

Repos worth keeping: anything you've used more than once, shared with someone, or plan to come back to. Everything else is clutter.

---

## Principles

1. **Describe the problem, not the solution.** The AI decides the technical approach.
2. **One task at a time.** Branch, build, test, merge.
3. **Tests required.** `make check` must pass before closing.
4. **Confirm before pushing.** The AI always asks before pushing, merging, or creating repos.
5. **Backwards compatible.** Add alongside old, verify, then remove.
6. **Shared API client.** All external calls go through one client with backoff.
7. **Secrets in `.env` only.**
8. **Context stays fresh.** Under 300 lines. Updated every session.
