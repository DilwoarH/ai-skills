# Making the design decision

Use these to move from "lots of examples" to "one recommendation with reasons". You don't need every tool; pick what fits the decision.

## 1. Restate the goal as criteria
Turn the decision sentence into 3–5 weighted criteria. Example for *"navigation for a 5-section iOS fitness app used one-handed mid-workout"*:

| Criterion | Weight |
|---|---|
| Reachable one-handed | High |
| Matches iOS conventions | High |
| Shows current section clearly | Medium |
| Room to grow beyond 5 sections | Low |
| Visual distinctiveness | Low |

Score each direction 1–5 per criterion. The table is a thinking aid. Don't present the total as false precision; explain the reasoning behind it.

## 2. Principles checklist
Run each direction through these quickly. Flag failures.

**Usability (Nielsen's 10 heuristics, short form)**
- Visibility of system status · Match with the real world · User control and freedom · Consistency and standards · Error prevention · Recognition over recall · Flexibility and efficiency · Minimal design · Help users recover from errors · Help and documentation

**Visual**
- Clear hierarchy: one obvious primary action per view
- Gestalt: proximity, similarity, alignment group related things
- Consistent spacing scale (e.g. 4/8 pt grid) and type scale
- Colour carries meaning consistently; never the only signal
- Enough contrast and whitespace for the content density

**Psychology (Laws of UX)**
- Fitts's law: important targets big and close to the thumb/cursor
- Hick's law: fewer, clearer choices decide faster
- Jakob's law: users expect your product to work like the ones they already use
- Miller / chunking: group information into digestible pieces
- Aesthetic-usability effect: polish increases perceived usability (and hides problems in tests)
- Peak-end rule: invest in key moments and endings (success states, completion)

**Accessibility**
- Contrast meets WCAG 2.2 AA
- Targets: 44 pt default, 28 pt minimum (Apple iOS) / 48 dp (Material) / at least 24 CSS px (WCAG 2.5.8)
- Works with large text / Dynamic Type
- Motion respects reduced-motion settings
- Keyboard and screen reader paths make sense

**Practical**
- Fits the existing design system and brand, or is worth the deviation
- Build cost and complexity
- Scales to edge cases: long text, empty, loading, error, many items, localisation (RTL, German word length)

## 3. Service Standard check
The GDS Service Standard and government design principles (links in `guidelines.md`) test whether a direction serves the user's whole need, not only whether the screen looks right. Ask of each direction:

- **Users and their needs** (SS 1, DP 1): which user need does this meet? Is there evidence for it, or only an assumption?
- **Whole problem** (SS 2, 3): does it fit the steps before and after, and other channels (email, phone, paper, other apps)? A clean screen that breaks the journey loses.
- **Simple to use** (SS 4, DP 4): does the user carry the complexity, or does the product? "One thing per page" for forms and decisions.
- **Everyone can use it** (SS 5, DP 6): low digital skills, assistive tech, poor connection, old devices, stress or time pressure.
- **Do less** (DP 2): can a common component or pattern do the job instead of a custom one? (SS 13)
- **Consistent, not uniform** (DP 9): reuse patterns where the need is the same; depart only where the need is different.
- **Privacy and trust** (SS 9): does it ask for only the data it needs, and explain why?
- **Measure success** (SS 10, DP 3): what metric would show it works (completion rate, time to complete, errors, support contacts)? A direction with no way to measure it is a weaker bet.
- **Iterate** (SS 8, DP 5): can you ship the simplest version and learn, or does it need to be right first time?

Use these as criteria in the table in §1, or as a pass/fail filter before scoring. Cite the point number (e.g. "Service Standard point 5") so the reasoning can be checked.

## 4. Convention vs. distinctiveness
Ask: *is this a place where users need to understand instantly, or a place where we want to be remembered?*
- Navigation, forms, settings, checkout → follow conventions.
- Hero sections, onboarding, empty states, celebrations, brand moments → room for distinctiveness.

## 5. Weigh the evidence
Rank evidence for each claim:
1. User research or analytics (NN/g, Baymard, the user's own data)
2. Platform guidance and service standards (HIG, Material, GDS Service Standard, GOV.UK Design System)
3. Widely shipped patterns in successful products
4. Concept shots on Dribbble/Behance
5. Personal taste

When sources conflict, the higher one usually wins. Say so explicitly.

## 6. Make the call
- Recommend **one** direction. Hedging across all options isn't helpful.
- State the **flip condition**: the situation where you'd choose differently.
- Suggest the **cheapest test**: a paper sketch, a 5-user hallway test, an A/B test, or a clickable prototype, depending on risk.

## 7. Turn it into specs
A recommendation should end with enough detail to start work:
- Layout and grid (columns, margins, breakpoints)
- Type scale (sizes, weights, line heights) and font choices
- Colour roles (background, surface, primary, accent, text, semantic states) with contrast checked
- Spacing scale and corner radius
- Component states (default, hover, pressed, focus, disabled, loading, error, empty)
- Motion (duration, easing, what animates and why)
- Copy tone for labels and empty/error states
