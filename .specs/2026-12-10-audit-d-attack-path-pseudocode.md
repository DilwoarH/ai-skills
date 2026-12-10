# Add attack-path pseudocode to audit-d findings

Status: Done

Owner: Dilwoar Hussain

Date: 2026-12-10

## What

Add a new **How it could be exploited** section to every audit-d finding. It shows, in short language-neutral
pseudocode, the steps an attacker would take to reach and abuse the vulnerable code: who they are, what they send,
which line it hits and what they get back. The goal is that the auditor (and the developer fixing it) can see the
attack path at a glance, without reading prose.

Scope: the finding template, the SKILL.md rules for Phase 3 and Phase 4, the worked example, and the README line.
The pseudocode is written by the skill into `.audit/findings/` only. It is never run.

## Why

The **Details** section says how an attacker reaches the code, but in prose. Reviewers and developers often
doubt a finding ("could anyone really do that?") until they see the steps laid out. A short step-by-step walk-through:

- makes the risk concrete, so findings get prioritised and fixed,
- helps the developer write the regression test in **How to check the fix** (the test is the walk-through, with
  the expected result flipped),
- makes "Possible" findings easier to confirm or reject, because the walk-through shows which step is unproven.

Cost of not doing it: findings are easier to dismiss, and fix tests miss the actual attack path.

## Background

- [audit-d/SKILL.md](../audit-d/SKILL.md) - Phase 3 "Rules for a finding" already says "explain how an attacker
  reaches it" and "Do not run exploits against live systems". The audit is read-only except for `.audit/`.
- [audit-d/templates/finding.md](../audit-d/templates/finding.md) - current sections: Summary, Where, Details,
  How to fix, References, History.
- [audit-d/example.md](../audit-d/example.md) - AUD-003 invoice IDOR, the worked example to extend.
- `.audit/` may be committed; SKILL.md already asks the user whether to gitignore it because it "describes how to
  attack the app".

## Out of scope

- Runnable exploit code, payload strings, scripts, `curl` commands or tool invocations.
- Running anything against the app, local or live. The read-only rule stays as it is.
- Rewriting findings logged in earlier runs (re-runs add the section only if they touch the finding anyway).
- Changes to severity rules, checklist or report template.

## Requirements

### Requirement: Finding template has an attack-path section

The finding template SHALL include a `## How it could be exploited` section between `## Details` and
`## How to fix`.

#### Scenario: New finding is logged

- GIVEN an audit run finds a vulnerability
- WHEN the skill writes `.audit/findings/YYYY-MM-DD-AUD-NNN-slug.md`
- THEN the file has a `## How it could be exploited` section after Details and before How to fix

### Requirement: The section is pseudocode, not a working exploit

