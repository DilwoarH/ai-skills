# Rules that keep docs current

Docs fall behind because nothing asks for them when code changes. Put the ask in four places, from softest to
hardest:

1. **The config** - records the decisions, so every tool and person knows where docs live.
2. **AI rule files** - AI coding tools update docs as part of the change.
3. **PR template** - people see a docs checkbox on every pull request.
4. **CI check** (optional, user's choice) - the PR fails if an app changed and its docs did not.

## 1. `.user-guide/config.yml`

```yaml
# Written by user-guide-generator. Edit by hand or re-run the skill.
standard: .user-guide/standard.md      # or a path/link to the team's existing standard
style_guide: GOV.UK style guide        # name and link
structure: diataxis
delivery: per-app                      # per-app | central
central_site: null                     # e.g. docs-site/ or https://github.com/org/docs when delivery is central
ci_check: true
apps:
  - name: web
    path: apps/web                     # the app's source
    docs: apps/web/content/docs        # where its pages live
    url: /docs                         # where users read them
    audience: Customers; not technical
  - name: admin
    path: apps/admin
    docs: apps/admin/content/docs
    url: /docs
    audience: Support staff
ignore:                                # changes under these paths never need docs
  - "**/*.test.*"
  - "**/*.spec.*"
  - "**/__tests__/**"
  - "**/*.stories.*"
```

## 2. AI rule files

Add this block to **every** rule file that exists. If none exists, create `AGENTS.md` with the block (read by Codex,
Cursor, Copilot, Zed, Amp, Jules and others) and a `CLAUDE.md` that contains only `@AGENTS.md` (Claude Code imports
the file).

Fill in the paths. Keep the markers exactly as shown; later runs replace everything between them.

```markdown
<!-- user-guide-generator:start -->
## User guide

Every change that users can see must update the user guide in the same pull request.

- Standard: `.user-guide/standard.md`. Apps, docs locations and audiences: `.user-guide/config.yml`.
- Feature list and coverage: `.user-guide/inventory.md`.
- **New feature:** add a row to the inventory and a how-to page for each new user task. Add it to the docs navigation.
- **Changed feature:** update every page that mentions the changed screen, label, route, message, limit or setting.
  Search the docs for the old wording.
- **Removed feature:** delete or redirect its pages, remove links to them, update the inventory.
- Update `last_reviewed` and `commit` in the page front matter, and the inventory's Verified column.
- Write from the code. Use exact UI labels in bold. Never describe behaviour you have not confirmed.
- Not needed for changes users cannot see (refactors, tests, internal tooling). Say "No user-facing change" in the
  pull request description.
- If the `user-guide-generator` skill is available, use it in Update mode.
<!-- user-guide-generator:end -->
```

Where to put it in each tool:

| Tool | File | Notes |
|---|---|---|
| Claude Code | `CLAUDE.md` | Or `@AGENTS.md` import if `AGENTS.md` holds the block |
| Codex, Zed, Amp, Jules, others | `AGENTS.md` | |
| Cursor | `.cursor/rules/user-guide.mdc` | Front matter: `description: Keep the user guide up to date when features change`, `alwaysApply: true` |
| Windsurf | `.windsurf/rules/user-guide.md` | Front matter `trigger: always_on` |
| GitHub Copilot | `.github/copilot-instructions.md` | Append the block |
| Legacy Cursor | `.cursorrules` | Append the block, only if the file exists |

Do not create files for tools the repo does not use, except `AGENTS.md` and `CLAUDE.md` when no rule file exists.

## 3. Pull request template

Add to `.github/pull_request_template.md` (or the GitLab/Bitbucket equivalent if the repo uses one). Wrap in the same
markers.

```markdown
<!-- user-guide-generator:start -->
### User guide
- [ ] I updated the user guide for this change (see `.user-guide/standard.md`), **or**
- [ ] This change has no user-facing effect
<!-- user-guide-generator:end -->
```

## 4. CI check (only if the user said yes)

Copy `scripts/check-docs.sh` from the skill to `.user-guide/check-docs.sh` and make it executable. It fails when files
in an app's path changed but nothing in that app's docs path did. Tests and stories are ignored. A
`no-docs-needed` label skips it.

GitHub Actions workflow, `.github/workflows/docs-check.yml`. Replace the `app=docs` pairs with the paths from the
config:

```yaml
name: Docs check
on:
  pull_request:
    types: [opened, synchronize, reopened, labeled, unlabeled]
permissions:
  contents: read
jobs:
  docs:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
      - name: Check user guide was updated
        env:
          BASE_REF: origin/${{ github.base_ref }}
          DOCS_SKIP: ${{ contains(github.event.pull_request.labels.*.name, 'no-docs-needed') && '1' || '0' }}
        run: |
          bash .user-guide/check-docs.sh "$BASE_REF" \
            apps/web=apps/web/content/docs \
            apps/admin=apps/admin/content/docs
```

For a central site in this repo, the docs side of each pair is that app's folder in the site, for example
`apps/web=docs-site/content/web`. For a central site in another repo, do not add the CI check; rely on the rules and
PR template, and say so in the report.

For GitLab CI or other systems, run the same script with the merge request's target branch as the base.

Create the `no-docs-needed` label only with the user's OK (`gh label create no-docs-needed`), and tell them who
should be allowed to use it.

## 5. README

Add a short section to the root README:

```markdown
## User guide
User documentation lives in <locations>. Read `.user-guide/standard.md` before you write or change it.
```
