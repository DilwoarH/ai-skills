# Interview questions

Use these questions to fill the coverage map. They are examples, not a script. Ask only the questions that you need,
and change the words to fit the user's idea. Do not ask a question that the codebase, the documents or research can
answer.

## Good questions

- **Ask for a story.** "Tell me about the last time this problem happened." Stories give facts. Opinions about the
  future ("Would you use this?") are not reliable.
- **Ask for numbers.** "How many people?", "How often?", "How long does it take now?"
- **Ask for the edge.** "What happens if the payment fails?", "What happens if two people book the same room?"
- **Give options and a recommendation.** "Should users sign in with (a) email link (recommended: no passwords to
  forget, and most small apps do this), (b) password, or (c) Google account?"
- **Ask why, one level.** When the user asks for a feature, ask what it lets them do. The need can have a more simple
  solution. Do not ask "why" more than twice in a row. It can annoy the user.

## Questions by area

### 1. Problem

- What happens today when <the situation> occurs? Tell me about the last time.
- Who has this problem? How often?
- What does it cost them: time, money, mistakes or frustration?
- What do people do today to solve it? What is bad about that solution?
- What happens if nobody builds this?

#### Similar products

Ask these after Problem and Users are confirmed. See "Challenge with similar products" in SKILL.md.

- <Product> already does <similar thing>. What does it not do for you?
- Did you try <product>? What happened?
- What in <product> do you want to keep? What do you want to avoid?
- If <product> added <the missing feature>, would you still build this?

### 2. Users

- Who will use it? Are there different types of user (for example: customer, staff, administrator)?
- How much technical skill do they have?
- Where and when do they use it: at a desk, on a phone, outside, in a hurry?
- Do any users have accessibility needs, for example screen readers or low vision?
- How many users do you expect at the start? In one year?

### 3. Outcome

- How will you know that it works? What will be different?
- Which number will change, and by how much? By what date?
- What is the one thing it must do well?

### 4. Core journey

- Walk me through the first time someone uses it, step by step.
- What does the user do most often?
- Where does the journey start (an email, a link, an app icon)? Where does it end?

### 5. Scope

- What is the smallest version that solves the problem?
- What do you want later, but not in the first version?
- Is there something that people will expect, but that you do not want to include?

### 6. Features and rules

- What information does the user give? What does the solution give back?
- Are there rules or limits (for example: "one booking each day", "only managers can approve")?
- What happens when something goes wrong?
- Does it need notifications? By email, text message or push?

### 7. Data

- What information does the solution keep?
- Is any of it personal data (names, emails, health, location, payment)?
- Where does the data come from? Who owns it?
- How long must you keep it? Who can delete it?

### 8. Integrations

- Does it connect to other systems, for example calendars, payment, sign-in, email or a company database?
- Does it replace an existing tool? Must data move from that tool?
- Is there an existing system, design system or brand that it must fit?
- Does your organisation already use a platform for payments, sign-in or email? (For UK government, recommend
  GOV.UK Pay, GOV.UK Notify and GOV.UK One Login. For other projects, recommend a product such as Stripe.
  See [reuse.md](reuse.md).)
- Is there an approved vendor list that the solution must use?

### 9. Quality needs

- Security: who can see what? Does it need sign-in? Roles?
- Privacy: which laws apply (for example GDPR in the UK and EU)?
- Accessibility: is there a legal or contract need (for example WCAG 2.2 AA for public sector sites)?
- Performance: how fast must it respond? How many users at the same time?
- Reliability: what happens if it stops for one hour? For one day?
- Languages and regions: which languages, currencies and time zones?

### 10. Constraints

- What is the budget? Is there a fixed date?
- Who will build it and who will maintain it?
- Must it use a specific technology, platform or vendor?
- Are there company policies or approvals that apply?

### 11. Risks

- What is the most likely reason that this fails?
- What do you not know yet?
- Which assumption, if incorrect, causes the largest problem?

### 12. Audience

- Who will read this proposal? Who makes the decision?
- What do they care about most: cost, risk, time, customers?
- What objection will they have? How do you answer it?
- Is there a format or template that they expect?
