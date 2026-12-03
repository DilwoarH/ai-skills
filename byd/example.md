<!-- Example saved as .specs/proposals/2026-12-03-desk-booking.md -->
# Desk booking for the Leeds office

Status: Ready to propose

Author: Sam Patel

Date: 2026-12-03

Version: 1.0

Decision needed from: Operations director and IT manager

## 1. Summary

A web page that lets staff book a desk in the Leeds office, so that nobody arrives to find no free desk.

The office has 25 desks and 40 staff who work there on some days. On busy days, staff arrive and find no desk.
We propose a simple booking page in the company intranet. Staff book a desk up to 14 days before they come in.
The estimated effort is 3 weeks for one developer. We ask for approval to start in January 2027.

## 2. Problem

- Current situation: Staff do not book desks. They come in and look for a free desk.
- Who has the problem: The 40 staff who work in the Leeds office 1 to 3 days each week.
- Effect: In the last 8 weeks, staff reported 19 days with no free desk. Each time, 1 to 4 people went home or worked in the kitchen.
- Evidence: Messages in the #leeds-office channel, October and November 2026.
- If we do nothing: Staff lose time and trust in the office. Two team leads said that their teams will not come to the office.

## 3. Proposed solution

Staff open the "Desks" page in the intranet. The page shows a plan of the office and the free desks for a date.
The user selects a desk and a date, and the page books it. The user can cancel a booking.

At 10:00, the system releases each desk that has no check-in. This lets other staff use desks that people booked
but did not use.

## 4. Users and stakeholders

| User or stakeholder | Need | Context of use |
|---|---|---|
| Office staff | Know that a desk is free before they travel | On a phone, the evening before or in the morning |
| Office manager | See how many desks people use | At a desk, each week |
| IT team | A tool that is easy to maintain | Maintains the intranet |

## 5. Goals and success measures

| ID | Goal | Measure | Target |
|---|---|---|---|
| G1 | Nobody arrives with no desk | Days with a reported desk problem | 0 days in March 2027 |
| G2 | Staff use the tool | Percentage of office visits with a booking | 80% by end of March 2027 |

## 6. Scope

### In scope

- Book, view and cancel a desk, up to 14 days before the date.
- Check in, and release of desks with no check-in at 10:00.
- A weekly use report for the office manager.

### Out of scope

- Meeting rooms. They have a booking system in Outlook already.
- Other offices. We will examine them after 3 months of use in Leeds.

## 7. User journeys

### J1: Book a desk

1. The user opens the Desks page and selects a date.
2. The page shows the office plan. Free desks are green.
3. The user selects a desk and selects "Book".
4. The page shows the booking and sends a calendar invitation.

```mermaid
flowchart LR
  A[Select date] --> B[See free desks] --> C[Select desk] --> D[Book] --> E[Calendar invitation]
```

## 8. Requirements

### Functional requirements

#### R1: Book a desk

The system MUST let a signed-in user book one free desk for one date, up to 14 days before that date.

Scenario: Book a free desk

- GIVEN desk 12 is free on 2027-01-20
- WHEN Asha books desk 12 for 2027-01-20
- THEN desk 12 shows as booked by Asha for that date

#### R2: One booking each day

The system MUST NOT let a user book more than one desk for the same date.

Scenario: Second booking on the same date

- GIVEN Asha has a booking on 2027-01-20
- WHEN Asha tries to book a second desk for 2027-01-20
- THEN the page shows "You already have a desk on this date" and does not make the booking

#### R3: Release desks with no check-in

At 10:00 local time, the system MUST release each booked desk that has no check-in for that date.

Scenario: No check-in

- GIVEN Ben booked desk 4 for today and did not check in
- WHEN the time is 10:00
- THEN desk 4 shows as free

### Quality requirements

#### R4: Accessibility

The Desks page MUST meet WCAG 2.2 level AA. Users MUST be able to book a desk from a list, without the office plan.

