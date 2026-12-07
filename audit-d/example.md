# AUD-003: Any signed-in user can download other customers' invoices

| | |
|---|---|
| **Severity** | Critical |
| **Status** | Open |
| **Category** | A01 Broken Access Control |
| **CWE** | CWE-639 Authorization Bypass Through User-Controlled Key |
| **Confidence** | Confirmed |
| **Found** | 2026-12-07 |
| **Updated** | 2026-12-07 |

## Summary

The invoice download page checks that you are signed in, but not that the invoice is yours. Anyone with a free
account can change the number in the link and download every other customer's invoices, including their names,
addresses and what they bought. All customers are affected.

## Where

- `src/routes/invoices.ts:42` - loads the invoice by ID from the URL with no owner check
- `src/routes/invoices.ts:71` - same problem in the PDF export route

## Details

`GET /invoices/:id` and `GET /invoices/:id/pdf` use the `requireLogin` middleware, then load the invoice by the
ID in the URL. Invoice IDs are sequential integers, so an attacker can loop from 1 upwards.

```ts
router.get("/invoices/:id", requireLogin, async (req, res) => {
  const invoice = await db.invoice.findUnique({ where: { id: Number(req.params.id) } });
  res.render("invoice", { invoice });
});
```

**Why this severity:** Impact High because it exposes personal and financial data of every customer.
Likelihood High because any free account can do it from a browser.

## How to fix

Load the invoice by both its ID and the signed-in user's ID, and return 404 when it does not match (404, not 403,
so attackers cannot tell which IDs exist). Apply the same change to the PDF route.

```ts
const invoice = await db.invoice.findFirst({
  where: { id: Number(req.params.id), customerId: req.user.id },
});
if (!invoice) return res.sendStatus(404);
```

Consider random IDs (UUIDs) as an extra layer, but the owner check is the fix.

**How to check the fix:** add a test that signs in as user A, requests an invoice of user B, and expects 404.

## References

- https://cheatsheetseries.owasp.org/cheatsheets/Insecure_Direct_Object_Reference_Prevention_Cheat_Sheet.html
- https://cwe.mitre.org/data/definitions/639.html

## History

- 2026-12-07 - Found in audit [2026-12-07](../reports/2026-12-07-audit.md).
