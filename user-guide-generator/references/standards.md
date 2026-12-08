# Documentation standards

A documentation standard has four parts. Every option below covers all four:

1. **Structure** - which page types exist and what goes in each.
2. **Style** - voice, tone, grammar, word choice.
3. **Templates** - a starting shape for each page type.
4. **Quality bar** - what a page must meet before it is merged.

Offer 2-3 options that fit the repo. Recommend one, with one line on why. Do not offer an option that clashes with
the product (for example, GOV.UK style for a developer tool).

These were last checked in December 2026. If you have web search, check the links before you cite them.

## Structure: Diátaxis

Recommend Diátaxis for structure in every option, unless the team already uses another structure.
It is widely used (Django, Ubuntu/Canonical, Gatsby, Cloudflare and others) and it maps cleanly onto user needs.
https://diataxis.fr

| Type | User need | In a user guide |
|---|---|---|
| Tutorial | "Teach me" - learning by doing | **Get started**: one guided path to first success |
| How-to guide | "Help me do this task" | One page per user task. Most of the guide. |
| Reference | "Tell me the facts" | Screens, fields, settings, roles, limits, glossary |
| Explanation | "Help me understand" | Concepts users must grasp (billing cycles, sharing model) |

Add **Troubleshooting** (by symptom) and, optionally, **What's new**. Both are common in user guides and fit next to
the four types.

The main rule: **do not mix types on one page.** A how-to guide does not stop to explain concepts; it links to them.

## Style options

### Option A - GOV.UK style (plain English, public audiences)

Best for: public services, government, health, charities, consumer apps with a broad audience.

- GOV.UK style guide: https://www.gov.uk/guidance/style-guide
- GOV.UK content design guidance: https://www.gov.uk/guidance/content-design
- Key rules: aim for a reading age of about 9; short sentences (around 25 words maximum); active voice; "you";
  no jargon; front-load headings and sentences; use the words users search for.
- For UK government services, it is the expected standard (Service Standard point 4: make the service simple to
  use; point 5: make sure everyone can use it).

### Option B - Google developer documentation style guide (technical products)

Best for: developer tools, technical SaaS, products used by engineers or power users.

- https://developers.google.com/style
- Key rules: second person, present tense, active voice, sentence-case headings, clear procedure formatting,
  inclusive language, consistent UI element formatting (bold for UI labels).
- Vale has an official `Google` style package for automatic checks.

### Option C - Microsoft Writing Style Guide (business software)

Best for: B2B and enterprise software, admin consoles, products used at work by non-developers.

- https://learn.microsoft.com/style-guide/welcome/
- Key rules: warm and relaxed but crisp; get to the point; sentence-case; "select" not "click"; detailed guidance on
  UI terms and procedures.
- Vale has an official `Microsoft` style package.

### Option D - The Good Docs Project templates (templates first)

Best for: teams that want ready-made page templates and will pair them with any style guide above.

- https://www.thegooddocsproject.dev
- Gives templates for how-to, tutorial, reference, concept, troubleshooting and release notes, with guidance.

## Quality bar (use in every option)

Write this into `.user-guide/standard.md` as the definition of done for a docs change:

- [ ] Page type is clear and not mixed (Diátaxis).
- [ ] Title is the user task, starting with a verb (how-to), or a noun phrase (reference, explanation).
- [ ] First sentence says what the page helps the user do.
- [ ] Prerequisites and permissions come before the steps.
- [ ] Each step is one action; UI labels are exact and in bold.
- [ ] The page says what success looks like.
- [ ] Plain English: short sentences, active voice, "you", terms explained or linked to the glossary.
- [ ] Accessible (WCAG 2.2 AA for the docs pages): headings in order, descriptive links, alt text, no meaning by
      colour or position alone, tables have header rows.
- [ ] Works at phone width.
- [ ] No real personal data in examples or screenshots.
- [ ] `last_reviewed` and inventory row updated.
- [ ] Docs build passes and links work.

## Optional automatic checks

Offer these; add them only if the user agrees.

- **Vale** (https://vale.sh) - prose linter. Packages: `Google`, `Microsoft`, `RedHat`, `proselint`, `write-good`,
  `alex` (inclusive language), `Readability`. For GOV.UK style there is no official package: use `write-good`,
  `Readability` and a few custom rules (for example, a substitution list from the GOV.UK A to Z).
- **markdownlint** - consistent Markdown.
- **Link checker** - the docs generator's own, or `lychee`.

## Writing `.user-guide/standard.md`

Keep it short. Use this shape:

```markdown
# User guide standard

- Structure: Diátaxis (Get started, How-to, Reference, Explanation, Troubleshooting, What's new)
- Style: <style guide name and link>. Where it is silent, use plain English.
- Templates: <path to templates>
- Audience: <per app: who, and how technical>
- Docs location: <per-app /docs routes | central site at ...>

## House rules
<only what the team adds to or changes from the style guide, for example product terms and their spelling>

## Definition of done for a docs change
<the quality bar checklist>
```
