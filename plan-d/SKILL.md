---
name: plan-d
description: Use whenever you are asked to create, write, update or present a plan - plan mode, "make a plan", "plan this out", "how would you build X", a spec, RFC, design doc or implementation proposal. Every plan MUST use this exact structure (TL;DR, What, Why, Background first) and be saved in .specs/ at the git root. Do not use any other plan format. To decide what a product feature is and whether to build it (not how), use product-d first.
---

# plan-d

An OpenSpec-style plan format that opens with a **TL;DR**, then **What**, **Why** and **Background**.
Follow it strictly for every plan, in every repo, including small plans.

## Rules

1. Use the sections below, with these exact headings, in this exact order. Do not skip, rename, merge or reorder them.
   A section for a small plan can be one line, but it must be present. Use "None" when there is nothing to say.
2. `TL;DR`, `What`, `Why` and `Background` always come first, in that order.
3. Show the plan to the user and get approval before you start implementing.
4. Requirements must be testable. Every Requirement has at least one Scenario, at least one Task and a Verification step.
5. Keep it concise. Link to cards, documents and code rather than repeating them.
6. If your tool has a plan mode (for example Claude Code or Cursor), write the plan there as normal, using this
   format. The plan you present for approval is this same document.

## Where to save it

Save every plan in the `.specs/` directory at the git root of the repo you are working in (create it if missing):

```
.specs/{year}-{month}-{day}-{short-name-of-plan}.md
```

- Year is 4 digits. Month and day are zero-padded. Example: `.specs/2026-11-30-add-version-flag.md`.
- Get the date with `date +%Y-%m-%d`. Never guess it.
- Find the git root with `git rev-parse --show-toplevel`. If you are not in a git repo, use the current directory.
- `short-name-of-plan` is lowercase kebab-case: letters, digits and hyphens only, about five words at most.
- One plan per file. Never overwrite another plan. If the name exists, add a numeric suffix (`-2`).
- If you cannot write files while planning (for example in a read-only plan mode), save the identical document to
  `.specs/` as soon as the plan is approved, before implementing. Save it there even if your tool also keeps its own
  copy of the plan somewhere else.
- Keep the file up to date as the work goes on: tick off tasks, set the status to Done at the end.
- Commit `.specs/` with the change. Do not gitignore it.

## Sections

Start from [template.md](template.md). See [example.md](example.md) for a filled-in example.

1. `# <Plan title>`, then a line each: `Status: Draft | Approved | Done`, `Owner: <name>`, `Date: <YYYY-MM-DD>`.
   Owner is the user (`git config user.name`), not the AI.
2. `## TL;DR` - a bullet list of everything that is going to happen. One short line per bullet, about seven at most.
   Group related tasks rather than leaving any out. Write it last, and update it if the plan changes.
3. `## What` - what will this do? A few sentences: the outcome and the scope.
4. `## Why` - why should we do it? The problem, who benefits, and the cost of not doing it.
5. `## Background` - any useful context, for example cards, documents, PRs and earlier decisions. Include links.
6. `## Out of scope` - explicit non-goals.
7. `## Requirements` - each one is `### Requirement: <name>`, a normative statement using SHALL or MUST, then one or
   more `#### Scenario: <name>` blocks written as GIVEN / WHEN / THEN.
8. `## Design` - the approach, key decisions (with the alternatives rejected and why), risks and trade-offs, and the
   files affected. Reuse existing code where possible and give its paths.
9. `## Diagrams` - pictures of the design, or "None" when a diagram would not help (for example a one-flag change).
   Give each diagram a `### <name>` heading and a one-line caption saying what it shows. See [Diagrams](#diagrams).
10. `## Tasks` - an ordered checklist, `- [ ] 1.1 ...`, grouped under numbered headings. Each task is small and verifiable.
11. `## Verification` - the exact commands or manual steps that prove each requirement.
12. `## Open questions` - anything unresolved, or "None".

## Diagrams

Draw diagrams as Mermaid fenced code blocks (```` ```mermaid ````). They are plain text, so they diff and review well,
and they render on GitHub, GitLab, VS Code and most Markdown viewers. Pick the kind that fits:

- `flowchart` - components and architecture, request or data flow
- `sequenceDiagram` - interactions over time between services or actors
- `stateDiagram-v2` - lifecycles and state machines
- `erDiagram` - data model changes

Keep each diagram small (about 15 nodes at most). Show only what changes or matters, and mark new or changed parts.

**UI wireframes** (a screen, page, dialog or component layout) are the exception. Draw them with plain text characters
in a ```` ```text ```` block, not Mermaid, so they show what the UI will look like in any viewer or terminal.
Show buttons as `[ Save ]`, inputs as `[__________]`, checkboxes as `[x]`, radio buttons as `( )` and dropdowns as
`[ Option v ]`, and label each region:

```text
+------------------------------------------+
| Settings                             [x] |
+------------------------------------------+
| Name     [______________________]        |
| Theme    [ Dark          v ]             |
| [x] Email me updates                     |
|                                          |
|                   [ Cancel ]  [ Save ]   |
+------------------------------------------+
```

## Before you finish

- [ ] Starts with TL;DR, What, Why, Background, in that order
- [ ] TL;DR is a short bullet list that covers everything the plan will do
- [ ] All twelve sections present, in order, with the exact headings
- [ ] Diagrams are Mermaid blocks (UI wireframes drawn with text characters), or "None"
- [ ] Every Requirement has a Scenario, a Task and a Verification step
- [ ] Saved as `.specs/YYYY-MM-DD-short-name.md` using today's date
- [ ] Shown to the user for approval before implementation
