# Inspiration sources

Pick sources that match the decision. Mix at least one concept gallery with at least one shipped-product source.

## Concept & visual galleries
Best for mood, styling, illustration, colour and type direction. Many shots are unshipped concepts.

| Source | URL | Good for | Search recipe |
|---|---|---|---|
| Dribbble | https://dribbble.com | UI shots, icons, illustration, micro-interactions | `site:dribbble.com/shots <component> <industry>` · browse `dribbble.com/search/<term>` |
| Behance | https://www.behance.net | Full case studies, branding, process, rationale | `site:behance.net/gallery <product type> case study` |
| Pinterest | https://www.pinterest.com | Moodboards, broad visual direction | `site:pinterest.com <style> ui moodboard` |
| Muzli | https://muz.li | Curated weekly roundups | `site:muz.li <topic> inspiration` |
| Collect UI | https://collectui.com | Daily UI challenges grouped by component | browse by category |
| UI Movement / UI Garage | https://uimovement.com | Interaction and animation ideas | `site:uimovement.com <interaction>` |

## Shipped-product libraries
Best evidence for patterns and flows, because real products had to work with real users.

| Source | URL | Good for |
|---|---|---|
| Mobbin | https://mobbin.com | Real app screens and flows. **Usually unreachable**: it returns 403 to fetches and browsers. Ask the user to browse it and share screenshots if it matters. |
| Screens Design | https://screensdesign.com | Curated breakdowns of shipped apps, which can be fetched. A good Mobbin substitute. |
| App Store listings | https://apps.apple.com | Screenshots and feature descriptions of shipped iOS apps. Can be fetched. |
| App reviews | https://www.macstories.net · https://thesweetsetup.com | Detailed write-ups of how well-designed apps work. Can be fetched. |
| Page Flows | https://pageflows.com | Recorded end-to-end user flows (onboarding, checkout, cancel) |
| Screenlane | https://screenlane.com | Mobile and web screens by pattern |
| Refero | https://refero.design | Searchable real-product UI by component. JavaScript-rendered, so use a browser. |
| Really Good UX | https://www.reallygoodux.io | Annotated flows with notes on why they work |
| Apple Design Awards | https://developer.apple.com/design/awards | Shortlist of exemplary shipped Apple-platform apps |

## Websites & landing pages

| Source | URL | Good for |
|---|---|---|
| Awwwards | https://www.awwwards.com | Award-level web, bold interaction and type |
| Godly | https://godly.website | Contemporary, motion-heavy sites |
| Land-book | https://land-book.com | Landing pages by industry |
| Lapa Ninja | https://www.lapa.ninja | Landing pages by category |
| SaaS Landing Page | https://saaslandingpage.com | SaaS pages by section (pricing, hero, testimonials) |
| One Page Love | https://onepagelove.com | Single-page sites |
| Siteinspire | https://www.siteinspire.com | Editorial and minimal web |
| Httpster | https://httpster.net | Typography-led web |

## Specialist sources

| Need | Source |
|---|---|
| Colour palettes | https://coolors.co · https://colorhunt.co · https://www.realtimecolors.com (preview on a UI) |
| Type pairings | https://fontsinuse.com · https://fonts.google.com · https://www.typewolf.com |
| Icons | SF Symbols (Apple), Material Symbols, https://phosphoricons.com, https://lucide.dev |
| Illustration | https://www.humaaans.com · https://undraw.co (style reference) |
| Motion | https://lottiefiles.com · https://www.rive.app/community |
| Empty states, 404s, specific components | Search `"<component> ui examples" site:dribbble.com OR site:mobbin.com` |
| Email design | https://reallygoodemails.com |
| Dashboards / data UI | Dribbble + https://www.saasframe.io |

## Live products
Name 3–5 well-known products that solve the same problem (e.g. for habit tracking: Streaks, Apple Fitness, Duolingo). These are often the strongest evidence. Say when the description comes from general knowledge rather than a fetched page.

## Tips for fetching
- Run several `site:` searches in parallel in one turn, then fetch only the most promising results.
- If a fetch fails once, don't loop on it; switch tactic or source.

**Access table** (from a test run, Nov 2026):

| Site | WebFetch | Built-in browser | Best tactic |
|---|---|---|---|
| Dribbble | Empty page (JavaScript-rendered) | Works | Browser `get_page_text` + screenshot; else `site:dribbble.com/shots` snippets |
| Behance | 403 | Likely 403 | Search snippets; search by project title, because `site:` is often ignored |
| Mobbin | 403 | 403 | Skip; use Screens Design, App Store and reviews |
| Refero | Empty page | Untested | Browser |
| Apple HIG | Empty page | Works | JSON endpoint (see guidelines.md) |
| App Store, MacStories, Sweet Setup, Smashing, screensdesign.com | Works | Works | WebFetch |

- WebFetch on an empty page may return a "summary" from general knowledge. Label it [knowledge], not [seen].
- Prefer results from the last 2–3 years unless looking for a classic pattern.
- Record for each reference: **link · source · what's good · idea to borrow**.
