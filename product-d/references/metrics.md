# Success metrics

Every record needs at least one **primary** metric and at least one **guardrail** metric. Leading metrics are
optional. Each metric needs a baseline, a target, a timeframe and a way to measure it.

## Kinds of metric

| Kind | What it is | Example |
|---|---|---|
| Primary | The outcome the feature exists to move. If this does not move, the feature did not work | 40% of finance admins export monthly |
| Guardrail | Something that must not get worse because of the feature | Page load p95 stays under 1.4 s |
| Leading | An early signal that predicts the primary metric, visible sooner | 200 exports in the first week |

## What makes a good metric

- **It measures an outcome, not an output.** "Feature shipped" or "button added" is not a success metric.
  "Fewer support tickets" or "more teams invite a colleague" is.
- **It is specific.** Name the users, the action, the number and the date: "Weekly active Pro admins who use
  bulk edit: 0 to 25% within 8 weeks of launch."
- **It has a baseline.** If you do not have one, write `Unknown - measure first` and add a Next step to track it
  before launch. A target without a baseline is a guess.
- **It is something the feature can move.** Company revenue is usually too broad. Pick the nearest number the feature
  directly affects.
- **It can be measured.** Name the event, report or tool. If it cannot be measured yet, that is a Next step.
- **The target is honest.** If the user does not know what is realistic, record the target as an estimate and say
  what it is based on.

## Frameworks to borrow from

Use these for ideas, not as forms to fill in.

**HEART** (Google) - for user experience features:

| Category | Question | Example metric |
|---|---|---|
| Happiness | Do users like it? | Satisfaction score, NPS comments |
| Engagement | Do they use it often? | Uses per user per week |
| Adoption | Do new users start using it? | % of eligible users who try it in 30 days |
| Retention | Do they keep using it? | % still using it after 8 weeks |
| Task success | Can they do the job? | Completion rate, time on task, error rate |

**Pirate metrics (AARRR)** - for growth and commercial features: Acquisition, Activation, Retention, Referral,
Revenue.

## Metric ideas by feature type

| Feature type | Primary metric ideas | Guardrail ideas |
|---|---|---|
| New feature | Adoption, task success, retention of users who use it | Performance, support tickets, conversion on nearby flows |
| Enhancement | Task success or time on task vs the old version | Usage of the old flow, complaints, errors |
| Customer / sales request | Renewal or deal won, requesting customers using it, related tickets down | Effort spent on one-customer features, performance |
| Compliance / regulatory | Requirement met by the deadline (audit pass, checklist complete) | Conversion and drop-off caused by new steps |
| Experiment | The hypothesis metric, with a stop rule | Revenue, conversion, error rate in the test group |
| Internal tool | Time per task, errors, volume handled per person | Customer-facing response time, data quality |
| Platform / enabling | Lead time for the features it unblocks, incidents, cost | Performance, downtime during migration |
| Removal / deprecation | Cost or maintenance saved, % migrated to the replacement | Churn and complaints from affected accounts |
| Bug or feature | Related tickets down, task success | Regressions |
| Exploratory | Signal of demand (sign-ups, clicks on a fake door, research findings) | Time and effort spent |

## After launch

When the record is reopened after launch, add an `Actual` value to each metric (in the Target cell or a note
below the table), and record a decision on what to do next: keep, iterate, roll back or remove.
