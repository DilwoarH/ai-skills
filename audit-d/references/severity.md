# Severity

Severity answers one question: **how urgently must this be fixed?**
It combines **impact** (how bad if exploited) and **likelihood** (how easy to exploit). This is a simplified
form of the OWASP Risk Rating Methodology, chosen because anyone can apply it without a calculator.

## Step 1 - Impact

| Impact | Meaning |
|---|---|
| **High** | Attacker can take over accounts or the server, read or change other users' data, move money, or take the service down. |
| **Medium** | Attacker can read or change limited data, act as another user in a limited way, or degrade the service. |
| **Low** | Attacker learns a little (versions, internal paths), or the harm is small and contained. |

## Step 2 - Likelihood

| Likelihood | Meaning |
|---|---|
| **High** | Anyone on the internet can do it, with no account or with a free account, using a browser or simple script. |
| **Medium** | Needs a specific role, user interaction (clicking a link), or some skill or insider knowledge. |
| **Low** | Needs admin access, physical access, an unusual configuration, or a chain of other bugs. |

## Step 3 - Severity

| Impact \ Likelihood | High | Medium | Low |
|---|---|---|---|
| **High** | Critical | High | Medium |
| **Medium** | High | Medium | Low |
| **Low** | Medium | Low | Low |

**Info** is for hardening advice and good-practice gaps that are not exploitable on their own (for example a
missing `Referrer-Policy` header).

## What each level means for the reader

| Severity | Plain meaning | Suggested fix time |
|---|---|---|
| **Critical** | Being exploited would be a serious incident. Fix now. | Same day; consider taking the feature offline. |
| **High** | Serious, and realistic for an attacker. | Within 1 week. |
| **Medium** | Real risk, but harder to exploit or less damaging. | Within 1 month. |
| **Low** | Minor risk. | Next planned work. |
| **Info** | Improvement, not a vulnerability. | When convenient. |

## Examples

| Finding | Impact | Likelihood | Severity |
|---|---|---|---|
| SQL injection in a public search box | High | High | Critical |
| Live payment API key committed to a public repo | High | High | Critical |
| Any signed-in user can view another user's invoices by changing the ID | High | High | Critical |
| Stored XSS in a comment field seen by admins | High | Medium | High |
| No rate limit on login | Medium | High | High |
| Dependency CVE in a function the app does not call | High | Low | Medium |
| Stack traces shown to users | Low | High | Medium |
| User enumeration on the sign-up form | Low | Medium | Low |
| Missing `Referrer-Policy` header | - | - | Info |

## Confidence

Separate from severity, record how sure you are:

- **Confirmed** - you traced the path from input to the dangerous use and nothing in between stops it.
- **Likely** - the vulnerable code is clear, but some part of the path (config, a proxy, a framework default)
  could not be verified from the code.
- **Possible** - the pattern is risky but you could not trace it fully. Say what would confirm it.

Do not lower severity because of low confidence. Report both, so the reader can decide.
