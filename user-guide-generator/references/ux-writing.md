# User experience of help content

Users open help when they are stuck. They scan, they do not read. They want to finish their task and leave.
Every rule here serves that.

## Findability

- **Title pages with the user's words.** Use the labels from the UI and the words users type into search. Check the
  locale files and support questions. "Reset your password", not "Credential recovery".
- **Task titles start with a verb.** "Invite a team member". Avoid "How to..." and gerunds ("Inviting...") because
  they push the important word to the right.
- **Navigation by goal**, not by screen. Group how-to guides under goals like "Manage your team", "Get paid".
- **Search.** Every docs site needs search. Built-in search of the generator is fine (Pagefind, Algolia DocSearch,
  Lunr and so on).
- **Contextual links.** The best help link is the one on the screen where the user is stuck. Add a "Help" link from a
  screen to its page where the app allows it.
- **Stable URLs.** URL slugs match the title. When a page moves or is renamed, add a redirect.

## Page shape

- **First sentence: the outcome.** "You can export any report as a CSV file to open in a spreadsheet."
- **Before you start:** who can do this (role, plan) and what they need. Put it above the steps, never in the middle.
- **Steps:**
  - Numbered. One action per step. Ideally 3-7 steps; split longer tasks into pages or sub-headings.
  - Location first, then action: "In **Reports**, select **Export**."
  - Exact UI labels in bold. Do not describe the control ("the blue button"). Do not use "click" for things users
    may tap; use "select".
  - Put the result after the action when it helps: "Select **Send**. The invite appears in **Pending**."
- **Result:** what the user sees when it worked.
- **What next / related:** 1-3 links. Not a wall of links.
- **Troubleshooting** at the end of a task page only for the 1-2 most common problems; more goes on the
  troubleshooting page.

## Sentences and words

- Plain English. Common words. Short sentences (about 25 words maximum, most much shorter).
- Active voice. Present tense. "You" for the reader.
- One term for one thing, everywhere. Match the UI exactly, including capitalisation.
- Explain or link each term the first time. Keep a glossary in Reference.
- Numbers as digits. Dates and times in the product's format.
- Avoid: "simply", "just", "easy", "obviously" (they blame the user when it is not easy); "please"; Latin
  abbreviations (e.g., i.e., etc.); directional words that rely on layout ("above", "on the right").
- Use admonitions (notes, warnings) sparingly. One warning per page at most, and only when there is a real risk
  (data loss, cost, cannot undo).

## Accessibility (WCAG 2.2 AA)

- One `h1` per page. Headings in order. Headings describe the section.
- Link text says where it goes ("Read about roles"), never "click here".
- Alt text for every meaningful image: say what the image shows that the text does not. Decorative images: empty alt.
- Do not put text in images. Do not use images for code or steps.
- Tables only for tabular data, with a header row.
- Contrast and focus states come from the docs theme: check them once.
- Video: captions and a transcript.

## Screenshots

Screenshots go stale fast. Use them only when they save the user time: a busy screen, a control that is hard to find,
or the final result.

- Capture with test data. No real names, emails or other personal data.
- Same viewport and theme for all shots in an app. Crop to the relevant area.
- Highlight with one simple marker if needed. Do not annotate with text inside the image.
- Name files after the page and step: `export-a-report-step-2.png`. Store them next to the page.
- The text must work without the image.

## Trust and freshness

- Show "Last updated" on each page (from `last_reviewed`).
- Give a way to report a problem with the page (a feedback link or "Was this page helpful?") if the site supports it.
- Say clearly when a feature is only on some plans or roles.
- Remove pages for removed features. A page for a feature that does not exist destroys trust in the whole guide.

## Legacy and messy apps

- Document the app as it is, not as it should be. If a flow is confusing, write the clearest steps you can and tell
  the user about the UX problem in your report. Do not hide workarounds that users need.
- If two screens do the same thing, document the one users are expected to use and mention the other once.
