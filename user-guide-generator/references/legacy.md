# Legacy codebases

Legacy apps have many screens, little or wrong documentation, and behaviour that only the code knows. The aim is not
to document everything in one run. The aim is to document the most important tasks correctly, and make every gap
visible so the team can close it over time.

## 1. Agree priorities with the user

Ask (one round):

- The 3-5 user journeys that matter most (most used, most money, most support questions).
- Where support questions come from: a help desk, an inbox, an FAQ. If the user can share common questions, they
  become troubleshooting pages.
- Any features that are being retired. Do not document them.
- Any analytics (page views per route) the user can share. Use it to order the backlog.

## 2. Mine the code for features

Use several sources. Each one catches what others miss.

| Source | What it tells you |
|---|---|
| Router config, route files, controllers | Every screen and its URL |
| Navigation, menus, sidebars, tab bars | What users can reach, and the words they see |
| Locale / i18n files (`en.json`, `*.yml`, `.po`) | Exact UI labels, button text, error messages. Best source of user words. |
| Forms and validation | Fields, rules, limits, error messages |
| Permissions, roles, policies, guards | Who can do what |
| Feature flags and config | What is on, off, or only for some customers |
| End-to-end tests (Playwright, Cypress, Selenium, Capybara) | Real user journeys, step by step |
| Email, SMS and notification templates | What users receive and when |
| Scheduled jobs and exports | Things users notice but do not start (reports, reminders) |
| Existing help text, tooltips, empty states, onboarding | What the team already tells users |
| CHANGELOG, release notes, issue tracker, old wiki | History and known problems |

Write each feature as a user task in the inventory, with its entry point.

If you can run the app (the `run` skill, a browser tool, or the repo's dev server with seed data), walk the priority
journeys. Running the app beats reading the code for exact steps and screenshots.

## 3. Audit existing docs

For every existing page:

1. Map it to inventory rows.
2. Check it against the code: do the labels, routes and steps still exist?
3. Classify: **Keep** (correct, fits the standard), **Update** (correct topic, wrong details or format), **Merge**
   (duplicate), **Delete** (feature gone). Ask before deleting.
4. Move kept and updated pages into the new structure. Keep old URLs working with redirects if they were public.

## 4. Handle uncertainty honestly

Legacy code has dead paths, flags and special cases. When behaviour is not clear:

- Do not guess. Mark the row **Needs check** and write the question in the page as a reviewer note:
  `<!-- REVIEW: Is the 10 MB upload limit also applied on the mobile app? See UploadService.max_size -->`
- If a feature is behind a flag, ask whether it is on for users before you document it.
- If a route is unreachable from the navigation, ask whether users still use it (bookmarks, emails, links).
- If behaviour differs by customer, plan or region, document the common case and list the differences.

Collect all questions in the report, grouped by app, so a person can answer them in one sitting.

## 5. Work in batches

- **Batch 1:** the priority journeys, end to end, plus Get started and the glossary.
- **Batch 2:** the remaining frequent tasks and troubleshooting.
- **Batch 3+:** everything else in the inventory.

Finish, verify and report each batch before the next. The inventory keeps the remaining rows as **Missing**, so the
next run (by you or a person) knows where to continue. The rules from Step 8 make sure new work does not add to the
backlog.

## 6. Keep app changes minimal

Legacy apps can be fragile. Add the docs route or link in the smallest way the framework allows. Do not upgrade
dependencies, change the build, or refactor to add docs. If a `/docs` route needs risky changes, propose the central
site instead.
