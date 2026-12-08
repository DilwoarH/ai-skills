# Feature types

Classify the feature in Phase 1, then read its playbook. Each playbook says what to ask first, which sections matter
most, the usual depth, and the trap to watch for. If a feature fits two types, pick the one that drives the
decision (for example, a customer request for a compliance change is Compliance) and mention the other in
Influences.

The full coverage map still applies to every type. The playbook only changes the order and the emphasis.

## New feature

Something users cannot do today.

- **Ask first:** What problem does this solve, for whom? What do they do today instead? How will we know it worked?
- **Matters most:** Users and problem, Success metrics, Options considered, Scope.
- **Usual depth:** Standard. Deep if it changes pricing, data or many teams.
- **Trap:** Jumping to screens before the problem is clear. Hold solution detail until Problem and Outcome are
  Confirmed.

## Enhancement

A change to something that already exists.

- **Ask first:** What is wrong with the current version, and for whom? How many people use it today? Who might be
  hurt by the change?
- **Matters most:** Background (link the existing feature), Success metrics (baseline from current usage), Risks
  (breaking existing habits), Launch and learning.
- **Usual depth:** Quick or Standard.
- **Trap:** Forgetting current users. Ask what changes for people who like it as it is, and record a guardrail.

## Customer / sales request

A named customer or the sales team is asking for it.

- **Ask first:** Which customers asked, and how many? What is at stake (revenue, renewal, deal) and by when? What
  problem are they solving - not what did they ask for?
- **Matters most:** Influences (customer, count, revenue, date), Options (does something existing meet the need?),
  Business impact (plans, pricing).
- **Usual depth:** Standard.
- **Trap:** Building for one customer. Always ask whether others have the same need. If not, record "built for one
  customer" as a risk and consider whether a setting, service or workaround is enough.

## Compliance / regulatory

Required by law, regulation, a standard or a contract (for example GDPR, accessibility, tax, security
certification).

- **Ask first:** Which rule, exactly, and what does it require? What is the deadline? What is the penalty or risk
  if we miss it? What is the smallest change that meets the requirement?
- **Matters most:** Why (the rule, with a link), Influences (type Regulation / compliance), Acceptance criteria
  (mapped to the rule's requirements), Dependencies (legal sign-off), Risks.
- **Usual depth:** Standard or Deep.
- **Trap:** Skipping Do nothing. Still record it, with its legal and financial risk, so readers see why this is not
  optional. Also watch for gold-plating beyond what the rule requires.

## Experiment

We are not sure it will work and want to test it.

- **Ask first:** What do we believe, and what would prove it wrong? What is the test (A/B, fake door, beta)? What
  result means go, and what means stop? How long will it run?
- **Matters most:** Success metrics (with a target and a stop rule), Launch and learning (test design, sample,
  duration), Decision is usually Experiment first.
- **Usual depth:** Standard.
- **Trap:** No stop rule. Write the hypothesis as "We believe <change> will cause <effect> for <users>. We will know
  when <metric> moves from <baseline> to <target> within <time>." Record what happens if it fails.

## Internal tool

For staff, not customers (support tools, admin panels, ops automation).

- **Ask first:** Which team, and what task? How long does it take today, and how often? What breaks or goes wrong?
- **Matters most:** Users and problem (staff roles), Success metrics (time saved, errors, tickets handled),
  Options (spreadsheet, script, off-the-shelf tool).
- **Usual depth:** Quick or Standard.
- **Trap:** No measurable outcome. Use time per task, error rate or volume handled as the primary metric.

## Platform / enabling

Work with no direct user-facing change that makes other features possible (a new permission model, a data
pipeline, a migration).

- **Ask first:** Which future features does this enable? What happens to them if we do not do it? Who inside the
  company benefits?
- **Matters most:** Why (the features it unblocks, linked), Success metrics (internal: delivery time, incidents,
  cost), Dependencies.
- **Usual depth:** Standard or Deep.
- **Trap:** No user outcome at all. Link it to at least one user-facing feature or business metric it unblocks. Hand
  the technical detail to plan-d.

## Removal / deprecation

Taking a feature away or replacing it.

- **Ask first:** How many people use it, and how often? Which customers depend on it (and their revenue)? What will
  they use instead? How much does keeping it cost us?
- **Matters most:** Users and problem (who loses what), Business impact (contracts, support, comms), Launch and
  learning (notice period, migration, timeline), Risks.
- **Usual depth:** Standard. Deep if paying customers rely on it.
- **Trap:** Surprising users. Always plan comms, a notice period and a migration path. Guardrail: churn or
  complaints from affected accounts.

## Bug or feature

Someone reports a "bug" that may be intended behaviour, or asks for a "small fix" that is really new behaviour.

- **Ask first:** What did the user expect, and what happened? Was the current behaviour designed on purpose (check
  the code, docs or earlier records)? How many people hit it?
- **Matters most:** Background (evidence of the intended behaviour), Options (fix, change behaviour, document it
  better), Decision.
- **Usual depth:** Quick.
- **Trap:** Treating it as a bug without checking intent, or as a feature when it is really broken. If it is a real
  bug, say so and suggest a normal bug fix instead of a full record.

## Exploratory

"Should we even do this?" - an early idea that may not go anywhere.

- **Ask first:** What made you think of this? What would have to be true for it to be worth doing? What would we
  stop doing to make room for it?
- **Matters most:** Why, Influences (often weak), Options (always including Do nothing and Defer), Risks and
  assumptions.
- **Usual depth:** Quick or Standard.
- **Trap:** Forcing a Build decision. Defer with a clear trigger, or Experiment first, are often the right answers.
  If the idea is really a whole new product, suggest byd instead.
