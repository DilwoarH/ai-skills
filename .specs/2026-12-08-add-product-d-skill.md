# Add the product-d feature decision skill

Status: Approved

Owner: Dilwoar Hussain

Date: 2026-12-08

## What

Add a new skill, `product-d`, that helps a product person (or anyone) flesh out a single product feature and reach
a clear, recorded decision about it. It interviews the user in short rounds, logs every question and answer, keeps a
numbered decision register, and challenges the thinking with standard product questions (problem, users, evidence,
success metrics, options, risks, influences such as customer requests).

The output is one Markdown **feature decision record** per feature, saved to `.specs/features/YYYY-MM-DD-name.md`.
It follows the same discipline as `plan-d` (fixed headings in a fixed order, "None" when empty, testable statements,
saved by date) but answers product questions, not technical ones. It opens with an executive summary so anyone on
the team can read the first screen and explain the feature, the decision and why.

The skill adapts to every common scenario: a new feature, an enhancement, a customer or sales request, a compliance
change, an experiment, internal tooling, a removal, and a "should we even do this?" question. It scales from a quick
one-round decision to a deep discovery, and it can reopen an existing record to add new decisions.

## Why

Feature decisions are usually spread across Slack threads, calls and tickets. Months later nobody can say why a
feature exists, who asked for it, what it was meant to move, or which options were rejected. New team members and
engineers re-argue settled points, and features ship with no success measure, so nobody knows if they worked.

`byd` covers a whole product idea and `plan-d` covers the technical build, but nothing in this repo covers the step
in between: deciding *what* a feature is and *whether and why* to build it. `product-d` fills that gap and produces
a record that a designer, engineer, support agent or executive can each understand without the original conversation.

Cost of not doing it: decisions stay undocumented, scope creeps, and `plan-d` plans start from unclear requirements.

## Background

- [plan-d/SKILL.md](../plan-d/SKILL.md) - the format standard to mirror: exact headings, fixed order, "None" for
  empty sections, SHALL/MUST requirements with GIVEN/WHEN/THEN scenarios, dated files in `.specs/`, Mermaid diagrams
  and text wireframes.
- [byd/SKILL.md](../byd/SKILL.md) - the interview mechanics to reuse: rounds of 1 to 4 questions, a coverage map with
  Unknown / Assumed / Confirmed states, recommended option first, the readback, "challenge gently" with similar
  products, decisions with a Source (`User`, `Convention`, `Recommended`).
- [byd/references/questions.md](../byd/references/questions.md) - the question-bank pattern for a references file.
- [README.md](../README.md) - the skills table that needs a new row.
- Established product practice the skill will draw on (general knowledge, cited in the references file):
  Amazon "working backwards" PR/FAQ (executive summary first), Jobs To Be Done, Teresa Torres' opportunity solution
  trees (options before solutions), Google HEART and Pirate (AARRR) metrics, guardrail metrics, RICE scoring, and
  ADR-style decision records (Michael Nygard) for the decision register.

## Out of scope

- Technical design, architecture or tasks. That stays in `plan-d`; `product-d` hands off to it.
- Whole-product or startup-idea proposals. That stays in `byd`.
- Roadmap or portfolio prioritisation across many features (the skill scores one feature, it does not rank a backlog).
- Integrations with Jira, Linear, Productboard or analytics tools. The record links to them; it does not sync.
- A multi-tool installer like `plan-d/install.sh`. Can be added later if wanted.
- Changes to the behaviour of `byd` or `plan-d` beyond a one-line cross-reference in their descriptions.

## Requirements

### Requirement: Executive summary first

