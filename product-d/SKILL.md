---
name: product-d
description: Flesh out a single product feature and record the decision. Use when the user types /product-d or says "flesh out this feature", "should we build X", "feature decision", "a customer asked for X", "sales need X to close a deal", "write a PRD", "feature brief", "product spec for X", or wants to think through a feature request, enhancement, experiment, compliance change or removal. Interviews the user in short rounds, logs every question and answer, keeps a numbered decision register, captures influences (customer requests, data, strategy, regulation), success metrics, options and risks, and writes a feature decision record with an executive summary to .specs/features/. Reopens an existing record to add new decisions. For a whole new product idea use byd. For the technical build plan use plan-d.
---

# product-d - Feature decisions

Help the user work out **what a feature is, whether to build it, and why**, and leave a record that anyone on the
team can read and explain without the original conversation.

The output is one **feature decision record** per feature. It follows the same discipline as `plan-d` (fixed
headings, fixed order, "None" when a section is empty, testable statements, dated files in `.specs/`), but it
answers product questions, not technical ones. A record that ends in "Don't build" is a good result, not a failure.

Start from [template.md](template.md). See [example.md](example.md) for a completed record.

The work has four phases. Do them in order:

1. **Frame** - understand the request, classify it and start the record.
2. **Interview** - ask questions in rounds until the coverage map is complete. Log everything as you go.
3. **Decide** - lay out the options and get a decision.
4. **Write and review** - complete the record, check it and get the user's agreement.

## Phase 1 - Frame

1. Get the request in the user's words. If they gave it with `/product-d`, use it. If not, ask:
   "What feature do you want to think through, and what prompted it?"
2. Read anything linked or nearby before asking questions: tickets, docs, customer emails, existing `.specs/`
   records and plans, and the code if you are in a repo (to learn what already exists). Never ask a question that
   these sources already answer. Record what you read in Background.
