---
name: user-guide-generator
description: Generate and maintain end-user documentation (user guides, help pages) for every app in a repo, then add rules so docs stay current. Use when the user types /user-guide-generator or asks to "write user docs", "create a user guide", "document this app for users", "add help pages", "set up a docs site", "add a /docs page", "our docs are out of date", "document this legacy app", or "update the docs for this feature". Works on greenfield and legacy codebases, single apps and monorepos. Finds each app, detects any existing docs standard (or proposes one and lets the user choose), lets the user choose between a /docs route in each frontend app or one central docs site, writes task-based pages from the real code, and adds rules to CLAUDE.md, AGENTS.md and other AI rule files, the PR template and optionally CI so every new or changed feature ships with docs.
---

# User Guide Generator

Write the user guide that the people who use the apps need, from what the code actually does, and set the repo up
so the guide never falls behind again.

The output has three parts, and all three matter:

1. **The guide** - task-based pages for each app, written to a documentation standard.
2. **The delivery** - somewhere users can read it: a `/docs` route in each frontend app, or one central docs site.
3. **The rules** - instructions in the repo (AI rule files, PR template, optional CI check) so that every feature that
   is added or changed ships with its docs.

Without part 3 the guide is out of date within a month. Do not skip it.

## Modes

Pick the mode from the request and what you find in Step 1. Tell the user which mode you are in.

| Mode | When | What you do |
|---|---|---|
| **Set up** (greenfield) | No user docs yet, codebase is new or small | Full run: Steps 1-8 |
| **Set up** (legacy) | No user docs, or old docs, and a large or old codebase | Full run, with the legacy method in Step 4. Documents in priority batches. |
| **Adopt** | Docs exist but follow no standard, or are scattered | Audit existing pages, agree a standard, migrate them into it, fill gaps |
| **Update** | `.user-guide/config.yml` exists and a feature was added, changed or removed | Step 9 only |
| **Audit** | User asks "are the docs up to date?" or "what is missing?" | Step 10 only |

If `.user-guide/config.yml` exists, the repo is already set up. Do not ask the set-up questions again. Use Update or
Audit, or ask the user what they want to change.

## Step 1 - Discover

Read before you ask. Do not ask a question that the repo can answer.

1. **Find the apps.** Check workspace files (`package.json` workspaces, `pnpm-workspace.yaml`, `turbo.json`,
   `nx.json`, `lerna.json`, `go.work`, `Cargo.toml` workspaces), and folders like `apps/`, `packages/`, `services/`,
   `frontend/`, `web/`. A single-app repo has one app: the root.
2. **Classify each app.** Frontend (users see it), backend or API (users do not see it directly), library, or tooling.
   Note the framework and router (Next.js, Nuxt, SvelteKit, Remix, Astro, Vite + React/Vue, Angular, Rails, Django,
   Laravel and so on), and who uses it (public, customers, staff, admins).
   The user guide is for **frontend apps**. Backend features that users notice (emails, exports, limits) are
   documented in the frontend app where users meet them. Do not write API reference docs here unless the user asks.
3. **Find existing docs.** `docs/`, `documentation/`, `help/`, `guide/`, `*.md` and `*.mdx` outside `node_modules`,
   docs tools (`docusaurus.config.*`, `astro.config.*` with Starlight, `mkdocs.yml`, `.vitepress/`, `book.toml`,
   `config.rb` from tech-docs-template), help routes in the apps (`/help`, `/docs`, `/support`), in-app help text and
   tooltips, Storybook, and links to an external wiki or help centre in the README.
4. **Find an existing standard.** A style guide or contributing guide for docs, a `.vale.ini`, markdownlint config,
   page templates, or a consistent structure in existing pages. If the team follows one, it is the standard. Do not
   replace it.
5. **Find the rule files.** `CLAUDE.md`, `AGENTS.md`, `.cursor/rules/`, `.cursorrules`, `.windsurf/rules/`,
   `.github/copilot-instructions.md`, `.github/instructions/`, `.github/pull_request_template.md`, CI workflows.
6. **Size the job.** Count routes or screens for each frontend app. More than about 30 screens, or code older than a
   few years with little docs, means legacy mode.

In a monorepo with many apps, and if you can start subagents, discover each app in a separate subagent and keep only
the summary.

Then give the user a short summary: the apps, what docs exist, any standard you found, the mode, and the size.

## Step 2 - Decide

Ask the decisions below in one round. Use `AskUserQuestion` if you have it; otherwise a numbered list. Put your
recommendation first, with one line on why. Skip any question that Step 1 already answered.

1. **Standard** - only if no standard exists. Offer 2-3 options from
   [references/standards.md](references/standards.md), chosen for this repo's audience. The default recommendation is
   **Diátaxis structure + a plain-English style guide** (GOV.UK style for public and government services, Google
   developer style for technical products, Microsoft style for business software).
   If a standard exists, tell the user what you found and ask only whether to fill any gaps in it.