The section MUST be short, numbered pseudocode (about 3 to 10 steps) in a ```` ```text ```` block that names the
attacker, the entry point, the input they control, the vulnerable line it reaches, and the result. It MUST NOT
contain runnable code, real payload strings, shell commands, real hostnames, real credentials or secret values.

#### Scenario: SQL injection finding

- GIVEN a SQL injection in a search route
- WHEN the skill writes the section
- THEN it reads like `3. attacker sets "q" to <input that closes the quote and adds their own condition>` and
  names `src/search.ts:28`, with no literal injection string

#### Scenario: Secret found in a finding

- GIVEN the finding involves a leaked key
- WHEN the section refers to it
- THEN the value is masked as in the existing rule (`sk_live_****9f2a`)

### Requirement: "Where possible" fallback

When an attack path cannot be shown as steps (for example a missing security header, an outdated dependency with
no reachable call, or an Info finding), the section SHALL say `Not applicable - <one-line reason>`. For a
**Possible** confidence finding, the step that is not proven SHALL be marked `(unconfirmed)`.

#### Scenario: Missing HSTS header

- GIVEN a Low finding for a missing header
- WHEN the skill writes the section
- THEN it contains one line, "Not applicable - configuration gap, no direct attack steps"

#### Scenario: Possible finding

- GIVEN a finding with Confidence: Possible because it is unclear whether `/internal/*` is internet-facing
- WHEN the skill writes the section
- THEN step 1 is marked `(unconfirmed)` and the Details say what would confirm it

### Requirement: Fix test follows the attack path

**How to check the fix** SHOULD reuse the steps of the walk-through, with the expected result reversed.

#### Scenario: IDOR example

- GIVEN the AUD-003 walk-through ends "attacker receives user B's invoice"
- WHEN the fix check is written
- THEN it says the same steps should end in a 404

### Requirement: Docs and example match

SKILL.md, example.md and README.md SHALL describe and show the new section.

#### Scenario: Reader opens the example

- GIVEN a user opens `audit-d/example.md`
- WHEN they read AUD-003
- THEN it has a filled-in `## How it could be exploited` section in the required format

## Design

**Placement.** After Details (which shows the vulnerable code) and before How to fix, so a reader goes
"what's wrong → how it is abused → how to stop it".

**Format.** A numbered `text` block, one action per line, using placeholders in angle brackets for attacker input
(`<another customer's invoice ID>`) and `→` for the app's response. A one-line `Attacker:` header states who they
are (anonymous, free account, admin, internal). Example for AUD-003:

```text
Attacker: any signed-in user (free account is enough)

1. sign in as user A
2. open own invoice → URL is /invoices/<A's id>
3. change the id in the URL to <a nearby number>
4. app runs findUnique(id) with no owner check   (src/routes/invoices.ts:42)
5. → app returns user B's invoice page
6. repeat step 3 for each number → every customer's invoices
```

**Why pseudocode, not real code** (the alternative rejected): runnable exploits add little for the reader beyond
the steps, would sit in a folder that may be committed, and conflict with the skill's read-only, no-exploit rule.
Pseudocode shows the path clearly and is safe to share with managers and clients.

**Rules added to SKILL.md Phase 3** ("Rules for a finding"): write the walk-through for every finding; pseudocode
only; placeholders instead of payloads; mask secrets; "Not applicable" with a reason when there is no path; mark
unproven steps. The existing "Do not run exploits" rule stays and is cross-referenced.

**Files affected:**
- `audit-d/templates/finding.md` - new section with placeholder guidance
- `audit-d/SKILL.md` - Phase 3 rules, Phase 4 Findings bullet
- `audit-d/example.md` - filled-in section, fix check reworded to follow the steps
- `README.md` - mention the walk-through in the audit-d row

**Risks:** pseudocode could drift toward real payloads over time. Mitigated by the explicit MUST NOT list and
the placeholder convention shown in the template and example.

## Diagrams

### Finding file section order

Shows where the new section sits in each finding file (new part marked).

```mermaid
flowchart LR
  S[Summary] --> W[Where] --> D[Details] --> E["How it could be exploited (NEW)"] --> F[How to fix] --> R[References] --> H[History]
  style E fill:#ffe9a8,stroke:#b58900
```

## Tasks

### 1. Template and rules

- [x] 1.1 Add `## How it could be exploited` to `audit-d/templates/finding.md` with format guidance and the
      "Not applicable" fallback
- [x] 1.2 Add the pseudocode rules to SKILL.md Phase 3 "Rules for a finding" (format, MUST NOT list,
      unconfirmed marking, link to read-only rule)
- [x] 1.3 Add a bullet to SKILL.md Phase 4 Findings saying every finding has the section
- [x] 1.4 Add a line to SKILL.md Phase 4 Re-runs: add the section to an older finding when updating it

### 2. Example and docs

- [x] 2.1 Add the filled-in walk-through to AUD-003 in `audit-d/example.md`
- [x] 2.2 Reword AUD-003's "How to check the fix" to follow the walk-through steps
- [x] 2.3 Update the audit-d row in `README.md`

### 3. Finish

- [x] 3.1 Run the verification checks below
- [x] 3.2 Set this plan's Status to Done and commit with `.specs/`

## Verification

| Requirement | Check |
|---|---|
| Template section | `grep -n "^## " audit-d/templates/finding.md` shows Details, How it could be exploited, How to fix in that order |
| Pseudocode only | Read the template and example section: numbered `text` block, placeholders in `<>`, no shell commands, URLs with hosts, payload strings or secrets; `grep -nE "curl\|wget\|' OR\|<script" audit-d/example.md audit-d/templates/finding.md` returns nothing |
| Fallback | `grep -n "Not applicable" audit-d/templates/finding.md audit-d/SKILL.md` finds the rule; `grep -n "(unconfirmed)" audit-d/SKILL.md` finds the marking rule |
| Fix test follows path | Read AUD-003 "How to check the fix": refers to the walk-through steps and expects 404 |
| Docs match | `grep -n "How it could be exploited" audit-d/SKILL.md audit-d/example.md` and `grep -n "audit-d" README.md` show the new wording |

Manual: run `/audit-d` on a small sample app with a known IDOR and a missing header; check one finding has a
walk-through and the other says "Not applicable".

## Open questions

None. (Section name settled as "How it could be exploited" on approval.)