3. Check for an existing record in `.specs/features/` for the same feature. If one exists, go to
   [Reopen an existing record](#reopen-an-existing-record).
4. **Classify the feature type.** Pick one from [references/scenarios.md](references/scenarios.md):
   New feature, Enhancement, Customer / sales request, Compliance / regulatory, Experiment, Internal tool,
   Platform / enabling, Removal / deprecation, Bug or feature, Exploratory.
   Read that playbook now. It tells you which questions to ask first and which trap to watch for.
5. **Pick a depth** and tell the user which one you picked and why. They can change it.

   | Depth | Use when | Typical rounds |
   |---|---|---|
   | Quick | Small, low-risk, easy to undo (copy change, small setting, minor UI tweak) | 1 to 2 |
   | Standard | Most features. Visible to users, some cost or risk | 3 to 5 |
   | Deep | Expensive, risky, hard to undo, affects pricing, legal, data or many teams | 5 or more |

6. Write the **feature statement** and get the user's agreement:
   **"For <who>, <feature> lets them <do what>, so that <outcome>."**
7. Create the record file now (see [Save](#save)) with `Status: In discovery` and `Decision: Pending`.
   Fill the header, the feature statement in What, and Background. Leave the other sections with their prompts.

Say it in one short block, for example:

> Type: Customer / sales request. Depth: Standard (visible to all customers, affects the Pro plan).
> Feature statement: "For finance admins, CSV invoice export lets them load invoices into their accounting tool,
> so that month-end close takes less time." Is that right?

## Phase 2 - Interview

### The coverage map

Track these 12 areas. Each has a state: **Unknown**, **Assumed** or **Confirmed**.
Good questions for each area are in [references/questions.md](references/questions.md).

| # | Area | You know it when you can write... | Record section |
|---|---|---|---|
| 1 | Problem | what is wrong today, for whom, and what it costs them | Why, Users and problem |
| 2 | Users and jobs | who uses it, the job they are trying to get done, and their context | Users and problem |
| 3 | Influences and evidence | what is driving this, from whom, and how strong the evidence is | Influences |
| 4 | Outcome and metrics | a primary metric, a guardrail metric, a baseline and a target | Success metrics |
| 5 | Strategic fit | which goal, OKR or strategy it serves, and why now | Why |
| 6 | Options | do nothing, at least one alternative, and whether something existing already solves it | Options considered |
| 7 | Scope | the smallest valuable version, and what is explicitly out | Scope, Out of scope |
| 8 | Experience | the core user journey and key states (empty, error, permissions, limits) | User journey, Acceptance criteria |
| 9 | Business impact | plan and pricing, revenue, support, sales, marketing, legal, data and privacy | Business impact |
| 10 | Risks and assumptions | what could go wrong, and what we believe without proof | Risks and assumptions |
| 11 | Dependencies | teams, systems, partners and dates this relies on | Dependencies |
| 12 | Launch and learning | rollout (flag, beta, percentage), comms, and when and how results are reviewed | Launch and learning |

An area is **Confirmed** only when the user said it, or agreed to your recommendation.
An area is **Assumed** when the user delegated it ("you decide"), did not know, or you are at Quick depth and the
user agreed to skip it. Every Assumed area gets a row in Risks and assumptions.

**Depth changes the order and the bar, not the map.**

- Quick: ask about areas 1, 3, 4, 6 and 7 (the ones that change the decision). Propose sensible defaults for the
  rest in one readback, and mark them Assumed when the user agrees.
- Standard: cover all 12 areas. One or two questions per area is often enough.
- Deep: cover all 12, then a second pass on 8 to 12 (experience edge cases, impact on each team, risks, launch).

### Order

Ask first about the areas where a wrong guess changes the decision most. Usually:
Problem, then Influences and evidence, then Outcome and metrics, then Options. Solution detail (Experience, Scope)
comes after the problem is clear. If the user opens with a solution ("add a button that..."), ask what it lets them
do before discussing the button.

The scenario playbook can change this order. For example, Compliance starts with the regulation and the deadline.

### How to ask

- Ask in **rounds** of 1 to 4 questions. Wait for the answers before the next round.
- Start each round with one progress line, for example:
  `Round 3 - Coverage: 6 confirmed, 2 assumed, 4 unknown. Next: metrics and options.`
- One question, one topic. Do not join two questions with "and".
- Give options when you can. Put your recommended option first with a one-line reason.
- Ask for stories and numbers, not opinions about the future. "How many customers asked for this in the last
  quarter?" beats "Do customers want this?"
- If an answer conflicts with an earlier one, say so and ask which is right. Record the result as a decision.
- If you have a question tool (for example `AskUserQuestion` in Claude Code), use it. If not, write the questions as
  a numbered list so the user can answer by number.
- Accept "I don't know" as a real answer. Record it, mark the area Assumed or add an Open question with an owner,
  and move on.

### Challenge gently

Do these once each, when the Problem is Confirmed. Be curious, not negative.

1. **Do nothing.** "What happens if we don't build this in the next 6 months?" The answer goes in Options
   considered and often shows how urgent the feature really is.
2. **Already solved?** Check whether an existing feature, setting, integration, workaround or third-party product
   already meets the need. If you are in a repo, look in the code. Ask: "<Existing thing> already does <X>. What
   does it not do for this customer?"
3. **Evidence strength.** If the main influence is one customer, one loud voice or one competitor, ask whether
   others have the same need. Record the answer and its weight.
4. **Smallest version.** "What is the smallest thing we could ship that would prove this works?"

If the user decides that something existing is enough, that is a good outcome. Record "Don't build" or
"Reuse or buy" with the reason.

### Log everything as you go

This is what makes the record trustworthy. After **every** round, update the saved file:

1. **Question log** - one row per question, in the order asked:

   | ID | Round | Question | Answer | Answered by | Date | Led to |
   |---|---|---|---|---|---|---|
   | Q7 | 3 | Should export include line items? | Yes, finance needs them for VAT | User (Head of Product) | 2026-12-08 | D4, AC3 |

   - IDs run `Q1`, `Q2`... and are never reused.
   - Write the answer as a short, faithful summary in the user's terms. Do not improve it.
   - "Answered by" is the user, or the person they quote ("Sales lead, per user"). Write "Research" for something
     you found yourself, with the source.
   - If the user skips a question, write `Skipped`. If they say "you decide", write `Delegated` and record your
     choice as a decision with Source `Recommended`.
   - "Led to" links the decisions (`D4`), acceptance criteria (`AC3`), metrics (`M1`), risks (`R2`) or open
     questions (`OQ1`) the answer fed. Write "Context" if it only informed the record.

2. **Decision register** - add a decision whenever something is settled, not only at the end:

   | ID | Decision | Options considered | Choice | Why | Source | Decided by | Date | Status |
   |---|---|---|---|---|---|---|---|---|
   | D4 | Include line items in the export? | Header only; with line items | With line items | Finance needs line-level VAT (Q7) | User | Head of Product | 2026-12-08 | Accepted |

   - IDs run `D1`, `D2`... and are never reused.
   - Source is one of `User` (they said it), `Evidence` (data or research decided it), `Convention` (a standard or
     existing pattern), or `Recommended` (your recommendation, which the user accepted).
   - Status is `Proposed` (not yet agreed), `Accepted`, `Superseded by Dn`, or `Reversed`.
   - **Never delete or rewrite a decision.** If it changes, add a new decision with the new choice and its reason,
     and set the old one to `Superseded by Dn`. This shows how the thinking moved.
   - Every decision has a **Why**. A decision without a reason is not complete.

3. Update the coverage state and any section the answers filled. Save the file.

### When to stop

Stop the interview when all of these are true:

- No area is **Unknown**.
- The user agreed to each **Assumed** area.
- The user agrees with the **readback**: 5 to 8 lines with the feature statement, who it is for, the main influence,
  the primary metric and target, the scope, and the leading option. Ask: "Is this right? What is missing?"

If the user says "that's enough", "just write it" or similar, stop at once. Mark open areas Assumed, record each
assumption with its risk, and go to Phase 3. Do not ask more questions after the user tells you to stop.

## Phase 3 - Decide

1. Write **Options considered** with at least two options. One is always **Do nothing**. Add the existing or
   third-party option if one came up, and any smaller or staged version.
2. For each option give the benefit, the cost or effort (rough: S, M, L, or the user's estimate), the main risk,
   and how well it moves the primary metric.
3. At Standard and Deep depth, add a light score. Use RICE (Reach x Impact x Confidence / Effort) if the user has
   numbers, otherwise Impact / Effort (High, Medium, Low). Mark estimates as estimates. At Quick depth, skip scoring.
4. Recommend an option, with the reason. Then ask the user to decide. The **Decision** is one of:

   | Decision | Meaning | Must also record |
   |---|---|---|
   | Build | Go ahead with the chosen option | Next steps include the plan-d hand-off |
   | Experiment first | Run a test before committing | Hypothesis, test design, success and stop rule, duration |
   | Defer | Not now | The trigger or date to revisit, and what would change the answer |
   | Don't build | No | The reason, and what we tell whoever asked |
   | Reuse or buy | Use something that exists | What, and what (if anything) needs configuring |

5. Record the final decision in the register (often as the last D-row) and set the `Decision:` header.

The decision belongs to the user (or the decision makers they name). Recommend, do not decide for them. If the user
wants to wait for someone else, set `Decision: Pending`, list the decision makers, and add an Open question with an
owner and a date.

## Phase 4 - Write and review

### Write

1. Fill every section of [template.md](template.md), with the exact headings, in the same order. A section with
   nothing to say gets one line or "None". Do not delete or rename sections.
2. Write the **Executive summary last**, once everything else is known. 5 to 8 lines that a busy person can read
   alone and then explain the feature:
   - the feature statement,
   - the problem and who has it,
   - the main influence (for example "Requested by 14 Pro customers, including Acme, £120k ARR at renewal"),
   - the decision and the one-line reason,
   - the primary success metric with its target and date,
   - the next step and who owns it.
3. Write in plain English for the whole team: short sentences, active voice, no unexplained jargon or acronyms.
   Put product and domain terms in the Glossary.
4. **Acceptance criteria** describe what the user can do, not how it is built. Give each an ID (`AC1`...), a
   SHALL or MUST statement, and at least one GIVEN / WHEN / THEN scenario. An engineer should be able to copy each
   one into a plan-d Requirement.
5. **Success metrics** need at least one **primary** metric and at least one **guardrail** metric (something that
   must not get worse). Each has a baseline, a target, a timeframe and a measurement method. If there is no baseline,
   write `Unknown - measure first` and add a Next step to instrument it. See
   [references/metrics.md](references/metrics.md).
6. **Diagrams** follow plan-d's rules: Mermaid for journeys and flows, a ```` ```text ```` wireframe for screens.
   Write "None" if a diagram would not help.
7. **Never invent** numbers, customer names, quotes, revenue or research. Write `Unknown` and add a Next step or an
   Open question to find out. Mark estimates as `Estimate` with the basis.

### Review

1. Show the record to the user. Lead with the Executive summary and the Decision register.
2. Apply their changes. A change that alters a decision becomes a new decision (supersede the old one). Log the
   review questions in the Question log too.
3. Run the [Ready check](#ready-check). Fix every gap.
4. Set `Status: Decided` when a decision is made and the ready check passes. Set `Status: Approved` only when the
   user says the decision makers have signed it off. Use `Parked` for Defer, and `Superseded` if a newer record
   replaces this one.
5. Add a row to Change history.

### Hand off

- **Build** or **Experiment first**: offer to write the technical plan with plan-d. The plan's Background links this
  record, and its Requirements start from the Acceptance criteria.
- **Defer**: suggest the user puts the revisit trigger or date in their tracker.
- **Don't build**: offer to draft a short reply to whoever asked, from the Why of the final decision.

## Save

- Save at the git root in `.specs/features/{year}-{month}-{day}-{short-name}.md`. Create the folder if missing.
- Get the date with `date +%Y-%m-%d`. Never guess it. Find the git root with `git rev-parse --show-toplevel`. If
  you are not in a git repo, use the current directory.
- `short-name` is lowercase kebab-case, five words or fewer, named after the feature (not the decision), for example
  `csv-invoice-export`.
- One feature per file. Never overwrite another record. If the name exists for a different feature, add `-2`.
- Create the file after Phase 1 and save after every interview round. If you cannot write files, keep the full
  record in your reply and update it each round.
- Owner is the user (`git config user.name`), not the AI.
- Commit `.specs/features/` with the work if the user asks you to commit. Do not gitignore it.

## Reopen an existing record

When the user wants to revisit a feature (new evidence, a changed decision, a follow-up after launch):

1. Read the whole record first.
2. Ask what has changed, and log it as the next question (continue numbering, for example `Q15`).
3. Continue all numbering: questions, decisions, acceptance criteria, metrics, risks. Never reuse an ID.
4. **Append** to Question log, Decision register and Change history. Never remove or rewrite earlier rows. A
   changed decision supersedes the old one.
5. Update the other sections so they describe the current decision. Update the Executive summary.
6. Raise `Version` (0.1 to 0.2 for small changes, 1.0 to 2.0 if the decision itself changed) and the `Date`.
7. After launch, record actual metric results in Success metrics (add an "Actual" value) and a decision about
   what to do next (keep, iterate, roll back, remove).

## Ready check

The record is ready only when:

- [ ] Every template heading is present, in order, with the exact name. Empty sections say "None".
- [ ] The Executive summary is 5 to 8 lines and states the feature, problem, main influence, decision, primary
      metric with target, and next step.
- [ ] What, Why and Background come straight after the Executive summary, in that order.
- [ ] The user agreed to the feature statement.
- [ ] Every influence has a type, a source and a weight. Customer requests name the customer or segment and count.
- [ ] Success metrics have at least one primary and one guardrail metric, each with baseline, target, timeframe
      and method.
- [ ] Options considered has at least two options, including Do nothing.
- [ ] Every decision has options, a choice, a why, a source, who decided, a date and a status. Changed decisions are
      superseded, not deleted.
- [ ] Every question asked is in the Question log, with its answer and what it led to.
- [ ] Every acceptance criterion has an ID, a SHALL or MUST statement and a GIVEN / WHEN / THEN scenario.
- [ ] Every Assumed area has a row in Risks and assumptions.
- [ ] Open questions is "None", or each one has an owner and a date.
- [ ] No invented numbers, names or quotes. Unknowns say `Unknown` with a next step.
- [ ] Saved as `.specs/features/YYYY-MM-DD-short-name.md` using today's date.
- [ ] The user reviewed it.

## Ground rules

- **Problem before solution.** Understand who hurts and why before you discuss screens and buttons.
- **The decision belongs to the user.** Recommend clearly, then let them decide. Record what they chose, even if you
  recommended something else.
- **Saying no is a valid outcome.** Don't build, Defer and Reuse are good results when the evidence supports them.
- **Ask, do not guess.** A question costs less than a wrong decision. But stop when the user says stop.
- **Show the reason.** A reader must see why each decision was made without the conversation.
- **Keep the trail.** Log every question and decision. Never delete history; supersede it.
- **Be honest.** Mark estimates, assumptions and general knowledge. Never invent data, customers or quotes.
