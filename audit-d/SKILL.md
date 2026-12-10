---
name: audit-d
description: Security audit of a whole app or codebase. Use when the user types /audit-d or asks to "audit this app", "security review the code", "find vulnerabilities", "pen test the code", "check for security issues", or "is this app secure". Reviews every area of the OWASP Top 10:2025 plus secrets, dependencies and infrastructure config, rates each finding Critical/High/Medium/Low/Info, and logs every vulnerability as a dated file in a .audit/ folder with a plain-English summary, an index and a report for each run. Re-runs track what was fixed. For a review of only the current diff or branch, use security-review instead.
---

# audit-d - App security audit

Review an app's code for security vulnerabilities and log every finding in `.audit/` at the project root.
Each finding gets its own dated file with a plain-English summary, so that anyone (developer, manager, client)
can read the log and understand what is wrong, how bad it is and how to fix it.

The standards are chosen to be easy to read and widely known:

- **What kind of problem**: [OWASP Top 10:2025](https://owasp.org/Top10/) category (A01 to A10), plus a
  [CWE](https://cwe.mitre.org/) ID for precision.
- **How bad**: five plain severity levels (Critical, High, Medium, Low, Info) from a simple impact x likelihood
  table. See [references/severity.md](references/severity.md). No CVSS vector strings.
- **Every finding** follows [templates/finding.md](templates/finding.md). Every run follows
  [templates/report.md](templates/report.md). See [example.md](example.md) for a completed finding.

The work has five phases. Do them in order.

## Phase 1 - Scope

1. Find the project root (the git root if there is one). Read the README, package manifests, framework config,
   Dockerfiles, CI files and infrastructure files to learn:
   - the languages, frameworks and runtime,
   - the entry points (HTTP routes, API handlers, CLI commands, jobs, queue consumers, webhooks),
   - where data is stored and which external services are called,
   - how users sign in and what roles exist.
2. If the user named a part of the app ("just the API"), audit that part. Otherwise audit everything.
3. If `.audit/` already exists, read `.audit/index.md` and every open finding. This run must update them, not
   duplicate them. See Phase 4.
4. Write a short **attack surface** list: each entry point, who can reach it (anonymous, signed-in user, admin,
   internal), and what it touches. This goes in the run report. Every entry point on this list must be reviewed.

Do not ask the user questions you can answer from the code. Ask only when it changes the audit, for example
"Is `/internal/*` exposed to the internet, or only inside your network?"

## Phase 2 - Automated checks

Run the tools that are **already installed** and fit the stack. Do not install tools without asking.

| Check | Tools to try (use what exists) |
|---|---|
| Dependencies with known CVEs | `npm audit --json`, `pnpm audit`, `yarn npm audit`, `pip-audit`, `bundle audit`, `composer audit`, `cargo audit`, `govulncheck ./...`, `dotnet list package --vulnerable`, `osv-scanner` |
| Secrets in code and history | `gitleaks detect`, `trufflehog git file://.`; otherwise grep (see checklist) |
| Static analysis | `semgrep --config auto`, `bandit -r .`, `brakeman`, `gosec ./...` |
| Infrastructure as code | `checkov -d .`, `trivy config .`, `hadolint Dockerfile` |

Treat tool output as leads, not findings. Confirm each one in the code before you log it, and drop false
positives (record dropped leads in the run report so the reader knows they were checked).
If a tool is not available, say so in the report's Coverage section.

## Phase 3 - Manual review

Go through **every** category in [references/checklist.md](references/checklist.md), in order. For each one:

1. Search for the patterns listed for that category, in the languages of this project.
2. Trace data from each entry point to where it is used (a query, a shell command, a file path, an HTML page,
   an outbound request, a redirect). Untrusted input that reaches a dangerous use without the right control is
   a finding.
3. Check the controls that must exist (authorisation on every route, CSRF protection, rate limits, security
   headers, and so on). A missing control is a finding.
4. Mark the category in the report as **Checked - findings**, **Checked - no findings**, or
   **Not applicable** (with a reason). Never leave a category out.

Rules for a finding:

- **Confirm it.** Point to the file and line. Show the vulnerable code (a few lines) and explain how an attacker
  reaches it. If you are not sure it can be exploited, still log it, but set **Confidence: Possible** and say
  what would confirm it.
- **Show the attack path in pseudocode.** Every finding has a **How it could be exploited** section: about 3 to
  10 numbered steps in a `text` block, starting with an `Attacker:` line (anonymous, signed-in user, admin,
  internal), then the entry point, the input they control, the vulnerable line it reaches (`file:line`) and what
  they get. Its purpose is to let the auditor and the developer see how the attack could happen.
  - Pseudocode only. Write attacker input as placeholders (`<another customer's invoice ID>`,
    `<input that closes the quote and adds a condition>`). Never write runnable code, real payload strings,
    shell or `curl` commands, real hostnames, credentials or secret values.
  - Mark any step you could not prove with `(unconfirmed)`. This is how a **Possible** finding shows what is
    still unknown.
  - When there are no real attack steps (a missing header, a vulnerable dependency that nothing calls, most Info
    findings), write one line instead: `Not applicable - <reason>`.
  - Reuse these steps in **How to check the fix**, expecting the attack to fail.
- **One root cause per finding.** If the same bug appears in 12 routes, log one finding and list all 12
  locations.
- **Never copy secret values** into `.audit/`. Write the file, line and type of secret, and mask the value
  (`sk_live_****9f2a`).
- **Do not run exploits** against live systems, and do not change application code during the audit. The
  attack-path pseudocode is written down, never run. The audit
  is read-only except for `.audit/`.
- Rate severity with [references/severity.md](references/severity.md). Write one sentence on why.

## Phase 4 - Log

All output goes in `.audit/` at the project root:

```
.audit/
├── index.md                                  # register of every finding, all runs
├── reports/
│   └── 2026-12-07-audit.md                   # one report per run
└── findings/
    ├── 2026-12-07-AUD-001-sql-injection-in-search.md
    └── 2026-12-07-AUD-002-missing-rate-limit-on-login.md
```

### Findings

- File name: `YYYY-MM-DD-AUD-NNN-short-slug.md`. The date is the date first found. `NNN` is the next number after
  the highest ID in `index.md` (start at 001). IDs are never reused.
- Use [templates/finding.md](templates/finding.md) exactly. The **Summary** is 2 to 4 sentences in plain English
  with no jargon: what is wrong, what an attacker could do, and who is affected. A non-technical reader must
  understand it.
- Every finding has a **How it could be exploited** section (pseudocode steps, or `Not applicable - <reason>`).
  See the rules in Phase 3.
- Use today's date from the system (`date +%F`), not a guess.

### Index

`.audit/index.md` holds one table with every finding ever logged, sorted by status (Open first) then severity:

```markdown
# Security audit log

Last audit: 2026-12-07 · Open: 1 Critical, 2 High, 3 Medium, 1 Low, 0 Info

| ID | Found | Severity | Category | Title | Status | Updated |
|---|---|---|---|---|---|---|
| [AUD-001](findings/2026-12-07-AUD-001-sql-injection-in-search.md) | 2026-12-07 | Critical | A05 Injection | SQL injection in product search | Open | 2026-12-07 |
```

Status values: **Open**, **Fixed**, **Accepted risk** (the user decided not to fix, with a reason),
**False positive** (with a reason).

### Re-runs

When `.audit/` already exists:

1. For each **Open** finding, check the code again. If the fix is in place, set **Status: Fixed**, add a line to
   the finding's History with today's date and how it was fixed, and update the index. If it is still there,
   add a History line "Still open" with today's date.
2. Do not log a new finding for a problem that already has one. Add new locations to the existing finding instead.
3. Never delete a finding file. The log is a record.
4. If an Open finding you update has no **How it could be exploited** section (it was logged before the section
   existed), add one.

### Run report

Write `.audit/reports/YYYY-MM-DD-audit.md` from [templates/report.md](templates/report.md). If a report for today
already exists, add `-2`, `-3` to the file name. The report has the scope, the attack surface, a coverage table
with every checklist category, the tools that ran, the findings of this run, and what changed since the last run.

### Sensitive content

The `.audit/` folder describes how to attack the app. On the first run, check `.gitignore`. If the repository is
public or the user has not said, ask the user whether `.audit/` should be committed or added to `.gitignore`.
Do not change `.gitignore` without their answer.

## Phase 5 - Tell the user

Reply with a short summary, not the full log:

1. One line with the counts by severity, and the path to the report.
2. The Critical and High findings: ID, title, one line each, file link.
3. Categories that were **not** fully checked, and why (for example "no Dockerfile access", "semgrep not
   installed").
4. The single most important fix to do first.

Be honest about limits. A code audit finds many problems but cannot prove an app is secure. Say what this audit
did not cover (for example runtime config, cloud console settings, business logic you could not infer), and do
not call the app "secure" or "fully covered".

Then ask whether the user wants you to fix the findings, starting with the most severe. When you fix one, update
its file (Status, History) and the index.