The feature record SHALL open with an `Executive summary` of 5 to 8 lines that states the feature in one sentence,
the problem, who it is for, the decision (Build / Don't build / Defer / Experiment first / Reuse or buy), the
primary success metric with its target, and the next step.

#### Scenario: A stakeholder reads only the top

- GIVEN a finished feature record
- WHEN a team member who was not in the conversation reads only the Executive summary
- THEN they can say what the feature is, why it was decided, what outcome it should move, and what happens next

### Requirement: Fixed structure

The record SHALL use the headings defined in `product-d/template.md`, with the exact names and in the exact order,
and SHALL write "None" in a section that has no content. `What`, `Why` and `Background` SHALL follow the Executive
summary, in that order, to match `plan-d`.

#### Scenario: Small feature

- GIVEN the user asks for a one-line copy change decision
- WHEN the skill writes the record
- THEN every section is present, most are one line or "None", and no heading is missing or renamed

### Requirement: Question log

The skill SHALL record every question it asks and every answer it gets in a `Question log` table with an ID
(`Q1`, `Q2`...), the round, the question, the answer, who answered, the date, and the decision or section it fed
(for example `D3`). It SHALL update the saved file after every round, so nothing is lost if the session ends.

#### Scenario: Answer leads to a decision

- GIVEN the skill asks "Should this be available on the free plan?" and the user answers "No, Pro only"
- WHEN the round ends
- THEN the Question log has a row for that question with the answer and a link to the new decision `D4`
- AND the saved file on disk already contains that row

#### Scenario: User skips a question

- GIVEN the user says "skip" or "you decide"
- WHEN the skill records it
- THEN the answer reads "Skipped" or "Delegated", the related area is marked Assumed, and an assumption is logged

### Requirement: Decision register

The skill SHALL keep a `Decision register` where each decision has an ID (`D1`...), the question decided, the
options considered, the choice, the reason (why), the source (`User`, `Evidence`, `Convention`, `Recommended`),
who decided, the date, and a status (`Proposed`, `Accepted`, `Superseded by Dn`, `Reversed`). Decisions SHALL never
be deleted; a changed decision gets a new ID and the old one is marked Superseded.

#### Scenario: Decision changes later

- GIVEN `D2` says "Launch to all users" is Accepted
- WHEN the user later decides on a 10% rollout first
- THEN a new `D7` records the rollout decision with its reason, and `D2` shows `Superseded by D7`

### Requirement: Clarifying interview with coverage map

The skill SHALL interview in rounds of 1 to 4 questions, show a one-line coverage progress at the start of each
round, put its recommended option first with a one-line reason, and use `AskUserQuestion` when available. It SHALL
track a product coverage map (see Design) with Unknown / Assumed / Confirmed states, and SHALL NOT write the final
record until no area is Unknown and the user agrees with a readback, unless the user tells it to stop.

#### Scenario: Vague request

- GIVEN the user says "we need a dark mode"
- WHEN the skill starts
- THEN it first asks about the problem and evidence (who asked, how many, what happens today) before any solution detail

#### Scenario: User says stop

- GIVEN coverage is incomplete
- WHEN the user says "that's enough, write it up"
- THEN the skill marks open areas Assumed, records each assumption with its risk, and writes the record

### Requirement: Success metrics

The record SHALL have a `Success metrics` section with at least one primary metric and at least one guardrail
metric, each with a baseline (or "Unknown - measure first"), a target, a timeframe, and how it will be measured.
Leading indicators are optional.

#### Scenario: No baseline exists

- GIVEN the team has no data on current behaviour
- WHEN the skill records the metric
- THEN the baseline is "Unknown - measure first" and a task to instrument it appears in Next steps

### Requirement: Influences and evidence

The record SHALL have an `Influences` section that lists what is driving the feature, each with its type
(Customer request, Sales / deal, Support data, Usage data, User research, Strategy / OKR, Competitor, Regulation /
compliance, Tech debt / platform, Internal idea), a source link or reference, and its weight (Strong, Medium, Weak).
Customer requests SHALL record which customer or segment, how many, and the revenue or contract at stake if known.

#### Scenario: Single loud customer

- GIVEN the only influence is one enterprise customer request
- WHEN the skill reviews influences
- THEN it asks whether other customers have the same need and records the answer, and the Risks section notes
  "built for one customer" if the answer is no

### Requirement: Options and challenge

The skill SHALL record at least two options in `Options considered`, one of which is always "Do nothing", and SHALL
ask at least once whether an existing product, setting, workaround or existing feature already solves the need.

#### Scenario: Existing feature already covers it

- GIVEN the user requests bulk export
- WHEN the skill finds (or the user confirms) that the existing API already supports it
- THEN "Document the existing API" is recorded as an option, and the decision may be "Don't build" with that reason

### Requirement: Scenario-aware depth

The skill SHALL identify the feature type (see Design) and the depth (Quick, Standard, Deep) at the start, tell the
user which it chose and why, and let the user change it. The feature type SHALL change which questions are asked
first, using `references/scenarios.md`.

#### Scenario: Compliance change

- GIVEN the user says "we need to add cookie consent for the EU"
- WHEN the skill classifies it
- THEN the type is Compliance, the first questions cover the regulation, deadline and minimum acceptable solution,
  and "Do nothing" is recorded with its legal risk rather than skipped

#### Scenario: Removal

- GIVEN the user wants to remove a legacy feature
- WHEN the skill classifies it
- THEN the type is Removal / deprecation and it asks about current usage, affected customers, migration path and comms

### Requirement: Readable by anyone

The record SHALL be written in plain English (short sentences, active voice, no unexplained jargon) and SHALL have a
`Glossary` for any product or domain term. Acceptance criteria SHALL be written as user stories with GIVEN / WHEN /
THEN scenarios, not technical tests.

#### Scenario: Engineer reads it

- GIVEN an engineer picks up the record to start a `plan-d` plan
- WHEN they read the Acceptance criteria
- THEN each criterion is testable from the user's point of view and can be copied into a plan-d Requirement

### Requirement: Save, update and hand off

The skill SHALL save the record to `.specs/features/{YYYY-MM-DD}-{short-name}.md` at the git root (date from
`date +%Y-%m-%d`, never guessed; `-2` suffix if the name exists), create the file after the first round with
`Status: In discovery`, and keep it updated. When reopened on an existing record it SHALL append to the logs, not
rewrite them, and bump `Version`. When the decision is Build or Experiment first, it SHALL offer to create a
`plan-d` plan that links the record in its Background.

#### Scenario: Reopen an existing record

- GIVEN `.specs/features/2026-12-08-team-invites.md` exists with `D1`-`D5` and `Q1`-`Q14`
- WHEN the user runs `/product-d` and says "revisit team invites, sales want SSO"
- THEN the skill reads the record, continues numbering at `Q15` and `D6`, adds a Change history row, and does not
  remove earlier rows

## Design

### Approach

A new folder `product-d/`, built in the same shape as `byd` and `audit-d`:

| File | Purpose |
|---|---|
| `product-d/SKILL.md` | Frontmatter (name, trigger-rich description) and the workflow, rules, ready check |
| `product-d/template.md` | The feature decision record, every heading in order |
| `product-d/example.md` | A filled-in record (a customer-requested feature, Standard depth) |
| `product-d/references/questions.md` | Question bank by coverage area, with good-question guidance |
| `product-d/references/scenarios.md` | One short playbook per feature type: first questions, must-have sections, common traps |
| `product-d/references/metrics.md` | How to pick primary, guardrail and leading metrics (HEART, AARRR, examples by feature type) |
| `README.md` | New row in the skills table |
| `byd/SKILL.md`, `plan-d/SKILL.md` | One sentence in each description pointing to product-d for a single feature decision |

### Workflow in SKILL.md

1. **Frame** - get the request in the user's words. Read any linked tickets, docs or code. Classify the feature type
   and pick a depth. Write a one-sentence feature statement: *"For <who>, <feature> lets them <do what>, so that
   <outcome>."* and get agreement. Create the file (`Status: In discovery`).
2. **Interview** - rounds against the coverage map. Log every Q&A, record decisions as they are made, save after
   each round. Challenge once with "do nothing / existing feature / similar product". End with a readback.
3. **Decide** - lay out options, score them lightly (RICE or Impact/Effort, optional at Quick depth), and get the
   user's decision: Build, Don't build, Defer (with a revisit date or trigger), Experiment first, or Reuse / buy.
4. **Write and review** - fill the template, run the ready check, show it, apply changes (each change that alters a
   decision becomes a new decision), set `Status: Decided`. Offer the plan-d hand-off.

### Coverage map (12 areas)

| # | Area | Known when you can write... |
|---|---|---|
| 1 | Problem | what is wrong today, for whom, and what it costs |
| 2 | Users and jobs | who uses it, the job they are trying to get done, and their context |
| 3 | Influences and evidence | what is driving this, from whom, how strong the evidence is |
| 4 | Outcome and metrics | the primary metric, a guardrail, baseline and target |
| 5 | Strategic fit | which goal, OKR or strategy it serves, and why now |
| 6 | Options | do nothing, at least one alternative, and the existing-feature check |
| 7 | Scope | the smallest valuable version, and what is explicitly out |
| 8 | Experience | the core user journey and the key states (empty, error, permissions) |
| 9 | Business impact | pricing / plan, revenue, support, sales, marketing, legal, data and privacy |
| 10 | Risks and assumptions | what could go wrong, what we believe without proof |
| 11 | Dependencies | teams, systems, partners and dates this relies on |
| 12 | Launch and learning | rollout (flag, beta, %), comms, and when and how we review results |

Quick depth asks only the areas that change the decision (usually 1, 3, 4, 6, 7) and marks the rest Assumed with
the user's agreement. Deep adds a second pass on 8 to 12.

### Feature types (scenarios.md)

New feature · Enhancement to an existing feature · Customer / sales request · Compliance / regulatory · Experiment /
A-B test · Internal tool / ops · Platform / tech-enabling (no direct user-facing change) · Removal / deprecation ·
Bug-or-feature ("is this a bug?") · Exploratory ("should we even do this?"). Each playbook lists the first three
questions to ask, which sections matter most, and the common trap (for example, "Customer request: building for one
customer"; "Experiment: no stop rule"; "Platform: no user outcome, so define an internal metric").

### Record structure (template.md headings, in order)

```
# <Feature name>
Status: In discovery | Decided | Approved | Parked | Superseded
Decision: Build | Don't build | Defer | Experiment first | Reuse or buy | Pending
Owner / Date / Version / Type / Depth / Decision makers
## Executive summary
## What
## Why
## Background
## Influences
## Users and problem
## Success metrics
## Options considered
## Decision register
## Scope
## Out of scope
## User journey
## Acceptance criteria
## Business impact
## Risks and assumptions
## Dependencies
## Launch and learning
## Diagrams
## Open questions
## Next steps
## Glossary
## Question log
## Change history
```

Logs go last so the record reads top-down as a story (summary, reasoning, decision, detail) while keeping the full
audit trail at the bottom.

### Key decisions (and alternatives rejected)

- **One file per feature with logs inside**, not a separate global decision log. Keeps the full story in one link
  that can be shared. Rejected: a central `DECISIONS.md` (gets long, loses context, merge conflicts).
- **`.specs/features/`**, next to `plan-d` plans and `byd` proposals. Rejected: a new top-level `.product/` folder
  (scatters docs) or a Notion/Docs export (out of scope; the Markdown can be pasted anywhere).
- **Plain English, not ASD-STE100.** The audience is the whole team, including execs; STE suits specs for build and
  translation. Rejected: STE (too stiff for a product narrative).
- **Executive summary before What / Why / Background.** The user asked for it, and Amazon's PR/FAQ shows that the top
  of a product doc is what most people read. What / Why / Background still follow in plan-d order.
- **Save from round one and update every round.** The user wants all question logs; saving only at the end risks
  losing them. Rejected: write at the end (like byd).
- **Never delete decisions; supersede them.** Mirrors ADR practice, so the record shows how thinking changed.
- **Decision outcomes include "Don't build" and "Defer".** A good product process often ends in no. Rejected: assume
  every feature is built.

### Risks and trade-offs

- Overlap with `byd` may confuse triggering. Mitigation: descriptions name the difference (whole idea vs one feature
  vs technical plan) and each points to the others.
- 23 headings feel heavy for tiny changes. Mitigation: Quick depth, "None" allowed, example of a short record in
  `example.md` notes.
- Interviews can drag. Mitigation: 1-4 questions a round, Quick depth, and the user can say "stop" at any time.
- The AI could invent metrics or customer counts. Mitigation: rule "never invent numbers"; unknowns are written as
  "Unknown" with a next step to find out.

## Diagrams

### Where product-d fits

How the three skills hand off to each other.

```mermaid
flowchart LR
  A[Rough idea / product concept] --> B[byd<br/>proposal]
  C[Feature request / customer ask / ticket] --> D[product-d NEW<br/>feature decision record]
  B -- "one feature at a time" --> D
  D -- "Build / Experiment first" --> E[plan-d<br/>technical plan]
  D -- "Don't build / Defer" --> F[Record kept<br/>revisit trigger]
```

### product-d workflow

The four phases and the save-every-round loop.

```mermaid
flowchart TD
  F[1. Frame: statement, type, depth] --> S[(Save record<br/>In discovery)]
  S --> I[2. Interview round 1-4 Qs]
  I --> L[Log Q&A + decisions, save]
  L --> C{Coverage done<br/>or user says stop?}
  C -- no --> I
  C -- yes --> R[Readback agreed]
  R --> D[3. Decide: options + outcome]
  D --> W[4. Write, ready check, review]
  W --> X[Status: Decided<br/>offer plan-d]
```

### Decision lifecycle

The states a decision in the register can move through.

```mermaid
stateDiagram-v2
  [*] --> Proposed
  Proposed --> Accepted: user agrees
  Proposed --> Reversed: user rejects
  Accepted --> Superseded: new decision replaces it
  Accepted --> Reversed: evidence changes
  Superseded --> [*]
  Reversed --> [*]
```

## Tasks

### 1. Skill core

- [x] 1.1 Create `product-d/SKILL.md` with frontmatter `name: product-d` and a description listing triggers
      (`/product-d`, "flesh out this feature", "should we build X", "feature decision", "customer asked for X",
      "write a PRD / feature brief") and pointing to byd and plan-d for their cases
- [x] 1.2 Write the four phases, the coverage map, how-to-ask rules, depth rules, feature-type step, and ground rules
- [x] 1.3 Write the Question log and Decision register rules (IDs, statuses, supersede-never-delete, save every round)
- [x] 1.4 Write the Save, Update (reopen) and Hand-off to plan-d sections
- [x] 1.5 Write the Ready check list (mirrors every Requirement above)

### 2. Template and example

- [x] 2.1 Create `product-d/template.md` with every heading in order and a one-line prompt under each
- [x] 2.2 Create `product-d/example.md`: a customer-requested "Export invoices to CSV" feature at Standard depth,
      with influences, metrics (primary + guardrail), 3 options incl. do nothing, 6+ decisions (one superseded),
      a full question log, a Mermaid journey and a text wireframe

### 3. References

- [x] 3.1 Create `product-d/references/questions.md` - question bank for the 12 coverage areas
- [x] 3.2 Create `product-d/references/scenarios.md` - one playbook for each of the 10 feature types
- [x] 3.3 Create `product-d/references/metrics.md` - choosing primary / guardrail / leading metrics, with examples

### 4. Wire-up

- [x] 4.1 Add a `product-d` row to the README skills table (alphabetical)
- [x] 4.2 Add one sentence to the `byd` and `plan-d` descriptions pointing to product-d for single-feature decisions

### 5. Check

- [ ] 5.1 Run the verification checks below and fix any mismatch
- [ ] 5.2 Set this plan's status to Done

## Verification

- Headings match (Fixed structure): compare the `##` headings in `template.md` and `example.md` with the list in
  `SKILL.md`:
  `diff <(grep '^## ' product-d/template.md) <(grep '^## ' product-d/example.md)` returns nothing.
- Executive summary first / What-Why-Background order: `grep -n '^## ' product-d/template.md | head -4` shows
  Executive summary, What, Why, Background.
- Question log, Decision register, Success metrics, Influences, Options: read `example.md` and confirm each has the
  required columns, a guardrail metric, "Do nothing" option, a `Superseded by` decision, and Q-rows linked to D-IDs.
- Clarifying interview, Scenario-aware depth, Save and update: dry run the skill in a scratch git repo with three
  prompts - "we need dark mode" (Quick), "Acme Corp wants SSO before renewal" (Customer request, Standard),
  "add EU cookie consent" (Compliance) - and confirm the type and depth are announced, the file exists after round
  one, Q&A rows grow each round, and a reopen continues the numbering.
- Readable by anyone: have someone not in the dry run read only the Executive summary of one output and explain
  the feature back.
- Wire-up: `grep -n product-d README.md byd/SKILL.md plan-d/SKILL.md` shows the README row and both pointers.
- Frontmatter valid: `head -4 product-d/SKILL.md` shows `name: product-d` and a description.

## Open questions

- Should there also be an index file (`.specs/features/README.md`) listing every feature, its status and decision,
  updated by the skill? Recommendation: not in v1, add if the folder grows.
- Should product-d also ship an `install.sh` for Cursor / Windsurf / Copilot like plan-d? Recommendation: later.
