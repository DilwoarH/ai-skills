---
name: byd
description: Build Your Dreams. Use when the user types /byd, says "build your dreams", or has an idea, dream or rough concept they want to turn into a proposal ("I have an idea for...", "help me spec this out", "turn this into a proposal", "what would it take to build X"). Interviews the user with focused questions until the idea is fully clear, then writes a ready-to-propose specification in ASD-STE100 Simplified Technical English that follows established conventions and explains the reason for every decision. Use it while the idea is still vague. When the user already knows what to build and wants an implementation plan, use plan-d instead. For a decision about one feature of an existing product, use product-d.
---

# byd - Build Your Dreams

Turn an idea into a proposal that a reader can approve.
The user imagines the solution. You ask questions until you know exactly what they want.
Then you write a specification that they can review and send to the people who decide.

The work has four phases. Do them in this order:

1. **Listen** - get the dream in the user's own words.
2. **Interview** - ask questions until every area of the coverage map is clear.
3. **Research** - find the conventions that apply, and the facts that you can find without the user.
4. **Write and review** - write the proposal in STE, then review it with the user until it is ready.

Do not write the proposal before the interview is complete. A proposal that is based on guesses is not ready to propose.

## Phase 1 - Listen

1. If the user gave the idea with `/byd`, use it. If not, ask one open question:
   "Tell me about the solution you imagine. What does it do, and for whom?"
2. Do not interrupt with details yet. Let the user describe the full idea.
3. Write the idea back as one sentence, in this form:
   **"A <thing> that lets <who> <do what>, so that <outcome>."**
4. Ask the user if the sentence is correct. Change it until they agree. This sentence is the **dream statement**.
   All later work must agree with it.

If you are in a codebase or the user gave files, links or documents, read them now.
Do not ask a question that these sources already answer.

## Phase 2 - Interview

### The coverage map

Track these 12 areas. Each area has a state: **Unknown**, **Assumed** or **Confirmed**.
See [references/questions.md](references/questions.md) for good questions for each area.

| # | Area | You know it when you can write... |
|---|---|---|
| 1 | Problem | what is wrong today, who has the problem, and what it costs them |
| 2 | Users | each type of user, their skill level and their context of use |
| 3 | Outcome | what success looks like, with at least one measurable target |
| 4 | Core journey | the main steps a user does, from start to finish |
| 5 | Scope | what is in the first version, and what is not |
| 6 | Features and rules | each function, its inputs, its outputs and its business rules |
| 7 | Data | what data the solution keeps, where it comes from and who owns it |
| 8 | Integrations | the other systems, services or people that the solution connects to |
| 9 | Quality needs | security, privacy, accessibility, performance, reliability and legal needs |
| 10 | Constraints | budget, time, team, technology, platform and policy limits |
| 11 | Risks | what can go wrong, and what the user will do about it |
| 12 | Audience | who will read and approve the proposal, and what they need to decide |

An area is **Confirmed** only when the user said it, or the user agreed to your recommendation.
An area is **Assumed** when the user told you to decide, or said "I do not know". Write each assumption down.

### How to ask