2. **Delivery** - always ask. Read [references/delivery.md](references/delivery.md) and give the trade-off in one
   line each:
   - **A `/docs` route in each frontend app** - users get help inside the product, it matches the app's look, and docs
     ship with the code. Best when apps have different users.
   - **One central docs site** - one place to search everything, one design, one build. Best when the same people
     use several apps, or for a public help centre. Ask whether it is a folder in this repo (recommended: docs and
     code change in the same PR) or a separate repo.
3. **Scope** - which apps to document now (default: all frontend apps). In legacy mode, also ask for the 3-5 most
   important user journeys, or where support questions come from.
4. **Audience** - only if not clear from the code: who reads the guide for each app, and how technical they are.
5. **CI check** - whether to add a CI check that fails a PR when an app changes and its docs do not (with a
   `no-docs-needed` label to skip). Recommend it for teams; it changes how the team works, so it is the user's choice.

Record the answers in `.user-guide/config.yml` (format in [references/rules.md](references/rules.md)). This file is
how later runs, and other people's AI tools, know the decisions.

## Step 3 - Write the standard

Write `.user-guide/standard.md`: the chosen structure, style guide, page types, templates, quality bar and the
"definition of done" for a docs change. Start from the matching section of
[references/standards.md](references/standards.md) and add anything from the user's existing guide. Keep it to one or
two screens; link to the full external style guide rather than copying it.

If an existing standard lives somewhere else, `standard.md` links to it and lists only what it adds.

## Step 4 - Build the feature inventory

The inventory is the list of everything a user can do in each app. It drives the information architecture, shows
coverage, and is the backlog for legacy apps. Save it as `.user-guide/inventory.md`:

```markdown
| App | Feature (user task) | Who | Entry point | Doc page | Status | Verified |
|---|---|---|---|---|---|---|
| web | Export a report as CSV | Editors | `/reports` → Export | how-to/export-a-report.md | Documented | 2026-12-08 @ a1b2c3d |
```

Status is one of: **Documented**, **Draft** (written, needs a human check), **Needs check** (behaviour not clear from
the code), **Missing**, **Stale** (page exists but the code changed), **Out of scope** (with reason).

Name features as **user tasks** ("Invite a team member"), not as components ("InviteModal").

**Greenfield:** read the routes, navigation, pages and forms. Usually this is enough.

**Legacy:** read [references/legacy.md](references/legacy.md). In short: mine routes, menus, locale/i18n files, e2e
tests, feature flags, permissions and old docs; audit any existing pages against the code; then put the user's
priority journeys in batch 1. Document batch 1 fully before you start batch 2. Everything else stays in the inventory
as **Missing**, so the gap is visible and nothing is silently skipped.

Show the inventory (or batch 1) to the user before you write pages. Ask if anything is missing or should be left out.

## Step 5 - Plan the information architecture

For each app, plan the pages with the Diátaxis types (or the types of the existing standard):

- **Get started** (tutorial) - one page that takes a new user from nothing to their first success.
- **How-to guides** - one page per task in the inventory. Most of the guide is here.
- **Reference** - screens, settings, fields, roles and permissions, limits, glossary.
- **Explanation** - only for concepts that users must understand to succeed (for example, how billing cycles work).
- **Troubleshooting** - by symptom, from error messages in the code and known support questions.
- **What's new** - optional; user-facing release notes.

Group how-to guides by user goal, not by screen or code module. Order the navigation by how often users need each
page. Use the user's words for headings (from the UI and locale files), not internal names.

## Step 6 - Write the pages

Use the templates in [templates/](templates/) and follow [references/ux-writing.md](references/ux-writing.md). The
rules that matter most:

- **Write from the code, never from a guess.** Every step, label, limit and message must come from the code or from
  running the app. Use the exact UI label, in bold: Select **Save changes**. If you cannot confirm behaviour, mark the
  row **Needs check** and add the question to the page as a reviewer note. Never invent a feature, a limit or a
  setting.
- **One task per page. Title it as the task**, starting with a verb: "Export a report", not "Reports" or
  "How to export a report".
- **Front-load.** The first sentence says what the page helps you do. Put who can do it and what you need before the
  steps.
- **Numbered steps, one action each.** Say where, then what: "In **Settings**, select **Team**." End with what the
  user sees when it worked.
- **Plain English.** Short sentences, common words, active voice, "you". Explain each term the first time, or link to
  the glossary.
- **Accessible.** Real headings in order, descriptive link text, alt text for every image, no meaning carried by
  colour or position alone ("the green button on the right").
- **Screenshots only where they help** (a busy screen, a hard-to-find control). If you can run the app (use the `run`
  skill or a browser tool if present), capture them with test data and no real personal data. If not, leave an HTML
  comment placeholder describing the shot and list it in the report. Text must make sense without the image.
- **Role-specific content** gets a clear label at the top: "Only admins can do this."
- Add `last_reviewed` and the commit to each page's front matter, matching the inventory.

