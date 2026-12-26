# Add a TL;DR section to plan-d

Status: Done

Owner: Dilwoar Hussain

Date: 2026-12-26

## TL;DR

- Add a `## TL;DR` section to the plan-d format, directly under the title block and above `What`.
- Define it as a short bullet list of everything the plan will do, one line per bullet.
- Update the rules, section list and final checklist in `SKILL.md` to match (eleven sections become twelve).
- Add the section to `template.md` and a filled-in version to `example.md`.
- Update the plan-d row in `README.md`.

## What

Every plan written with `plan-d` will open with a `## TL;DR` section: a bullet list that summarises everything that is
going to happen. The change covers the skill's instructions, template, example and README entry.

## Why

A reader has to go through What, Design and Tasks to learn what a plan will actually do. A summary at the top lets the
approver see the full scope in a few seconds. Without it, plans are slower to review and easier to approve unread.

## Background

- [plan-d/SKILL.md](../plan-d/SKILL.md) currently requires `What`, `Why`, `Background` first, and exactly eleven sections.
- [plan-d/install.sh](../plan-d/install.sh) generates the Cursor, Windsurf, Copilot and AGENTS.md rules from `SKILL.md`.
- [product-d/SKILL.md](../product-d/SKILL.md) already puts an executive summary above What / Why / Background.
- This plan includes the proposed section as a preview, ahead of the current format.

## Out of scope

- Adding a TL;DR to existing plans in `.specs/`.
- Changing `byd`, `product-d` or `audit-d`.
- Updating copies of plan-d already installed elsewhere. They need reinstalling or updating separately.

## Requirements

### Requirement: TL;DR comes first

The skill MUST require a `## TL;DR` section directly after the title block, followed by `What`, `Why` and `Background`.

#### Scenario: New plan

- GIVEN the updated skill is installed
- WHEN the user asks for a plan
- THEN `## TL;DR` is the first section and `## What` is the second

### Requirement: Short and complete

The skill MUST define the TL;DR as a bullet list that covers everything the plan will do, with one short line per
bullet and about seven bullets at most.

#### Scenario: Plan with many tasks

- GIVEN a plan with more than seven tasks
- WHEN the TL;DR is written
- THEN related tasks are grouped into one bullet and no planned change is left out

### Requirement: Files agree

`SKILL.md`, `template.md`, `example.md` and `README.md` MUST all describe the same section order.

#### Scenario: Compare the files

- GIVEN the change is complete
- WHEN the headings in the template and example are compared with the list in `SKILL.md`
- THEN the names and order match

## Design

- Approach: edit the existing Markdown. Insert the TL;DR as item 2 in the section list and renumber the rest.
  Proposed wording: "`## TL;DR` - a bullet list of everything that is going to happen. One short line per bullet, about
  seven at most. Group related tasks rather than leaving any out. Write it last, and update it if the plan changes."
- Decisions (and alternatives rejected):
  - Heading is `TL;DR`, the usual spelling. `Summary` was rejected because you asked for a tldr.
  - It sits below Status / Owner / Date, so the plan's metadata stays with its title.
- Risks and trade-offs: it partly repeats What and Tasks, and could go stale. The one-line bullets and the instruction
  to update it limit both.
- Files affected: `plan-d/SKILL.md` (description, intro, rule 2, section list, checklist), `plan-d/template.md`,
  `plan-d/example.md`, `README.md`. `install.sh` needs no change.

## Diagrams

None

## Tasks

### 1. Update the skill

- [x] 1.1 Update the description, intro and rule 2 in `plan-d/SKILL.md` to put TL;DR first
- [x] 1.2 Add the TL;DR to the section list, renumber it, and update the checklist to twelve sections

### 2. Update the supporting files

- [x] 2.1 Add the section to `plan-d/template.md`
- [x] 2.2 Add a filled-in TL;DR to `plan-d/example.md`
- [x] 2.3 Add TL;DR to the plan-d row in `README.md`

### 3. Verify

- [x] 3.1 Run the checks below

## Verification

- `grep -n '^## ' plan-d/template.md plan-d/example.md` shows TL;DR first, then What: proves TL;DR comes first
- `grep -n 'TL;DR' plan-d/SKILL.md` shows the bullet, length and grouping rules: proves Short and complete
- `grep -n 'TL;DR' README.md` and comparing the headings above with the `SKILL.md` list proves Files agree
- `grep -n 'eleven' plan-d/SKILL.md` returns nothing: proves Files agree
- `plan-d/install.sh <temporary folder>` succeeds and the generated rules contain TL;DR: proves Files agree for other tools

## Open questions

- None