- Ask in **rounds**. Each round has 1 to 4 questions. Wait for the answers before the next round.
- Start each round with one line of progress, for example: `Coverage: 5 confirmed, 2 assumed, 5 unknown.`
- Ask first about the area where an incorrect guess has the largest effect. Usually this is Problem, Users and Outcome.
- One question has one topic. Do not join two questions with "and".
- Give options when you can. Put your recommended option first, and give one line about why.
  Base the recommendation on a convention when one exists (for example: "Most booking apps use email sign-in
  because it does not need a password").
- Ask for examples. "Tell me about the last time this problem happened" gives better facts than "Is this a problem?"
- Do not ask leading questions. Do not ask a question that the codebase, the documents or a web search can answer.
- If an answer is not clear or does not agree with an earlier answer, tell the user and ask again.
- If your tool has a question tool (for example `AskUserQuestion` in Claude Code), use it. If not, write the
  questions as a numbered list so the user can answer by number.

### Challenge with similar products

When you can, find products that already solve the same problem, and ask the user about them.
This helps the user find what makes their idea different, or find that a product they can buy or use is sufficient.

1. Do this after the Problem and Users areas are **Confirmed**. Then you know what to compare.
2. Find 2 to 3 similar products. If you have web search, use it. If not, use products that you know, and say that
   this is general knowledge. Do not invent a product or a feature.
3. Ask about them in one round, as one of the round's questions. Be curious, not negative. For example:
   "Calendly and Doodle already let people choose a time. What do they not do for you?"
   or "Is there something in <product> that you want to keep, or that you want to avoid?"
4. Ask about similar products one time, or two times when a new product becomes important. Do not ask again if the
   user explains the difference. Do not use the challenge to change the dream.
5. Record the answers:
   - The difference that the user gives goes in the Proposed solution and the Decisions sections.
   - Each similar product goes in Alternatives considered, with the reason that the user did not select it.
   - If the user decides that an existing product is sufficient, that is a good result. Tell them so, and offer to
     write the proposal for that product.

If no similar product exists, tell the user. This is useful to the readers of the proposal too.

### When to stop

Stop the interview when all of these are true:

- No area is **Unknown**.
- The user agreed to each **Assumed** area.
- You can give the **readback** and the user agrees with it.

The **readback** is a summary of 5 to 10 lines: the dream statement, the users, the core journey, the scope and the
success target. Give it to the user and ask: "Is this what you want? What is missing or incorrect?"
If the user changes something, update the map and ask again.

If the user says "that is enough" or "you decide", stop. Mark each open area **Assumed**, use the convention as the
answer, and record it in the Assumptions section. Do not ask more questions after the user tells you to stop.

## Phase 3 - Research

Find the conventions that apply to this solution before you write. A convention is a standard, a guideline or a
common practice that readers expect. A proposal that follows conventions is easier to approve, because readers
do not have to learn a new approach.

1. **In the codebase or organisation**: existing patterns, design systems, naming, architecture and earlier
   decisions (ADRs, `.specs/`, RFCs). These have the highest priority.
2. **In the domain**: industry standards and platform guidelines, for example WCAG 2.2 for accessibility,
   GDPR or other privacy law for personal data, OWASP for security, Apple HIG or Material Design for apps,
   PCI DSS for payments.
3. **In common products**: how well-known products solve the same problem. Start from the similar products of the
   interview. Find the patterns that users of those products expect.
4. **In platforms that you can reuse**: for each common function (payments, sign-in, email, text messages, forms,
   address lookup), find a platform that already does it. For UK government, use the government platforms, for
   example GOV.UK Pay, GOV.UK Notify and GOV.UK One Login. For other projects, use a product, for example Stripe
   for payments. Read [references/reuse.md](references/reuse.md). Tell the user what each platform saves.

If you have web search, use it and cite the source. If not, mark the item as general knowledge.
Read [references/conventions.md](references/conventions.md) for the document conventions that the proposal uses.

For each decision, record:

- the options that you considered,
- the convention that applies, if there is one,
- the option that you selected, and **why**,
- the **source** of the decision: `User`, `Convention` or `Recommended` (your recommendation, which the user accepted).

If a decision does not follow a convention, the proposal must say this and give the reason.

## Phase 4 - Write and review

### Write

1. Start from [template.md](template.md). See [example.md](example.md) for a completed example.
   Use all sections, with the exact headings, in the same order. If a section has no content, write "None".
2. Write all text in ASD-STE100 Simplified Technical English. Read [references/ste100.md](references/ste100.md)
   before you write. The most important rules are:
   - Procedural sentences: 20 words or fewer. Descriptive sentences: 25 words or fewer.
   - Paragraphs: 6 sentences or fewer. One topic in each paragraph.
   - Use the active voice. Use simple tenses (present, past, future).
   - Use one word for one meaning. Use the same term for the same thing in all of the document.
   - Do not use phrasal verbs, contractions or noun clusters of more than 3 words.
   - Define each technical name in the Glossary.
3. Every requirement must be testable. Use the keywords MUST, MUST NOT, SHOULD and MAY (RFC 2119). Give each
   requirement an ID (`R1`, `R2`...) and at least one scenario in GIVEN / WHEN / THEN form.
4. Every decision in the Decisions section must have a "Why". A decision with no reason is not complete.
5. Do not add features, numbers or facts that the user did not give, the research did not find, or the user did not
   accept. If you must estimate, write "Estimate" and give the basis.

### Save

- If you can write files, save the proposal at the git root as
  `.specs/proposals/{year}-{month}-{day}-{short-name}.md`. Get the date with `date +%Y-%m-%d`. Do not guess it.
  Find the git root with `git rev-parse --show-toplevel`. If there is no git repo, use the current directory.
- `short-name` is lowercase kebab-case, 5 words or fewer. Do not overwrite a file. If the name exists, add `-2`.
- If you cannot write files, give the full proposal in your reply as one Markdown document.

### Review

1. Show the proposal to the user. Ask them to review it, and to tell you what to change.
2. Make the changes. Each change that alters a decision goes in the Decisions section with its reason.
3. Do the STE check and the ready check below. Fix all problems before you set the status.
4. Set `Status: Ready to propose` only when the user agrees and the ready check passes.

When the proposal is approved and the user wants to build it, offer to make an implementation plan with plan-d.
Link the proposal in the plan's Background section.

## STE check

Read the document again, sentence by sentence. Make sure that:

- [ ] No procedural sentence has more than 20 words. No descriptive sentence has more than 25 words.
- [ ] No paragraph has more than 6 sentences.
- [ ] There are no passive sentences that you can make active.
- [ ] There are no `-ing` verb forms, except in technical names (for example "Booking ID").
- [ ] There are no phrasal verbs ("set up", "carry out", "look into") and no contractions ("don't").
- [ ] Each term has one meaning and is the same in all places. Technical names are in the Glossary.
- [ ] Words from the replacement list in [references/ste100.md](references/ste100.md) are replaced.

## Ready check

The proposal is ready to propose only when:

- [ ] The dream statement is the first line of the Summary, and the user agreed to it.
- [ ] All sections of the template are present, in order, with the exact headings.
- [ ] Each requirement has an ID, a keyword (MUST, SHOULD, MAY), a scenario and a success measure or test.
- [ ] Each decision has options, a selection, a reason and a source.
- [ ] Each convention that the proposal does not follow has a reason.
- [ ] Each assumption has a risk if it is incorrect, and the user agreed to it.
- [ ] "Do nothing" is one of the Alternatives considered.
- [ ] Each similar product from the interview is in Alternatives considered, with a reason. Or the proposal says
      that there is no similar product.
- [ ] Each common function uses an existing platform, or the Decisions section gives the reason to build it.
- [ ] Open questions is "None", or each question has an owner and a date.
- [ ] The STE check passed.
- [ ] The user reviewed the document and agreed that it is ready.

## Ground rules

- **The dream belongs to the user.** Do not change the idea into a different idea. If you think a different approach
  is better, say so, give the reason and let the user decide. Record the decision.
- **Challenge gently.** Ask how the idea is different from similar products, to make the idea stronger. Do not
  argue against the idea.
- **Reuse before you build.** Use an existing platform for a common function, for example GOV.UK Pay or Stripe for
  payments. Build a new one only when there is a reason, and write the reason.
- **Ask, do not guess.** A question costs less than a proposal that is incorrect.
- **Conventions first.** Follow the convention unless there is a reason not to. Write the reason.
- **Show the reason.** A reader must be able to see why each decision was made, without the conversation.
- **Be honest.** Mark estimates, assumptions and general knowledge. Do not invent data, quotes or sources.
