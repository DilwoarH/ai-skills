<!-- Example saved as .specs/features/2026-12-08-csv-invoice-export.md
     A customer-requested feature at Standard depth. The company, customers and numbers are fictional. -->
# CSV invoice export

Status: Decided

Decision: Build

Owner: Priya Shah

Date: 2026-12-08

Version: 1.0

Type: Customer / sales request

Depth: Standard

Decision makers: Priya Shah (Head of Product), Tom Reed (Engineering Manager)

## Executive summary

- **Feature:** For finance admins, CSV invoice export lets them download a month of invoices with line items, so
  that they can load them into their accounting tool without retyping.
- **Problem:** Finance admins copy invoices by hand into Xero and QuickBooks each month. It takes about 3 hours and
  causes VAT errors. 41 support tickets asked for an export in the last 90 days.
- **Driven by:** 14 Pro customers, including Acme Ltd, whose £120k ARR renewal in March depends on it.
- **Decision:** Build a CSV export for Pro and Business plans, released to 10% first. A CSV works with every
  accounting tool, and a direct Xero integration costs 4 times more for 60% of these customers.
- **Success looks like:** 40% of Pro finance admins export at least once a month by end of Q1 2027, and export
  support tickets fall from 41 to under 10 per quarter.
- **Next step:** Tom Reed to write the plan-d technical plan by 2026-12-15.

## What

For finance admins, CSV invoice export lets them download a month of invoices with line items, so that they can load
them into their accounting tool without retyping.

Admins choose a date range on the Invoices page and download one CSV file. Each row is one invoice line, with the
invoice number, date, customer, description, net amount, VAT rate, VAT amount and total. The format matches the
standard import layout that Xero and QuickBooks accept.

## Why

Finance admins re-enter every invoice by hand at month end. This is slow (about 3 hours a month for a typical Pro
customer) and causes VAT mistakes that they then have to correct with their accountant. It is now the most common
feature request from Pro customers, and Acme Ltd has said they will not renew without it.

It supports the 2027 goal "Reduce Pro churn from 4% to 3% a month". If we do nothing, Acme is likely to leave in
March and support keeps handling around 14 export tickets a month.

## Background

- Support tag `export-request`: 41 tickets, 2026-09-08 to 2026-12-07 (Zendesk view "Export requests").
- Sales note from Acme renewal call, 2026-11-28 (CRM, Acme account).
- The public API already has `GET /invoices`, but only 3% of Pro customers use the API (Q2).
- Xero and QuickBooks CSV import formats: their public help centre import guides.
- No earlier record in `.specs/features/` for exports.

## Influences

| ID | Influence | Type | Source | Weight |
|---|---|---|---|---|
| I1 | Acme Ltd will not renew (£120k ARR, March 2027) without an export | Sales / deal | CRM note 2026-11-28 | Strong |
| I2 | 41 support tickets asking for an export in 90 days, from 14 Pro customers | Support data | Zendesk tag `export-request` | Strong |
| I3 | 2027 goal: reduce Pro churn from 4% to 3% a month | Strategy / OKR | 2027 product strategy doc | Medium |
| I4 | Two main competitors offer CSV and PDF export | Competitor | Competitor help centres | Weak |

The 14 customers are all Pro plan, UK-based, 20 to 200 staff. 9 use Xero, 4 use QuickBooks and 1 uses Sage (Q4).

## Users and problem

| User | Job to be done | Pain today | Context |
|---|---|---|---|
| Finance admin | Get last month's invoices into the accounting tool to close the books | About 3 hours of copying each month, plus VAT errors | Desktop, once a month, first week of the month |
| Accountant (external) | Check VAT returns are correct | Receives hand-typed data with mistakes | Gets the file from the finance admin |

## Success metrics

| ID | Metric | Kind | Baseline | Target | By when | How measured |
|---|---|---|---|---|---|---|
| M1 | Pro finance admins who export at least once a month | Primary | 0% (feature does not exist) | 40% | End of Q1 2027 | Product analytics event `invoice_export_downloaded` |
| M2 | Support tickets tagged `export-request` | Primary | 41 per quarter | Under 10 per quarter | Q1 2027 | Zendesk tag report |
| M3 | Invoices page load time (p95) | Guardrail | 1.2 s | No worse than 1.4 s | From launch | APM dashboard |
| M4 | Acme Ltd renews | Leading | Not renewed | Renewed | March 2027 | CRM |

## Options considered

| Option | Benefit | Cost or effort | Main risk | Score (Impact / Effort) |
|---|---|---|---|---|
| Do nothing | No build cost | None | Acme churns (£120k ARR). Tickets continue | Low / None |
| Point customers to the API | Already exists | S (docs only) | Finance admins are not technical; 3% use the API | Low / Low |
| CSV export | Works with every accounting tool. Simple | M | Format differences between tools | High / Medium |
| Direct Xero integration | No file handling for Xero users | L (about 4x CSV) | Covers 9 of 14 customers only. Ongoing maintenance | Medium / High |

Recommended: CSV export - it solves the problem for all 14 customers and every accounting tool, at a quarter of the
cost of the Xero integration.

