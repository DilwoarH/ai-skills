# Design guidelines & systems

Fetch the specific page relevant to the decision, so citations are current and precise.

## Platform guidelines

| Platform | Guideline | Key entry points |
|---|---|---|
| Apple (iOS, iPadOS, macOS, watchOS, visionOS) | Human Interface Guidelines — https://developer.apple.com/design/human-interface-guidelines | Foundations (layout, colour, typography, materials incl. Liquid Glass, motion, accessibility), Patterns (onboarding, navigation, modality, feedback), Components (tab bars, sidebars, sheets, buttons, gauges, progress indicators, widgets). Also SF Symbols and Apple Design Resources (Figma/Sketch kits). **Fetch via JSON**: `https://developer.apple.com/tutorials/data/design/human-interface-guidelines/<page>.json` (HTML pages are JavaScript-rendered and come back empty). |
| Android / Google | Material Design 3 — https://m3.material.io | Foundations, Styles (colour roles, dynamic colour, type scale, shape, elevation, motion), Components, Adaptive layouts / window size classes. |
| Windows | Fluent 2 — https://fluent2.microsoft.design | Layout, colour, typography, motion, components for Windows and Microsoft 365. |
| Web | No single authority — use MDN (https://developer.mozilla.org), web.dev (https://web.dev) and the design systems below. |

Quick reminders (verify on the live page before citing):
- Apple: iOS control size is 44×44 pt by default, with a 28×28 pt minimum. Tab bars are for navigation, not actions. Use only as many tabs as needed, prefer fewer, and avoid overflow. Use sidebars on iPad and Mac. Respect Dynamic Type (now on the Typography page) and system materials (Liquid Glass since iOS 26). Don't use colour as the only signal.
- Material: minimum touch target 48×48 dp; navigation bar for 3–5 destinations, navigation rail/drawer on larger windows; colour via semantic roles (primary, surface, on-surface…).

## Open design systems with strong pattern docs

| System | URL | Strengths |
|---|---|---|
| IBM Carbon | https://carbondesignsystem.com | Enterprise, data tables, forms, rationale for each pattern |
| Atlassian | https://atlassian.design | Collaboration tools, content and voice guidance |
| Shopify Polaris | https://polaris.shopify.com | Admin/merchant UI, content guidelines |
| GOV.UK Design System | https://design-system.service.gov.uk | Research-backed forms, error messages, accessibility |
| Salesforce Lightning | https://www.lightningdesignsystem.com | Complex enterprise UI |
| GitHub Primer | https://primer.style | Developer tools, dense information UI |
| Radix / shadcn/ui | https://www.radix-ui.com · https://ui.shadcn.com | Accessible component behaviour for web |
| Design Systems Gallery | https://designsystemsrepo.com | Find more systems by company |

## Service and design standards (GDS)

The UK Government Digital Service (GDS) standards are some of the best-tested public guidance on building services people can use. They apply to any product, not only government ones. Use them as decision criteria (see `decision-making.md` §3), and cite the specific point.

| Standard | URL | Use for |
|---|---|---|
| Service Standard (14 points) | https://www.gov.uk/service-manual/service-standard | Judging whether a design serves the whole user need, works for everyone and can be measured |
| Government design principles (11) | https://www.gov.uk/guidance/government-design-principles | Tie-breakers between options: do less, do the hard work to make it simple, be consistent not uniform |
| Service Manual — design | https://www.gov.uk/service-manual/design | Naming services, structuring forms ("one thing per page"), start pages, writing for users |
| GOV.UK Design System | https://design-system.service.gov.uk | Researched styles, components and patterns (question pages, error messages, check answers, confirmation pages) with the evidence behind them |

**Service Standard points** (last checked 2026-12; re-fetch before citing):
1. Understand users and their needs
2. Solve a whole problem for users
3. Provide a joined up experience across all channels
4. Make the service simple to use
5. Make sure everyone can use the service
6. Have a multidisciplinary team
7. Use agile ways of working
8. Iterate and improve frequently
9. Create a secure service which protects users' privacy
10. Define what success looks like and publish performance data
11. Choose the right tools and technology
12. Make new source code open
13. Use and contribute to open standards, common components and patterns
14. Operate a reliable service

Points 1–5, 9, 10 and 13 bear most directly on design decisions; the rest are about team and delivery.

**Government design principles** (last checked 2026-12):
1. Start with user needs
2. Do less
3. Design with data
4. Do the hard work to make it simple
5. Iterate. Then iterate again
6. This is for everyone
7. Understand context
8. Build digital services, not websites
9. Be consistent, not uniform
10. Make things open: it makes things better
11. Minimise environmental impact

**Fetching**: GOV.UK pages work with WebFetch. For clean structured text, use the Content API: replace `https://www.gov.uk/` with `https://www.gov.uk/api/content/` (e.g. `https://www.gov.uk/api/content/service-manual/service-standard`). The JSON includes `updated_at`, so you can quote how current the guidance is.

## Accessibility

| Source | URL | Use for |
|---|---|---|
| WCAG 2.2 quick reference | https://www.w3.org/WAI/WCAG22/quickref | Contrast (4.5:1 body text, 3:1 large text and UI parts), target size (2.5.8: 24×24 CSS px minimum), focus visible, reduced motion |
| WAI-ARIA Authoring Practices | https://www.w3.org/WAI/ARIA/apg | Keyboard and screen-reader behaviour of components |
| Apple Accessibility | HIG → Foundations → Accessibility (plus the separate VoiceOver page, and Typography for Dynamic Type) | Control sizes, contrast, colour-independence, reduce motion |
| Material Accessibility | m3.material.io → Foundations → Accessibility | TalkBack, touch targets, colour contrast |
| Contrast checker | https://webaim.org/resources/contrastchecker | Check colour pairs |

## Research & evidence

| Source | URL | Use for |
|---|---|---|
| Nielsen Norman Group | https://www.nngroup.com/articles | Usability research on nearly every pattern |
| Baymard Institute | https://baymard.com/blog | E-commerce, checkout, product pages |
| Laws of UX | https://lawsofux.com | Quick reference for psychology principles |
| Smashing Magazine | https://www.smashingmagazine.com | In-depth pattern articles |
| Growth.Design case studies | https://growth.design/case-studies | Product psychology breakdowns |