In a monorepo, and if you can start subagents, write each app's pages in a separate subagent. Give it the standard,
the templates, and that app's inventory rows.

## Step 7 - Deliver

Set up the delivery the user chose. Follow [references/delivery.md](references/delivery.md) for the framework.

- **Per-app `/docs` route:** add the smallest change that works: one route (catch-all for pages), the app's existing
  layout and design system, Markdown/MDX content in the app (for example `apps/web/content/docs/`), a sidebar from the
  IA, search if the app has a search pattern. The docs route must not need sign-in, unless the whole app is private
  and the user agrees: people with sign-in problems need help too. Add contextual help links from the matching
  screens to their pages if the app has a place for them (ask first; this changes app UI).
- **Central site:** scaffold the chosen generator in `docs-site/` (or the separate repo), one section per app, shared
  search, and a link from each app's help menu or footer to its section.

Do not restructure the app or upgrade dependencies to fit the docs. If the framework makes a route hard, tell the
user and propose the central option or a static folder served by the app.

## Step 8 - Install the rules

Follow [references/rules.md](references/rules.md). In short:

1. Add the docs rule block to **every rule file that exists** (`CLAUDE.md`, `AGENTS.md`, Cursor, Windsurf, Copilot).
   If none exists, create `AGENTS.md` with the block, and a `CLAUDE.md` that imports it with `@AGENTS.md`.
   Wrap the block in `<!-- user-guide-generator:start -->` / `<!-- user-guide-generator:end -->` so later runs
   replace it instead of adding a copy. Do not change anything outside the markers.
2. Add a docs checklist item to the PR template (create `.github/pull_request_template.md` if the repo uses GitHub and
   has none).
3. If the user said yes to CI: copy [scripts/check-docs.sh](scripts/check-docs.sh) to `.user-guide/check-docs.sh`
   and add the workflow from the reference, with this repo's app and docs paths.
4. Link `.user-guide/standard.md` from the root README's contributing or docs section.

## Step 9 - Update mode (a feature was added, changed or removed)

This is what the rules ask every later change to do. Use it when the config exists and there is a code change.

1. Read `.user-guide/config.yml`, `standard.md` and `inventory.md`.
2. Get the change: the current diff (`git diff` against the base branch), or the feature the user describes.
3. Map changed files to apps with the config. Ignore changes that users cannot see (refactors, tests, internal
   tooling) and say so.
4. For each user-visible change:
   - **Added:** add inventory rows, write the new pages, add them to the navigation.
   - **Changed:** find affected pages: search the docs for the old labels, routes, messages and setting names from the
     diff. Update steps, labels and screenshots.
   - **Removed:** delete or redirect the page, remove links to it, update the inventory.
5. Update `last_reviewed` and the inventory **Verified** column. Add a What's new entry if the app has one.
6. Build the docs and check links (Step 11).

## Step 10 - Audit mode

1. For each inventory row, check the entry point still exists and the labels on the page still appear in the code
   (search the source and locale files). Mark mismatches **Stale**.
2. Find features in the code that are not in the inventory (new routes, menu items, flags) and add them as **Missing**.
3. Report coverage per app (Documented / total in scope), the stale pages, and the top gaps. Offer to fix them in
   Update mode.

## Step 11 - Verify

Do not report the work as done until these pass:

- [ ] The docs build without errors and warnings (the app's build for `/docs`, or the docs site build).
- [ ] No broken internal links. Use the generator's link check if it has one; otherwise check links between pages.
- [ ] Every bold UI label on every page appears in the app source or locale files. List any that do not.
- [ ] You opened the docs in a browser (if you have one) at desktop and phone width: navigation works, pages render.
- [ ] Every in-scope inventory row is Documented, Draft or Needs check, with a reason for each that is not Documented.
- [ ] The rule block is in every rule file, the PR template has the docs item, and the CI check (if chosen) runs.

## Report

End with a short report:

- Mode, standard and delivery chosen, and where the decisions are recorded.
- Per app: pages written, coverage (for example "18 of 24 tasks"), and the docs URL or path.
- **Needs check** items as questions for the user, grouped by app.
- Screenshot placeholders left, if any.
- Rule files, PR template and CI changes.
- For legacy runs: what batch 2 contains, so the user can ask you to continue.

## Ground rules

- **The code is the source of truth.** Old docs, comments and READMEs can be wrong. When they disagree with the code,
  the code wins; note the difference.
- **Never invent behaviour.** A wrong help page is worse than a missing one: users follow it and fail.
- **Write for the user, not the developer.** No component names, file paths, or internal jargon in user pages.
- **Ask, do not assume, about the three big choices:** the standard (if none exists), the delivery, and the CI check.
- **Respect what exists.** An existing standard, docs tool or help centre stays, unless the user says to replace it.
- **Keep app changes small.** Add docs; do not refactor the app to make room for them.
- **No real personal data** in examples or screenshots. Use clearly fake data (for example `jane@example.com`).
