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

## How it could be exploited

<Numbered pseudocode, about 3 to 10 steps, showing how an attacker gets from the entry point to the result.
Pseudocode only: put attacker input in angle-bracket placeholders, and never include runnable code, payload
strings, shell commands, real hostnames, credentials or secret values. Mark any step that is not proven with
"(unconfirmed)". If there are no real attack steps (for example a missing header or an unreachable dependency),
replace the block with one line: "Not applicable - <reason>".>

```text
Attacker: <who: anonymous / signed-in user / admin / internal>

1. <what the attacker does first>
2. <sends <placeholder input> to <entry point>>
3. app <does the vulnerable thing>   (path/to/file.ext:LINE)
4. → <what the attacker gets>
```

## How to fix

<Specific steps for this codebase, with a short code example of the fixed version when it helps.
Name the library or framework feature to use.>

```<lang>
<fixed code>
```

**How to check the fix:** <a test or manual step that shows the issue is gone. Where there is a walk-through,
repeat its steps and expect the attack to fail.>

## References

- <OWASP cheat sheet or doc link>
- <CWE link: https://cwe.mitre.org/data/definitions/NNN.html>

## History

- YYYY-MM-DD - Found in audit [YYYY-MM-DD](../reports/YYYY-MM-DD-audit.md).
