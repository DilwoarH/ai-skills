# Conventions that the proposal uses

These are the document conventions that byd follows, and the reason for each. Each one is common in specifications
and proposals, so reviewers know them. If the user's organisation has its own template or conventions, use those,
and record the change in the Decisions section.

| Convention | Where byd uses it | Why |
|---|---|---|
| ASD-STE100 Simplified Technical English | All text | Short, simple sentences and one meaning for each word make the text clear to all readers. See [ste100.md](ste100.md). |
| RFC 2119 and RFC 8174 keywords (MUST, MUST NOT, SHOULD, MAY) | Requirements | Reviewers know these words. Each keyword gives the priority in one word. |
| ISO/IEC/IEEE 29148 requirement qualities | Requirements | Each requirement must be necessary, singular, unambiguous, feasible and verifiable. This makes it possible to test the requirement. |
| GIVEN / WHEN / THEN scenarios (Gherkin) | Requirements | A scenario shows how to test a requirement. Teams can change it into an automated test. |
| Architecture Decision Records (ADR, Michael Nygard) | Decisions | Each decision has its context, the options, the decision and the reason. Readers can see why, without the conversation. |
| Design docs and RFCs (for example IETF, Rust RFCs, Python PEPs) | Section order | Summary first, then problem, solution, alternatives and open questions. Readers who decide can stop after the Summary. |
| "Do nothing" as an alternative | Alternatives considered | It shows the cost of no action. Approvers usually ask for it. |
| SMART goals (specific, measurable, achievable, relevant, time-bound) | Goals and success measures | A goal with a number and a date shows if the solution worked. |
| Likelihood and effect risk table | Risks | Common in project management (for example PRINCE2 and PMBOK). Readers can compare risks quickly. |
| ISO 8601 dates (YYYY-MM-DD) | All dates | One format with no ambiguity between countries. |
| Mermaid diagrams, text wireframes | User journeys | Diagrams as text show changes in a diff and display on GitHub, GitLab and most Markdown viewers. |

## Domain conventions

Also find the conventions of the solution's domain in Phase 3. Some common examples:

| Domain | Convention |
|---|---|
| Accessibility | WCAG 2.2 level AA |
| Personal data | GDPR (UK and EU), CCPA (California), or the local law |
| Security | OWASP Top 10, OWASP ASVS |
| Payments | PCI DSS. Use a payment provider so that the solution does not keep card data. |
| Sign-in | OAuth 2.0 and OpenID Connect. Use an identity provider in place of a custom password system. |
| Mobile apps | Apple Human Interface Guidelines, Material Design |
| Common functions | Use an existing platform, not a custom build. See [reuse.md](reuse.md). |
| Public sector (UK) | GOV.UK Service Standard (https://www.gov.uk/service-manual/service-standard), Government design principles (https://www.gov.uk/guidance/government-design-principles) and GOV.UK Design System |
| User-facing services (all sectors) | GOV.UK Service Standard and Government design principles. Use them to test each decision: start with user needs, solve the whole problem, make it simple, make it for everyone, and measure success. |
| APIs | OpenAPI, REST or GraphQL conventions, semantic versioning |
| Health data | HIPAA (US), NHS DSPT (UK) |

Record each convention that applies in section 9 of the proposal, with the reason. If the proposal does not follow a
convention, give the reason in the Deviations part of section 9.
