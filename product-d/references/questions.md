# Question bank

Questions for each area of the coverage map. They are examples, not a script. Ask only what you need, change the
words to fit the feature, and never ask what the docs, tickets, code or data already answer.

## How to ask good product questions

- **Ask for a story.** "Tell me about the last time a customer hit this." Stories give facts; predictions
  ("Would you use it?") do not.
- **Ask for numbers.** How many, how often, how long, how much money.
- **Ask about the past, not the future.** "What did they do last month?" beats "What would they do?"
- **Separate the need from the request.** When someone asks for a feature, ask what it lets them do. There may be a
  simpler way to meet the need.
- **Ask why, but not more than twice in a row.** It starts to feel like an interrogation.
- **Give options and a recommendation.** "Should this be (a) Pro and Business only (recommended: it gives Sales an
  upgrade reason), (b) all plans, or (c) Business only?"
- **Ask for the edge.** "What happens when there are no results?", "...when the user has no permission?"
- **Name the conflict.** "Earlier you said all plans; now Sales want it Pro-only. Which should win?"

## 1. Problem

- What happens today when <situation>? Tell me about the last time.
- Who has this problem? How often?
- What does it cost them: time, money, errors, frustration, risk?
- How do they work around it today? What is bad about the workaround?
- Is this a new problem, or has it always been there? What changed?

## 2. Users and jobs

- Who will use this? Are there different types of user (admin, member, guest, customer, staff)?
- What job are they trying to get done when they need this?
- What triggers the need? What do they do just before and just after?
- Where and how do they use it: desktop or phone, daily or monthly, in a hurry or not?
- Are there users this could hurt or confuse?
- Do any users have accessibility needs we should plan for?

## 3. Influences and evidence

- What prompted this now?
- Who asked for it? How many customers or users, and which segment?
- Is there revenue or a contract at stake? How much, and by when?
- What data supports it: support tickets, usage analytics, research, sales notes?
- Is this one loud voice, or a pattern? How do we know?
- Is a competitor doing this? Have we lost deals because of it?
- Is there a goal, OKR or strategy this serves?
- Is there a legal, regulatory or contractual reason?

## 4. Outcome and metrics

- How will we know this worked? What will be different?
- Which number should move? From what to what, by when?
- What must not get worse while we do this (speed, conversion, support load, cost)?
- Can we measure it today? If not, what do we need to track?
- What would make us call this a failure?
- See [metrics.md](metrics.md) for metric ideas by feature type.

## 5. Strategic fit

- Which goal or OKR does this support?
- Why now, rather than next quarter?
- What are we not doing if we do this?
- Does it fit who we want to serve, or pull us toward a different customer?

## 6. Options

- What happens if we do nothing for six months?
- Does anything we already have meet this need, even partly (a setting, the API, an integration, a workaround)?
- Is there a product we could buy or integrate instead?
- What is the smallest thing we could ship to learn if this works?
- Could we test demand before building (a fake door, a manual service, a beta)?
- If we could only do half, which half?

## 7. Scope

- What must be in the first version for it to be useful?
- What would be nice but can wait?
- What should we explicitly say no to, so nobody expects it?
- Who is in and out: which plans, roles, regions, platforms?

## 8. Experience

- Walk me through the user's steps from start to finish.
- Where does it start (a page, an email, a notification)? Where does it end?
- What does the user see when there is nothing yet (empty state)?
- What happens when something goes wrong (error, timeout, invalid input)?
- What happens when the user is not allowed (role, plan, limit)?
- Are there limits (size, count, date range)? What happens at the limit?
- Is there an existing pattern in the product we should reuse?

## 9. Business impact

- Which plans get it? Does it change pricing or packaging?
- What will Support need: docs, macros, training?
- What will Sales and Marketing need: messaging, a launch, a customer list to tell?
- Does it touch personal data, consent, contracts or compliance?
- Does it change costs (infrastructure, third-party fees)?
- Does any other team need to change how they work?

## 10. Risks and assumptions

- What has to be true for this to succeed? How sure are we?
- What could go wrong for users? For the business?
- What could this break or make worse?
- What would make us regret building it?
- Is this hard to undo once released?

## 11. Dependencies

- Does this depend on another team, system, partner or vendor?
- Is there a date we must hit (renewal, regulation, event)?
- Does anything else depend on this?

## 12. Launch and learning

- Should everyone get it at once, or start with a flag, beta or percentage?
- Who needs to know, and how (changelog, email, in-app, sales briefing)?
- When will we review the results, and who will look?
- What would make us switch it off or roll it back?
- After review, what are the options: keep, iterate, remove?

## Readback

Use this at the end of the interview:

> Here is what I have:
> - Feature: For <who>, <feature> lets them <do what>, so that <outcome>.
> - Driven by: <main influence>.
> - Success: <primary metric, baseline to target, by when>. Guardrail: <metric>.
> - Scope: <in>. Not included: <out>.
> - Leading option: <option>, because <reason>.
>
> Is this right? What is missing or wrong?
