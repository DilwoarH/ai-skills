# AUD-NNN: <Short title, e.g. "SQL injection in product search">

| | |
|---|---|
| **Severity** | Critical / High / Medium / Low / Info |
| **Status** | Open / Fixed / Accepted risk / False positive |
| **Category** | A0N <OWASP Top 10:2025 name> (or X1-X4 from the checklist) |
| **CWE** | CWE-NNN <name> |
| **Confidence** | Confirmed / Likely / Possible |
| **Found** | YYYY-MM-DD |
| **Updated** | YYYY-MM-DD |

## Summary

<2 to 4 sentences in plain English, no jargon. What is wrong, what an attacker could do, who is affected.
A non-technical reader must understand it.>

## Where

- `path/to/file.ext:LINE` - <what happens here>
- `path/to/other.ext:LINE` - <same issue>

## Details

<How an attacker reaches the code: the entry point, who can call it, and the path the input takes.
Include the vulnerable lines (a few lines only, secrets masked).>

```<lang>
<vulnerable code>
```

**Why this severity:** Impact <High/Medium/Low> because <reason>. Likelihood <High/Medium/Low> because <reason>.

## How to fix

<Specific steps for this codebase, with a short code example of the fixed version when it helps.
Name the library or framework feature to use.>

```<lang>
<fixed code>
```

**How to check the fix:** <a test or manual step that shows the issue is gone>

## References

- <OWASP cheat sheet or doc link>
- <CWE link: https://cwe.mitre.org/data/definitions/NNN.html>

## History

- YYYY-MM-DD - Found in audit [YYYY-MM-DD](../reports/YYYY-MM-DD-audit.md).
