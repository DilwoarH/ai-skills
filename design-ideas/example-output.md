# Design ideas: iOS habit tracker home screen

**Assumptions** (you gave no further detail, so I've assumed these; tell me if any are wrong and I'll redo the call):
- iPhone first, built in SwiftUI with standard iOS components, targeting iOS 26 (Liquid Glass) or later. No existing design system or brand.
- A typical user tracks 3 to 10 habits. Some are yes/no ("Meditate"), some are counts ("8 glasses of water"), and some are times of day ("Morning stretch").
- The home screen is the first tab, called **Today**. Other tabs might be Progress/Stats, Habits (manage), and Settings.
- Success means people **open the app, log everything due today in a few seconds, and leave feeling good**. It does not mean maximising time spent in the app.
- Tone: calm, encouraging, a bit of delight. Not a game, and not a corporate dashboard.

---

## The decision
Choose a layout for the iPhone **Today** screen that lets someone see what's due today and how far through the day they are, then check off each habit with one tap, ideally one-handed and in under 5 seconds.

---

## What others do

Evidence labels: **[seen]** means I fetched or viewed the page. **[snippet]** means I only saw the search-result text. **[knowledge]** means it comes from general knowledge, not a page I fetched this session.

### Shipped products (strongest evidence)
| Reference | Source | What works | Idea to borrow |
|---|---|---|---|
| **Streaks**: [App Store](https://apps.apple.com/app/id963034692) · [The Sweet Setup review (Mar 2024)](https://thesweetsetup.com/apps/best-habit-tracking-app-ios/) · [MacStories on Streaks 6](https://www.macstories.net/?p=64432) | Shipped, Apple Design Award winner **[seen]** | Each habit is one big round button in pages of six, and you touch and hold to complete it. Completing a habit plays an animation, a sound and a haptic. The streak count sits on each tile. Widgets show progress as dots and a ring around the icon. | A long-press, or a tap with clear feedback, makes a good completion moment. Put the streak right on the habit. Use a "dots" widget for an at-a-glance summary. |
| **(Not Boring) Habits**: [App Store](https://apps.apple.com/app/id1593891243) | Shipped, 2× Apple Design Award **[seen]** | One big central checkmark is the primary control. Count goals show as "10 / 30 minutes" and you can hit the checkmark several times a day. Grid (heatmap), Climb and Streak widgets. Skins re-theme the whole app. It talks about saving your progress, not about streaks. | Treat count habits as partial progress ("3/8"), not plain yes/no. Use a heatmap for history, kept off the Today screen. |
| **Today Habit Tracker**: [Screens Design showcase](https://screensdesign.com/showcase/today-habit-tracker) | Shipped app, curated breakdown **[seen]** | One tap marks a habit done, in place, with a micro-animation and no extra screen. An interactive calendar lets you fill in missed days. | Complete in place with no navigation. Let people backfill yesterday so a missed log doesn't break the streak. |
| **Habitify**: [toolfinder roundup](https://toolfinder.co/best/habit-trackers-ios) · [Habitify case study](https://bootcamp.uxdesign.cc/build-better-habits-with-habitify-a-ui-ux-case-study-e2ed563f97a4) | Shipped **[snippet]** | Described as clean and function-first, a list grouped by time of day, with widgets you can check off from **[knowledge]**. | Group the list by morning, afternoon and evening. |
| **Apple Fitness / Activity rings** | Shipped, Apple **[knowledge]** | Three concentric rings show the day's progress against goals. Closing a ring is the reward moment. | One summary ring for "today's completion" is a pattern iOS users already know (Jakob's law). |
| **Apple Reminders widget** | Shipped, Apple **[seen, cited inside HIG Widgets]** | The widget has toggles that complete tasks without opening the app. | An interactive widget is the fastest Today screen of all. |

### Concept work (visual direction; most of these never shipped)
| Reference | Source | What works | Idea to borrow |
|---|---|---|---|
| [Habit Tracker App, Ronas IT](https://dribbble.com/shots/25606751-Habit-Tracker-App) | Dribbble, ~550 likes **[seen]** | "Good morning, Diana" header, a horizontal week strip with today highlighted, then a two-column grid of colour-coded habit cards, each with a check circle. Mascot-led and bright. | Week strip for orientation. Card colour = category. |
| [Morin, Odama](https://dribbble.com/shots/18932568-Morin-Habit-Tracker-App) | Dribbble, ~820 likes **[seen]** | Same structure: date strip, a "Tuesday habit" heading, then a two-column card grid with an illustration per habit and a check badge. Warm neutrals with one orange accent. | One accent colour on neutral surfaces keeps a busy grid calm. |
| [Habit Tracker App Exploration, Paperpillar](https://dribbble.com/shots/25043211-Habit-Tracker-App-Exploration) | Dribbble **[seen]** | Big editorial "Today / November 21" header, time-of-day filter chips (sunrise, sun, moon icons), then a "Your Morning Routine" list where each row shows a "Marked as done" pill. | Time-of-day chips or sections. A strong date title. |
| [Habit tracker app, Purrweb](https://dribbble.com/shots/20954526-Habit-tracker-app) | Dribbble, ~870 likes **[seen]** | Black-and-white with soft blue and amber accents. A large "track your habits" headline, one featured habit card (water: 9), then a "completed" list. Rings around calendar dates fill as daily goals are hit. | Rings on the dates in the week strip show past days at a glance. |
| Gamified or companion concepts such as [Finch-style virtual pet](https://dribbble.com/shots/27856267-Finch-style-Habit-Tracker-App-for-Kids-Virtual-Pet-Concept) and Ronas IT's island-growing shot | Dribbble **[snippet / title only]** | A character or world grows as you complete habits. | Only worth it if the brand is built around it. See Option D. |

**Pattern across sources:** almost every concept and shipped app has the same skeleton: **greeting/date → orientation strip (week or time of day) → today's habits with an in-place check → summary of progress**. They differ in whether the habits are a **list**, a **grid of tiles** or **giant buttons**, and in where progress lives: a ring, a counter, or on each habit.

### Research on streaks and progress
- [Smashing Magazine, "Designing A Streak System" (Feb 2026)](https://smashingmagazine.com/2026/02/designing-streak-system-ux-psychology/) **[seen]**: make progress concrete (checkmarks, rings, grids), keep the daily action tiny, celebrate milestones (7/30/100/365), offer streak freezes or grace periods, and **avoid hard resets and shame copy** ("You lost your 42-day streak").
- [Yu-kai Chou](https://yukaichou.com/?p=38981) and [The Decision Lab, "Streak Creep"](https://thedecisionlab.com/insights/consumer-insights/streak-creep-the-perils-of-too-much-gamification) **[snippet]**: broken streaks create "quit moments", and people end up optimising the metric instead of the goal.
- I found no NN/g article specifically on habit or streak UI.

---

## What the guidelines say
Fetched from Apple's HIG via its JSON data endpoint. The Layout page change log shows an update on **9 Sep 2026**.

- **Layout → Visual hierarchy**: "Place the most important items near the top and leading side". Respect safe areas and system margins. ([Layout](https://developer.apple.com/design/human-interface-guidelines/layout))
- **Tab bars**: use a tab bar for navigation, not actions. Keep it visible. Use single-word labels. Don't hide or disable tabs; if a section is empty, explain why. ([Tab bars](https://developer.apple.com/design/human-interface-guidelines/tab-bars)) → So the "add habit" + belongs in the toolbar of the Today screen, not as a centre tab-bar button (a common Dribbble pattern, as in Ronas IT and Morin).
- **Accessibility**: iOS control size is **44×44 pt default, 28×28 pt minimum**. Text should scale to at least 200%. Aim for 4.5:1 contrast. **Convey information with more than colour alone**: red/green is specifically called out. Feedback should combine colour, text, sound and haptics. Under Reduce Motion, cut zooming, scaling and peripheral motion. ([Accessibility](https://developer.apple.com/design/human-interface-guidelines/accessibility))
- **Progress indicators**: determinate circular tracks fill **clockwise**, so a completion ring should do the same. Note that HIG describes progress indicators as transient, for operations. A daily completion ring is really a **gauge**, which HIG says should have "succinct labels that describe the current value and both endpoints" for VoiceOver. ([Progress indicators](https://developer.apple.com/design/human-interface-guidelines/progress-indicators) · [Gauges](https://developer.apple.com/design/human-interface-guidelines/gauges))
- **Charts**: summarise the main message in a title ("4 of 6 done"), use familiar tick sequences, and make every chart accessible (Audio Graphs). ([Charts](https://developer.apple.com/design/human-interface-guidelines/charts))
- **Widgets**: widgets can include buttons and toggles (the Reminders widget marks tasks complete). Keep them glanceable and avoid app-like layouts. Standard margin is 16 pt. Deep-link to the right place. ([Widgets](https://developer.apple.com/design/human-interface-guidelines/widgets))
- **WCAG 2.2**: 1.4.3 contrast 4.5:1 for text, 1.4.11 contrast 3:1 for UI parts such as ring tracks and check circles, and 2.3.3 animation from interactions. ([WCAG 2.2 quick ref](https://www.w3.org/WAI/WCAG22/quickref))

---

## Options

| Direction | Strengths | Weaknesses | Best when |
|---|---|---|---|
| **A. Checklist + progress header** (list rows grouped by time of day, one summary ring at the top). Examples: Today, Habitify, Paperpillar, Apple Reminders | Scales from 3 to 30 habits. Works best with Dynamic Type at large sizes, because rows grow taller instead of breaking. Shows name, target, streak and partial progress in one row. Native `List` makes it cheap to build. Familiar (Reminders). | Can look like a to-do app. Needs care with colour and icons to feel motivating. | Mixed habit types, more than 6 habits, a broad audience. |
| **B. Tile grid / big buttons** (2-column cards or a 3×2 circle grid). Examples: Streaks, Ronas IT, Morin | Very glanceable. Big targets. Strong visual identity. The completion animation is satisfying. | Breaks down beyond about 8 habits (paging or scrolling). Tiles truncate names at large Dynamic Type. Count habits are awkward in a small tile. Colour-coded cards tend to rely on colour. | 6 or fewer simple yes/no habits and a brand-led, playful app. |
| **C. Hero dashboard** (large rings/charts on top, habits below the fold) | Progress feels important. Good for screenshots. | Pushes the primary action (checking off) down the screen, which goes against HIG's "most important near the top". Charts at the top of the screen add load on every visit. | Progress review is the main job (e.g. a fitness or health data app), not daily logging. |
| **D. Companion / world** (pet or island grows as you complete habits). Examples: Finch, gamified concepts | Strong emotional hook, high delight. | High build and art cost. Can feel childish. The list still has to exist somewhere. Ties the brand to one metaphor. | The product strategy *is* the character. |

Quick criteria check (my judgement, not false precision):

| Criterion (weight) | A | B | C | D |
|---|---|---|---|---|
| Log today fast, one-handed (High) | ●●●● | ●●●●● | ●● | ●●● |
| Scales to many and mixed habit types (High) | ●●●●● | ●● | ●●● | ●●● |
| Accessibility: Dynamic Type, not colour alone (High) | ●●●●● | ●●● | ●●● | ●● |
| iOS convention fit, build cost (Medium) | ●●●●● | ●●●● | ●●● | ● |
| Delight and distinctiveness (Medium) | ●●● | ●●●● | ●●● | ●●●●● |

---

## Recommendation
**Go with A, "Checklist + progress header", and borrow B's completion moment.**

Why:
- **The main job is logging, not admiring.** Hick's and Fitts's laws favour a scannable list with a large trailing check button. HIG says to put the most important content at the top, and here that's today's unfinished habits.
- **It holds up under real conditions.** Users with 10+ habits, counts like "3/8 glasses", and accessibility text sizes all work naturally in rows. Tiles in B and C break or truncate.
- **It's convention-aligned and cheap.** SwiftUI `List` or `ScrollView` with sections, plus a gauge. It looks at home next to Reminders and Fitness, which means Jakob's law works in your favour.
- **Delight goes where it pays off** (peak-end rule): a Streaks-style press animation with haptic, a ring that closes clockwise, and a small celebration when the day is complete. Not on every pixel.

**Flip condition:** pick **B (big-button grid)** if your product deliberately caps habits at about 6 and every habit is yes/no. Streaks proves that works and wins design awards. Pick **D** only if a companion character is the core of the brand.

Shipped products and platform guidance outrank the concept shots here. Most Dribbble shots use card grids, but the shipped apps that handle mixed habit types (Habitify, Today, Not Boring's count goals) lean towards rows and per-habit progress.

---

## Make it real

### Layout, top to bottom (iPhone, portrait)
1. **Navigation bar, large title**: "Today". The toolbar has a trailing **+** (add habit) and an optional leading calendar button. The large title collapses to inline on scroll.
2. **Week strip** (height about 56 pt): 7 day chips, Mon to Sun. Today is filled with the accent colour. Past days each get a small ring showing that day's completion (Purrweb idea). Tapping a past day switches the list to that date for backfilling. Swipe to change week.
3. **Progress summary card** (about 96 pt): a ring gauge on the left (56 pt diameter, 8 pt stroke, fills clockwise). On the right, the headline "**4 of 6 done**" (Title 3, semibold) with the secondary line "Keep going: 2 left this evening". The VoiceOver label reads "Today's progress, 4 of 6 habits complete".
4. **Sections by time of day**: *Morning*, *Afternoon*, *Evening*, *Anytime*. Each header is Headline style with an SF Symbol (sunrise, sun.max, moon). Sections that are already complete collapse to a single "Morning: all done ✓" row.
5. **Habit row** (minimum height 64 pt, grows with Dynamic Type):
   - Leading: a 40 pt rounded-square icon tile in the habit's colour, with an SF Symbol or emoji.
   - Middle: the name (Body, semibold), then the secondary line (Subheadline, secondary colour): target or schedule, plus 🔥 *12-day streak*. For counts, show a thin linear progress bar with "3 / 8 glasses".
   - Trailing: a **44×44 pt check button**. Its states: empty circle (to do), partial ring (count in progress, and each tap adds +1), filled check (done), dashed circle (skipped or freeze).
   - Swipe actions: leading = Complete or +1. Trailing = Skip today, Edit. A context menu (long-press) offers Log amount…, Skip, Edit, View history.
   - Completed rows dim to secondary text and keep their place. Don't reorder them, because reordering breaks spatial memory and makes undo error-prone.
6. **All-done state**: when every habit is complete, the summary card turns into a celebration ("All 6 done. Nice work") with a single confetti or ring-close animation, followed by a quiet "See your week" link to Progress.
7. **Tab bar**: Today · Progress · Habits · Settings. Labels are single words. There's no + in the tab bar.

### Type (system SF Pro, Dynamic Type text styles only)
Large Title (34) for the screen title · Title 3 (20, semibold) for the summary headline · Headline (17, semibold) for section headers · Body (17) for habit names · Subheadline (15) for meta lines · Caption 1 (12) for week-strip day letters. Test at **AX3 to AX5**. At accessibility sizes, the row's meta line wraps below the name and the icon tile hides.

### Colour roles
- Background: `systemGroupedBackground`. Cards and rows: `secondarySystemGroupedBackground`.
- One **brand accent** (e.g. a teal or indigo) for the today chip, the ring and the check fill. Check it against both light and dark backgrounds: 3:1 minimum for the ring and check (WCAG 1.4.11).
- **Habit colours** are user-picked, only for the icon tile. Don't use them for state.
- State is never shown by colour alone: done = filled + ✓ glyph + dimmed text. Skipped = dashed outline + "Skipped" text. Missed (past days) = grey + "–", not red. **Avoid red/green as the only distinction** (HIG explicitly).
- Support Increase Contrast and Dark Mode with system semantic colours.

### Spacing and shape
8 pt grid. 16 pt horizontal margins (system readable margins). 12 pt between rows inside an inset-grouped section, 24 pt between sections. Corner radius 12 pt for icon tiles, with system-default continuous corners for cards.

### States to design
Empty (first launch): illustration + "Add your first habit" + 2–3 suggested habits you can add with one tap. Nothing due today ("Rest day. Nothing scheduled") with a link to tomorrow. Loading (skeleton rows). Sync error (inline banner, offline logging still works). Backfill mode on a past day (date shown in the title, a subtle tint). More than 15 habits (sections collapse; consider a "Show completed" toggle).

### Motion and feedback
- Check tap: the circle fills with a spring (about 0.35 s), plus a `.success` haptic (`sensoryFeedback`) and an optional soft sound. Each count tap fills a segment and plays a light haptic.
- The summary ring animates its trim on change (about 0.4 s ease-out).
- Day complete: one celebration (about 1 s), shown at most once per day.
- **Reduce Motion**: replace springs and confetti with a cross-fade, and keep the haptics.
- Undo: show an "Undo" snackbar or toast for 4 s after each completion, because tap targets near each other cause mis-taps.

### Streak tone (from the Smashing research)
Show the streak on each row, but **forgive**: give a grace period until about 3 am, allow planned "skip" days and streak freezes, and when a streak breaks, write "Your best run was 42 days. Start a new one today", never shaming copy.

### Beyond the screen (strongly recommended)
An **interactive widget** (small: ring + count; medium: the next 3–4 habits with toggles), following HIG Widgets. Add a Lock Screen accessory gauge too. For many users this becomes the real Today screen.

### Accessibility checklist
- [ ] Every check button is ≥ 44×44 pt, with the row as an extra tap target only if it doesn't conflict with navigation to detail
- [ ] VoiceOver row label: "Drink water, 3 of 8 glasses, 12-day streak. Button. Double-tap to add one"
- [ ] Custom accessibility actions on each row for Complete, Skip and Edit
- [ ] Ring is labelled as a gauge with its value and range
- [ ] Contrast checked in light, dark and Increase Contrast
- [ ] Layout verified at AX5 Dynamic Type, plus German strings and RTL

---

## Open questions / test it
1. **How many habits do real users keep?** If analytics or interviews show most people keep 6 or fewer yes/no habits, prototype B as well and compare.
2. **Tap vs. long-press to complete.** Streaks uses touch-and-hold to prevent accidental logs. Test a tap + undo approach against hold-to-complete with 5 users for both speed and error rate.
3. **Time-of-day sections vs. one flat list.** Paper-test both with people who have 8+ habits.
4. **Ring vs. text-only summary.** Check that people read "4 of 6" faster from the ring than from the text alone. If not, keep the text and drop the ring.
5. **Streak pressure.** In a 1–2 week diary study, ask how a broken streak felt, and whether the grace and freeze copy kept people coming back.

Cheapest next step: a clickable Figma (or SwiftUI preview) of the Today screen in three states (empty, mid-day 4/6, all done), tested with 5 people doing "log this morning's habits".

If it helps, I can build an HTML mock-up of the recommended Today screen, or a side-by-side of options A and B, to put in front of testers.

---
Sources: [Streaks App Store](https://apps.apple.com/app/id963034692) · [(Not Boring) Habits App Store](https://apps.apple.com/app/id1593891243) · [The Sweet Setup](https://thesweetsetup.com/apps/best-habit-tracking-app-ios/) · [MacStories](https://www.macstories.net/?p=64432) · [Screens Design: Today](https://screensdesign.com/showcase/today-habit-tracker) · [toolfinder](https://toolfinder.co/best/habit-trackers-ios) · [Habitify case study](https://bootcamp.uxdesign.cc/build-better-habits-with-habitify-a-ui-ux-case-study-e2ed563f97a4) · [Dribbble: Ronas IT](https://dribbble.com/shots/25606751-Habit-Tracker-App) · [Dribbble: Morin](https://dribbble.com/shots/18932568-Morin-Habit-Tracker-App) · [Dribbble: Paperpillar](https://dribbble.com/shots/25043211-Habit-Tracker-App-Exploration) · [Dribbble: Purrweb](https://dribbble.com/shots/20954526-Habit-tracker-app) · [Dribbble: Finch-style](https://dribbble.com/shots/27856267-Finch-style-Habit-Tracker-App-for-Kids-Virtual-Pet-Concept) · [Smashing Magazine](https://smashingmagazine.com/2026/02/designing-streak-system-ux-psychology/) · [Yu-kai Chou](https://yukaichou.com/?p=38981) · [The Decision Lab](https://thedecisionlab.com/insights/consumer-insights/streak-creep-the-perils-of-too-much-gamification) · Apple HIG: [Layout](https://developer.apple.com/design/human-interface-guidelines/layout), [Tab bars](https://developer.apple.com/design/human-interface-guidelines/tab-bars), [Accessibility](https://developer.apple.com/design/human-interface-guidelines/accessibility), [Progress indicators](https://developer.apple.com/design/human-interface-guidelines/progress-indicators), [Gauges](https://developer.apple.com/design/human-interface-guidelines/gauges), [Charts](https://developer.apple.com/design/human-interface-guidelines/charts), [Widgets](https://developer.apple.com/design/human-interface-guidelines/widgets) · [WCAG 2.2](https://www.w3.org/WAI/WCAG22/quickref)