## Decision register

| ID | Decision | Options considered | Choice | Why | Source | Decided by | Date | Status |
|---|---|---|---|---|---|---|---|---|
| D1 | Which format? | CSV; Excel; PDF; Direct Xero integration | CSV | Every accounting tool imports CSV. Xero covers 9 of 14 only (Q4, Q9) | Recommended | Priya Shah | 2026-12-08 | Accepted |
| D2 | Which plans get it? | All plans; Pro and Business; Business only | All plans | Initial view: exports are a basic expectation (Q5) | User | Priya Shah | 2026-12-08 | Superseded by D6 |
| D3 | Invoice-level or line-level rows? | One row per invoice; one row per line | One row per line | Finance needs line-level VAT rates for VAT returns (Q7) | User | Priya Shah | 2026-12-08 | Accepted |
| D4 | Maximum date range per export? | 1 month; 12 months; unlimited | 12 months | Covers a financial year. Keeps file size under 10 MB for the largest Pro customer (Q8) | Recommended | Tom Reed | 2026-12-08 | Accepted |
| D5 | Rollout? | Everyone at once; 10% then everyone; beta list only | 10% for 2 weeks, then everyone | Lets us watch M3 (page load) before full release (Q11) | Recommended | Tom Reed | 2026-12-08 | Accepted |
| D6 | Which plans get it? | All plans; Pro and Business; Business only | Pro and Business | Sales want it as a Pro upgrade reason. Free users raised 0 of the 41 tickets (Q12) | User | Priya Shah | 2026-12-08 | Accepted |
| D7 | Overall decision | Build; Defer; Don't build; Reuse (API) | Build CSV export | Strong evidence (I1, I2), clear metrics, medium effort | User | Priya Shah, Tom Reed | 2026-12-08 | Accepted |

## Scope

- Export invoices to CSV from the Invoices page, for a chosen date range of up to 12 months.
- One row per invoice line, with the columns in What.
- Available to Pro and Business plans, for users with the Finance admin or Owner role.

## Out of scope

- Direct integrations with Xero, QuickBooks or Sage. Revisit if M1 passes 40% (see Next steps).
- PDF or Excel export. No customer asked for them (Q6).
- Scheduled or emailed exports. Asked by 1 customer only (Q10).
- Exporting credit notes. Planned as a separate record.

## User journey

1. The finance admin opens Invoices.
2. They select Export, choose a date range and select Download CSV.
3. The file downloads. If there are no invoices in the range, they see a message and no file downloads.
4. They import the file into their accounting tool.

## Acceptance criteria

### AC1: Export a date range

The feature SHALL let a Finance admin or Owner on a Pro or Business plan download a CSV of all invoice lines dated
within a chosen range.

#### Scenario: Normal export

- GIVEN a Pro account with 120 invoices in November 2026
- WHEN the finance admin exports 1 to 30 November 2026
- THEN a CSV downloads with one row per invoice line and the columns listed in What

### AC2: Range limit

The feature SHALL NOT allow a range longer than 12 months.

#### Scenario: Range too long

- GIVEN the export dialog is open
- WHEN the user picks a range of 13 months
- THEN Download CSV is disabled and a message says "Choose 12 months or less"

### AC3: Empty range

The feature SHALL tell the user when the range has no invoices, and SHALL NOT download an empty file.

#### Scenario: No invoices

- GIVEN no invoices exist in January 2025
- WHEN the user exports January 2025
- THEN they see "No invoices in this date range" and no file downloads

### AC4: Plan and role access

The feature SHALL be visible only to Finance admin and Owner roles on Pro and Business plans.

#### Scenario: Free plan

- GIVEN a Free plan owner
- WHEN they open Invoices
- THEN they see Export with a Pro badge, and selecting it opens the upgrade page

## Business impact

- Pricing and plans: Pro and Business only (D6). No price change.
- Revenue: protects £120k ARR (Acme). Possible upgrade reason for Free plans (Unknown - track upgrades from the badge).
- Support: new help article "Export invoices to Xero, QuickBooks or Sage". Macro for the `export-request` tag.
- Sales and marketing: changelog entry. Sales to tell Acme and the other 13 customers directly.
- Legal, privacy and security: the file contains customer names and amounts already visible to these roles. No new
  personal data. Download is logged in the audit log.
- Other teams: None.

## Risks and assumptions

| ID | Risk or assumption | Kind | Likelihood | Impact | Mitigation or how we will check |
|---|---|---|---|---|---|
| R1 | Accounting tools reject the column layout | Risk | Medium | High | Test imports into Xero, QuickBooks and Sage before full release |
| R2 | Large exports slow the Invoices page | Risk | Low | Medium | Generate the file in the background. Watch M3 during the 10% rollout |
| R3 | Acme needs more than CSV to renew | Assumption | Low | High | Sales to confirm with Acme by 2026-12-15 (OQ1) |
| R4 | Finance admins are the only users who need this | Assumption | Medium | Low | Check who downloads, by role, after launch |

## Dependencies

- Background jobs service (exists, owned by Platform team) - no change needed.
- Help article from Support - needed by launch.