Scenario: Screen reader user

- GIVEN a user has a screen reader
- WHEN the user opens the Desks page
- THEN the user can find and book a free desk from the list view

## 9. Conventions

| Area | Convention | How this proposal uses it | Why |
|---|---|---|---|
| Sign-in | Company single sign-on (Microsoft Entra ID) | The page uses the current intranet sign-in | Staff do not need a new password. IT already maintains it. |
| Accessibility | WCAG 2.2 AA | R4 | It is the company policy for all internal tools. |
| Design | Intranet design system | The page uses the current components | It looks the same as other intranet pages, and it is faster to build. |
| Desk release | "Check-in or release" (common in desk booking products) | R3 | It stops booked desks that nobody uses. |

### Deviations

None.

## 10. Decisions

### D1: Build or buy

- Options: Buy a desk booking product, build a page in the intranet
- Decision: Build a page in the intranet
- Why: Products cost about £3 for each user each month (Estimate, from 3 vendor price pages). For 40 users, a simple page costs less after 1 year. IT can maintain it.
- Convention: None
- Source: User

### D2: Release time

- Options: 09:30, 10:00, 11:00
- Decision: 10:00
- Why: Most staff arrive before 09:30. Trains from York arrive at 09:45. 10:00 gives them time to check in.
- Convention: None
- Source: Recommended

### D3: How far ahead users can book

- Options: 7 days, 14 days, no limit
- Decision: 14 days
- Why: Staff plan office days 1 to 2 weeks ahead. A limit stops users who book desks for weeks and do not use them.
- Convention: Many desk booking products use 14 days by default.
- Source: Convention

## 11. Assumptions

| ID | Assumption | Risk if incorrect | Agreed by user |
|---|---|---|---|
| A1 | The intranet can show a new page with the current sign-in | Effort increases by about 1 week | Yes |
| A2 | Staff will check in on their phones | R3 releases desks that people use. Add a check-in QR code on each desk. | Yes |

## 12. Risks

| ID | Risk | Likelihood | Effect | Mitigation |
|---|---|---|---|---|
| K1 | Staff do not use the tool | Medium | High | The office manager tells all staff. Team leads book for their team for the first 2 weeks. |
| K2 | Staff book desks and do not come in | Medium | Medium | R3 releases these desks at 10:00. |

## 13. Alternatives considered

| Alternative | Advantages | Disadvantages | Why we did not select it |
|---|---|---|---|
| Do nothing | No cost | The problem continues. Teams do not come to the office. | The cost is higher than 3 weeks of work. |
| Shared spreadsheet | Fast to start | No release of desks. People change other people's rows. | It does not solve R2 or R3. |
| Buy a product | Many features | About £1,440 each year. A new vendor to approve. | See D1. |

## 14. Cost, effort and timeline

- Effort: 3 weeks for one developer (Estimate, based on 2 similar intranet pages).
- Cost: No new licences. Developer time only.
- People: 1 developer, the office manager to test.
- Phases:
  1. Build: booking, cancel and check-in - 2 weeks
  2. Test with 10 staff, then release to all - 1 week

## 15. Open questions

None.

## 16. Glossary

| Term | Meaning |
|---|---|
| Booking | A desk that is kept for one user on one date |
| Check-in | The action that tells the system that the user is at the booked desk |
| Release | The change of a booked desk to a free desk |

## Appendix A: Interview record

- Round 1: Problem and users. 40 staff, 25 desks, 19 problem days in 8 weeks.
- Round 2: Outcome and scope. Goal is zero problem days. Meeting rooms are out of scope.
- Round 3: Rules. One desk each day, 14-day limit, release at 10:00 (recommended, user agreed).
- Round 4: Audience. The operations director cares about cost. The IT manager cares about maintenance.

## Appendix B: Sources

- #leeds-office channel messages, October to November 2026: problem days.
- Company accessibility policy, version 3: WCAG 2.2 AA for internal tools.
