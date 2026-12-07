# Security audit - YYYY-MM-DD

| | |
|---|---|
| **Project** | <name> |
| **Commit** | <short SHA and branch, or "not a git repo"> |
| **Scope** | <whole app, or the part audited> |
| **Standard** | OWASP Top 10:2025, CWE, severity per `.audit` severity table |

## Summary

<3 to 5 sentences in plain English: overall state, the most serious problem, and what to fix first.>

| Severity | New | Still open | Fixed since last audit |
|---|---|---|---|
| Critical | 0 | 0 | 0 |
| High | 0 | 0 | 0 |
| Medium | 0 | 0 | 0 |
| Low | 0 | 0 | 0 |
| Info | 0 | 0 | 0 |

## Findings in this audit

| ID | Severity | Category | Title | Status |
|---|---|---|---|---|
| [AUD-NNN](../findings/YYYY-MM-DD-AUD-NNN-slug.md) | | | | |

## Attack surface

| Entry point | Who can reach it | What it touches |
|---|---|---|
| `POST /api/login` | Anyone | users table, session store |

## Coverage

| Area | Result | Notes |
|---|---|---|
| A01 Broken Access Control | Checked - findings / Checked - no findings / Not applicable | |
| A02 Security Misconfiguration | | |
| A03 Software Supply Chain Failures | | |
| A04 Cryptographic Failures | | |
| A05 Injection | | |
| A06 Insecure Design | | |
| A07 Authentication Failures | | |
| A08 Software or Data Integrity Failures | | |
| A09 Security Logging and Alerting Failures | | |
| A10 Mishandling of Exceptional Conditions | | |
| X1 Secrets | | |
| X2 Personal data | | |
| X3 Client and mobile | | |
| X4 API | | |

### Tools run

| Tool | Result |
|---|---|
| `npm audit` | <n issues / not available> |

### Leads checked and dropped

- <tool or pattern hit> - <why it is not a vulnerability>

## Not covered

<What this audit could not check from the code: runtime and cloud config, third-party services, business rules
that were not clear, parts of the app outside scope.>
