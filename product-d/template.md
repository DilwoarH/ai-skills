<!-- Save as .specs/features/{year}-{month}-{day}-{short-name}.md, e.g. .specs/features/2026-12-08-csv-invoice-export.md
     Keep every heading, in this order. Write "None" in a section with nothing to say. Plain English throughout. -->
# <Feature name>

Status: In discovery | Decided | Approved | Parked | Superseded

Decision: Pending | Build | Experiment first | Defer | Don't build | Reuse or buy

Owner: <name>

Date: <YYYY-MM-DD>

Version: 0.1

Type: <New feature | Enhancement | Customer / sales request | Compliance / regulatory | Experiment | Internal tool | Platform / enabling | Removal / deprecation | Bug or feature | Exploratory>

Depth: <Quick | Standard | Deep>

Decision makers: <people or group who sign off>

## Executive summary

<Write this last. 5 to 8 lines that someone can read alone and then explain the feature:>

- **Feature:** <For <who>, <feature> lets them <do what>, so that <outcome>.>
- **Problem:** <what is wrong today and who has it>
- **Driven by:** <main influence, e.g. "14 Pro customers incl. Acme (£120k ARR at renewal)">
- **Decision:** <Build / Experiment first / Defer / Don't build / Reuse or buy> - <one-line reason>
- **Success looks like:** <primary metric: baseline -> target by date>
- **Next step:** <what happens next, and who owns it>

## What

<The feature statement, then 2 to 4 sentences on what the feature is and what it does from the user's point of view.>

## Why

<The problem, who benefits, why now, the goal or strategy it serves, and what happens if we do nothing.>

## Background

<Context: tickets, docs, research, earlier records, existing features, what was read before the interview. Links. Or "None".>

## Influences

| ID | Influence | Type | Source | Weight |
|---|---|---|---|---|
| I1 | <what is pushing for this> | <Customer request, Sales / deal, Support data, Usage data, User research, Strategy / OKR, Competitor, Regulation / compliance, Tech debt / platform, Internal idea> | <link, ticket, person, customer> | Strong, Medium or Weak |

<For customer requests: which customers or segment, how many, revenue or contract at stake if known.>

## Users and problem

| User | Job to be done | Pain today | Context |
|---|---|---|---|
| <type of user> | <what they are trying to get done> | <what goes wrong, with numbers if known> | <when, where, device, skill> |

## Success metrics

| ID | Metric | Kind | Baseline | Target | By when | How measured |
|---|---|---|---|---|---|---|
| M1 | <metric> | Primary | <value or "Unknown - measure first"> | <value> | <date or period> | <tool, event, report> |
| M2 | <metric that must not get worse> | Guardrail | <value> | <no worse than...> | <date or period> | <tool, event, report> |

## Options considered

| Option | Benefit | Cost or effort | Main risk | Score |
|---|---|---|---|---|
| Do nothing | <...> | None | <...> | <RICE, Impact / Effort, or "-" at Quick depth> |
| <option> | <...> | <S, M, L or estimate> | <...> | <...> |

Recommended: <option> - <why>.

## Decision register

| ID | Decision | Options considered | Choice | Why | Source | Decided by | Date | Status |
|---|---|---|---|---|---|---|---|---|
| D1 | <the question decided> | <A; B; C> | <choice> | <reason, with Q or I links> | User, Evidence, Convention or Recommended | <name or role> | <YYYY-MM-DD> | Proposed, Accepted, Superseded by Dn or Reversed |

## Scope

- <what is in the first version>

## Out of scope

- <what is not included, and why>

## User journey

1. <step from the user's point of view>

## Acceptance criteria

### AC1: <name>

The feature SHALL <testable statement from the user's point of view>.

#### Scenario: <name>

- GIVEN <starting state>
- WHEN <user action>
- THEN <what the user sees or gets>

## Business impact

- Pricing and plans: <which plans get it, any price change, or "None">
- Revenue: <expected effect, or "Unknown">
- Support: <new questions, docs, training>
- Sales and marketing: <launch messaging, sales enablement>
- Legal, privacy and security: <data, consent, contracts, compliance>
- Other teams: <ops, finance, partners>

## Risks and assumptions

| ID | Risk or assumption | Kind | Likelihood | Impact | Mitigation or how we will check |
|---|---|---|---|---|---|
| R1 | <...> | Risk or Assumption | Low, Medium or High | Low, Medium or High | <...> |

## Dependencies

- <team, system, partner or date this relies on, and its status>

## Launch and learning

- Rollout: <all at once, feature flag, beta group, percentage, region>
- Comms: <changelog, email, in-app, sales and support briefing>
- Review: <when results are reviewed, by whom, against which metrics>
- Rollback or stop rule: <what would make us switch it off or stop the experiment>

## Diagrams

<Mermaid for journeys and flows; a ```text block for screen wireframes. Or "None".>

### <diagram name>

<one line: what this shows>

```mermaid
flowchart LR
  A[<step>] --> B[<step>]
```

## Open questions

| ID | Question | Owner | Date needed |
|---|---|---|---|
| OQ1 | <question, or write "None" in place of the table> | <name> | <YYYY-MM-DD> |

## Next steps

- [ ] <action> - <owner> - <date>

## Glossary

| Term | Meaning |
|---|---|
| <term> | <plain-English meaning> |

## Question log

| ID | Round | Question | Answer | Answered by | Date | Led to |
|---|---|---|---|---|---|---|
| Q1 | 1 | <question> | <short faithful summary, Skipped or Delegated> | <person or role, or Research> | <YYYY-MM-DD> | <D1, AC1, M1, R1, OQ1 or Context> |

## Change history

| Version | Date | Change | By |
|---|---|---|---|
| 0.1 | <YYYY-MM-DD> | Record created | <name> |
