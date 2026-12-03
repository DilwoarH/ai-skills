---
name: design-ideas
description: Research design inspiration and make reasoned UI/UX/visual design decisions. Searches Dribbble, Behance, Mobbin, Awwwards and other galleries for real-world examples, checks official guidance (Apple Human Interface Guidelines, Material Design, Fluent, Carbon, GOV.UK, WCAG), then weighs the options against design principles and recommends a direction with trade-offs. Use when the user asks for design ideas, inspiration, references, moodboards, "how do other apps do X", "which layout/pattern/colour/type should I use", or wants help choosing between design options for a screen, component, flow, brand or landing page.
---

# Design Ideas

Help the user make a design decision they can defend. Inspiration is the input; a clear, reasoned recommendation is the output.

The job has three parts, and all three matter:
1. **Look** — gather real examples of how others have solved this (galleries, shipped products).
2. **Check** — see what the platform and accessibility guidance says (HIG, Material, WCAG…).
3. **Think** — compare options against the user's goals and design principles, then recommend.

Skipping step 3 just produces a pile of screenshots. Skipping step 1 or 2 produces opinions with no evidence.

## Step 1 — Frame the decision

Before searching, pin down the points below. Infer what you can from the request and codebase. Ask a question only when the answer would change the recommendation entirely, and ask at most 1–2. Otherwise don't stall: state your assumptions at the top of the answer and invite the user to correct them.

- **What is being designed**: screen, component, flow, brand element, marketing page, icon, etc.
- **The decision**: what's actually undecided? ("tab bar vs. sidebar", "how to show pricing tiers", "what visual direction for onboarding")
- **Platform & constraints**: iOS / Android / web / desktop; existing design system or brand; tech stack if it's in a repo.
- **Audience & goal**: who uses it and what success looks like (conversion, speed, clarity, delight, trust).
- **Tone**: any adjectives the user gives (minimal, playful, premium, editorial…).

If the user is working in a codebase, glance at existing styles/tokens/components first so recommendations fit what's there.

Write the decision as one sentence, e.g. *"Choose a navigation pattern for a 5-section iOS fitness app used one-handed mid-workout."* Every later step serves that sentence.

## Step 2 — Gather inspiration (Look)

Read `references/sources.md` for the full source list and search recipes. In short:

- **Concept galleries** (Dribbble, Behance) — good for visual direction, mood, styling. Treat as aspirational: many shots are never shipped and ignore real constraints.
- **Shipped-product libraries** (Mobbin, Page Flows, Screenlane, Land-book, Godly, Awwwards, Lapa Ninja, SaaS Landing Page) — better evidence for patterns, because real products had to work.
- **Live products** — the best evidence of all. Name well-known apps that solve the same problem.

How to search:
- Run several WebSearch queries in parallel. `site:` filters work well for Dribbble, but are often ignored for Behance and Mobbin, so also search by project title or topic phrase ("habit tracker app case study behance").
- **Know what each site lets you reach** (see the access table in `references/sources.md`):
  - **Dribbble** pages are JavaScript-rendered, so WebFetch returns them empty. Use the built-in browser (`get_page_text` plus a screenshot) if the session has one. Otherwise use the search snippets.
  - **Behance and Mobbin** usually return a hard 403, even in a browser. Don't retry. Get shipped-product evidence elsewhere: App Store listings, screensdesign.com, and reviews (MacStories, The Sweet Setup).
  - In a browser, decline non-essential cookies on any banner.
- Aim for **6–12 strong references** from at least 3 different sites or publishers, mixing concept and shipped work. Each distinct site counts as one source, and App Store listings count as one too. Quality over volume.
- For each reference capture: link, source, what it does well, and the specific idea worth borrowing.

**Label your evidence** on every reference and claim:
- **[seen]**: you fetched or viewed the page in this session.
- **[snippet]**: you only saw the search-result text.
- **[knowledge]**: general knowledge, with no page fetched.

Never present a reference you didn't actually find, and never label something [seen] if the fetch came back empty. A WebFetch summary of an empty page can fill the gap from the model's own knowledge, so treat it as [knowledge].

## Step 3 — Check the guidance (Check)

