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

## 3. Convention vs. distinctiveness
Ask: *is this a place where users need to understand instantly, or a place where we want to be remembered?*
- Navigation, forms, settings, checkout → follow conventions.
- Hero sections, onboarding, empty states, celebrations, brand moments → room for distinctiveness.

## 4. Weigh the evidence
Rank evidence for each claim:
1. User research or analytics (NN/g, Baymard, the user's own data)
2. Platform guidance (HIG, Material)
3. Widely shipped patterns in successful products
4. Concept shots on Dribbble/Behance
5. Personal taste

When sources conflict, the higher one usually wins. Say so explicitly.

## 5. Make the call
- Recommend **one** direction. Hedging across all options isn't helpful.
- State the **flip condition**: the situation where you'd choose differently.
- Suggest the **cheapest test**: a paper sketch, a 5-user hallway test, an A/B test, or a clickable prototype, depending on risk.

## 6. Turn it into specs
A recommendation should end with enough detail to start work:
- Layout and grid (columns, margins, breakpoints)
- Type scale (sizes, weights, line heights) and font choices
- Colour roles (background, surface, primary, accent, text, semantic states) with contrast checked
- Spacing scale and corner radius
- Component states (default, hover, pressed, focus, disabled, loading, error, empty)
- Motion (duration, easing, what animates and why)
- Copy tone for labels and empty/error states