## Launch and learning

- Rollout: feature flag, 10% of Pro and Business accounts for 2 weeks, then all (D5).
- Comms: changelog, in-app tip on the Invoices page, direct email from Sales to the 14 requesting customers.
- Review: Priya Shah reviews M1 to M3 two weeks after full release, and M1 and M2 at end of Q1 2027.
- Rollback or stop rule: switch off the flag if M3 p95 goes above 1.4 s or the error rate on exports is above 2%.

## Diagrams

### Export flow

What happens when a finance admin exports.

```mermaid
flowchart LR
  A[Invoices page] --> B[Export dialog]
  B --> C{Invoices in range?}
  C -- yes --> D[CSV downloads]
  C -- no --> E[Message: no invoices]
  D --> F[Import into Xero / QuickBooks / Sage]
```

### Export dialog

The dialog the user sees after selecting Export.

```text
+--------------------------------------------+
| Export invoices                        [x] |
+--------------------------------------------+
| From  [ 01/11/2026 ]   To  [ 30/11/2026 ]  |
| Choose up to 12 months.                    |
|                                            |
| Includes one row per invoice line, with    |
| VAT. Works with Xero, QuickBooks and Sage. |
|                                            |
|            [ Cancel ]  [ Download CSV ]    |
+--------------------------------------------+
```

## Open questions

| ID | Question | Owner | Date needed |
|---|---|---|---|
| OQ1 | Does Acme need anything beyond CSV to renew? | Sam Lee (Sales) | 2026-12-15 |

## Next steps

- [ ] Write the plan-d technical plan, linking this record - Tom Reed - 2026-12-15
- [ ] Confirm Acme's needs (OQ1) - Sam Lee - 2026-12-15
- [ ] Add the `invoice_export_downloaded` analytics event - Tom Reed - with the build
- [ ] Draft the help article - Support - before launch
- [ ] Revisit a direct Xero integration if M1 passes 40% - Priya Shah - end of Q1 2027

## Glossary

| Term | Meaning |
|---|---|
| ARR | Annual recurring revenue: how much a customer pays per year |
| CSV | Comma-separated values: a plain spreadsheet file that most tools can import |
| Invoice line | One item on an invoice, with its own amount and VAT rate |
| p95 | The time within which 95% of page loads finish |
| VAT | Value added tax, charged on most UK sales |

## Question log

| ID | Round | Question | Answer | Answered by | Date | Led to |
|---|---|---|---|---|---|---|
| Q1 | 1 | What happens today when a finance admin needs invoices in their accounting tool? | They copy each invoice by hand. About 3 hours a month for a typical Pro customer | Priya Shah | 2026-12-08 | Why |
| Q2 | 1 | Could they use the existing `GET /invoices` API? | In theory, but finance admins are not technical. 3% of Pro customers use the API | Priya Shah | 2026-12-08 | Options |
| Q3 | 1 | How many customers have asked, and where? | 41 tickets from 14 Pro customers in 90 days, plus Acme's renewal call | Priya Shah | 2026-12-08 | I1, I2 |
| Q4 | 2 | Which accounting tools do these 14 customers use? | 9 Xero, 4 QuickBooks, 1 Sage | Research (CRM integrations field) | 2026-12-08 | D1 |
| Q5 | 2 | Which plans should get the export? | All plans - it feels like a basic feature | Priya Shah | 2026-12-08 | D2 |
| Q6 | 2 | Has anyone asked for PDF or Excel? | No | Research (Zendesk search) | 2026-12-08 | Out of scope |
| Q7 | 2 | Do they need line items, or invoice totals only? | Line items - VAT rates differ per line | Priya Shah | 2026-12-08 | D3, AC1 |
| Q8 | 3 | What is the longest date range they need? | Recommended 12 months to cover a financial year; user agreed | Tom Reed | 2026-12-08 | D4, AC2 |
| Q9 | 3 | What happens if we don't build this in the next 6 months? | Acme likely churns in March; tickets continue | Priya Shah | 2026-12-08 | Options |
| Q10 | 3 | Do they need scheduled or emailed exports? | One customer asked. Not for v1 | Priya Shah | 2026-12-08 | Out of scope |
| Q11 | 4 | How should we release it? | Delegated | Tom Reed | 2026-12-08 | D5 |
| Q12 | 4 | Sales want this to drive Pro upgrades. Should we revisit D2 (all plans)? | Yes - Pro and Business only. No Free users asked | Priya Shah | 2026-12-08 | D6, AC4 |
| Q13 | 4 | Readback: is the summary right? Anything missing? | Correct. Add Sage to the tool list | Priya Shah | 2026-12-08 | What |
| Q14 | 5 | Build the CSV export as recommended? | Yes | Priya Shah, Tom Reed | 2026-12-08 | D7 |

## Change history

| Version | Date | Change | By |
|---|---|---|---|
| 0.1 | 2026-12-08 | Record created | Priya Shah |
| 0.2 | 2026-12-08 | D2 superseded by D6 (Pro and Business only) | Priya Shah |
| 1.0 | 2026-12-08 | Decision: Build. Status set to Decided | Priya Shah |