Read `references/guidelines.md` for the list. Pull the parts relevant to the decision:

- **Platform**: Apple HIG for Apple platforms, Material 3 for Android, Fluent for Windows, platform conventions for web.
- **Design systems with good pattern docs**: IBM Carbon, Atlassian, Shopify Polaris, GOV.UK, Salesforce Lightning — useful precedent even off-platform.
- **Service and design standards**: the GDS Service Standard and government design principles. Use them for any product, not only public-sector ones: they test whether a direction meets the whole user need, works for everyone and can be measured.
- **Accessibility**: WCAG 2.2 (contrast, target size, focus, motion), plus platform accessibility guidance.
- **Research**: Nielsen Norman Group and Baymard for evidence on usability and e-commerce patterns.

Cite the specific guidance (with link) that supports or rules out an option. Fetch the page when you can so the citation is current.

**Apple HIG pages are JavaScript-rendered, so WebFetch returns them empty.** Fetch the JSON version instead, e.g. with `curl -s`:
`https://developer.apple.com/tutorials/data/design/human-interface-guidelines/<page>.json`
Here `<page>` is the last part of the HIG URL (`layout`, `accessibility`, `tab-bars`, `widgets`…). The JSON includes the full text and a change log with dates. Link users to the normal `https://developer.apple.com/design/human-interface-guidelines/<page>` URL.

## Step 4 — Synthesise and decide (Think)

Read `references/decision-making.md` for frameworks. Then:

1. **Cluster** the references into 2–4 distinct **directions** (not 12 separate ideas). Name each direction.
2. **Evaluate** each direction against:
   - The user's goal and audience (from Step 1)
   - Platform guidance and conventions (Step 3)
   - Core principles: hierarchy, consistency, affordance, feedback, accessibility, cognitive load
   - The Service Standard check in `references/decision-making.md` (user need, whole problem, simple, for everyone, measurable)
   - Practical cost: build effort, fit with existing design system, maintenance
3. **Recommend one** direction and say why. Be decisive; mention when another option would win instead ("pick B if you expect more than 5 sections").
4. **Make it concrete**: specific layout, spacing, type scale, colour roles, states, motion — enough to start building or sketching.

## Step 5 — Present

**Length:**
- A narrow question ("tab bar or sidebar?") gets a few paragraphs.
- A broad "give me ideas" request gets a main body of about 800–1,200 words, up to "Make it real".
- Put long reference tables and detailed specs in an **Appendix** after the main body. The reader should be able to stop after the Recommendation and still have the answer.

Use this structure:

```markdown
## Assumptions            (only if you had to assume things; 3–5 bullets)

## The decision
<one sentence>

## What others do
<grouped references, each: link · source · [seen]/[snippet]/[knowledge] · the idea worth borrowing>
<one line on the common pattern across sources>

## What the guidelines say
<key points with links>

## Options
| Direction | Strengths | Weaknesses | Best when |
|---|---|---|---|
<a weighted-score table is optional; if shown, note it's a thinking aid, not a measurement>

## Recommendation
<chosen direction, reasoning, and the condition that would change it>

## Make it real
<concrete specs: layout, type, colour, spacing, states, motion, accessibility checks>

## Open questions / test it
<what to validate with users or a quick prototype>

## Sources
<every URL cited>

## Appendix   (optional: full reference tables, detailed specs)
```

End with a one-line offer to build something visual: a moodboard, a side-by-side comparison, or an HTML mock-up of the recommended direction. Don't build it unasked.

## Ground rules

- **Borrow ideas, not designs.** Recommend patterns and principles; don't suggest copying someone's specific artwork, brand or layout wholesale. Credit sources by link.
- **Shipped beats shiny.** When concept shots and shipped products disagree, give more weight to what's in production, and say so.
- **Conventions are a feature.** Departing from platform conventions needs a reason the user would agree with.
- **Accessibility isn't optional.** Flag any option that fails contrast, target size or motion guidance.
- **Be honest about evidence.** Use the [seen]/[snippet]/[knowledge] labels, and make clear which parts are your own judgement.
- **Stay current.** Design trends move fast; prefer recent examples and the latest version of guidelines (check the page date when visible).
