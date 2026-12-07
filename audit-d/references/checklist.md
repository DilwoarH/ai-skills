# Audit checklist

Review every section, in order. Sections A01 to A10 follow the OWASP Top 10:2025. Sections X1 to X4 cover areas
that the Top 10 does not name directly but that a full app audit must include.

Each section lists **what to look for**, **where to search** (grep patterns to start from; adapt them to the
project's languages), and **common CWE IDs** to use in the finding.

---

## A01 Broken Access Control

Includes SSRF (merged into A01 in 2025).

What to look for:
- Routes, API handlers or GraphQL resolvers with no authorisation check, or a check only in the UI.
- IDOR: an ID from the request (`/orders/:id`) used to load a record without checking that it belongs to the user.
- Role checks done on the client, or trust in a role/`isAdmin` field sent by the client.
- Mass assignment: the whole request body passed to a model update (`User.update(req.body)`), letting users set
  `role`, `ownerId`, `balance`.
- Path traversal: user input in file paths (`../`).
- CORS that reflects any origin, or `*` together with credentials.
- Missing CSRF protection on cookie-authenticated state-changing requests.
- Open redirects: `redirect(req.query.next)` with no allow-list.
- SSRF: the server fetches a URL that the user controls (webhooks, image import, URL previews) without blocking
  internal addresses (127.0.0.1, 169.254.169.254, 10/8, 172.16/12, 192.168/16, `localhost`, IPv6 forms).
- Directory listing, or debug/admin endpoints reachable in production.

Where to search: route definitions, middleware order, `params.id`, `req.body`, `findById`, `redirect(`,
`fetch(`/`axios(`/`requests.get(`/`http.Get(` with variables, `Access-Control-Allow-Origin`, `csrf`.

CWE: 284, 285, 639 (IDOR), 22 (path traversal), 352 (CSRF), 601 (open redirect), 918 (SSRF), 915 (mass assignment).

## A02 Security Misconfiguration

What to look for:
- Debug mode, verbose errors or stack traces in production config (`DEBUG=True`, `app.debug`, `NODE_ENV` unset).
- Default credentials, sample accounts, default admin paths.
- Missing security headers: `Content-Security-Policy`, `Strict-Transport-Security`, `X-Content-Type-Options`,
  `frame-ancestors`/`X-Frame-Options`, `Referrer-Policy`.
- Cookies without `Secure`, `HttpOnly`, `SameSite`.
- XML parsers with external entities enabled (XXE).
- Cloud storage buckets, databases or admin panels open to the internet in IaC files.
- Containers running as root, `privileged: true`, secrets in Dockerfile `ENV`/`ARG`.
- Unneeded features, ports or services enabled.

Where to search: config files, `settings.py`, `.env.example`, `next.config.*`, `helmet`, `Set-Cookie`,
`Dockerfile`, `docker-compose*.yml`, `*.tf`, Kubernetes manifests, `XMLParser`, `DocumentBuilderFactory`.

CWE: 16, 489 (debug code), 611 (XXE), 614 / 1004 (cookie flags), 693, 1021 (clickjacking), 250.

## A03 Software Supply Chain Failures

What to look for:
- Dependencies with known vulnerabilities (from Phase 2 tools). Log one finding per vulnerable package that is
  actually reachable or used; group low-risk dev-only ones into one finding.
- No lock file, or lock file not committed.
- Packages from unpinned git URLs, `latest` tags, or typo-squat-looking names.
- CI pipelines that run untrusted code with secrets (`pull_request_target` with checkout of PR code), actions
  not pinned to a SHA, `curl | sh` in build scripts.
- Abandoned packages (no release in years) used for security functions.

Where to search: `package.json`, lock files, `requirements*.txt`, `pyproject.toml`, `Gemfile`, `go.mod`,
`Cargo.toml`, `.github/workflows/`, `.gitlab-ci.yml`, `Dockerfile` `FROM` lines.

CWE: 1104 (unmaintained component), 1395 (vulnerable dependency), 829, 494.

## A04 Cryptographic Failures

What to look for:
- Passwords hashed with MD5, SHA-1, SHA-256 or no salt. Should be Argon2id, scrypt, bcrypt or PBKDF2.
- Weak or home-made crypto: DES, RC4, ECB mode, static IVs, `Math.random()` / `random` for tokens or IDs.
- Hard-coded encryption keys or JWT secrets.
- Sensitive data sent over HTTP, or TLS verification turned off (`verify=False`, `rejectUnauthorized: false`,
  `InsecureSkipVerify`).
- Sensitive data (personal data, card data, tokens) stored in plain text, or in logs, URLs or local storage.

Where to search: `md5`, `sha1`, `createHash`, `hashlib`, `Math.random`, `random.`, `AES`, `ECB`, `verify=False`,
`rejectUnauthorized`, `InsecureSkipVerify`, `localStorage.setItem`, `http://`.

CWE: 327, 328, 916 (weak password hash), 330 / 338 (weak random), 321 (hard-coded key), 319 (cleartext
transmission), 312 (cleartext storage), 295 (certificate validation).

## A05 Injection

Includes XSS.

What to look for:
- SQL/NoSQL injection: string-built queries, raw queries with interpolation, `$where`, unsanitised objects in
  Mongo filters.
- Command injection: user input in `exec`, `system`, `spawn` with `shell: true`, `subprocess(..., shell=True)`,
  backticks.
- XSS: `dangerouslySetInnerHTML`, `innerHTML`, `v-html`, `|safe`, `{!! !!}`, `html_safe`, `bypassSecurityTrust`,
  templates with auto-escaping off, user input in `href`/`src` (`javascript:` URLs).
- Template injection (SSTI): user input as a template string.
- Code injection: `eval`, `new Function`, `pickle.loads`, `yaml.load` (unsafe), `unserialize`, `ObjectInputStream`.
- LDAP, XPath, header (CRLF) and log injection.
- LLM prompt injection, if the app sends user or third-party content to an LLM that can call tools or see secrets.

Where to search: `query(`, `raw(`, `execute(` with `+`, `${`, `%s`, `f"`; `exec`, `spawn`, `system`, `eval`,
`innerHTML`, `dangerouslySetInnerHTML`, `v-html`, `render_template_string`, `pickle`, `yaml.load`, `unserialize`.

CWE: 89 (SQL), 943 (NoSQL), 78 (OS command), 79 (XSS), 1336 (SSTI), 94 / 95 (code), 502 (deserialisation),
90 (LDAP), 113 (CRLF), 117 (log), 1427 (prompt injection).

## A06 Insecure Design

What to look for:
- Business logic flaws: negative quantities or prices, coupons reusable, steps that can be skipped (pay → ship),
  race conditions on balances or stock (check-then-act without a lock or transaction).
- No rate limit or anti-automation on expensive or abusable actions (sign-up, SMS sending, search, AI calls).
- File uploads with no type/size check, stored in the web root, or served from the main domain.
- Trust boundaries in the wrong place (the client decides the price, the client calculates permissions).
- Unbounded resource use: no pagination limits, regex on user input that can backtrack (ReDoS), huge request
  bodies accepted.

Where to search: checkout/payment/transfer code, `upload`, `multer`, `FileField`, `RegExp(` with input,
`limit`/`take` parameters, rate-limit middleware.

CWE: 840, 841 (workflow), 362 (race condition), 770 / 799 (no rate limit), 434 (unrestricted upload),
1333 (ReDoS), 602 (client-side enforcement).

## A07 Authentication Failures

What to look for:
- No rate limit or lockout on login, password reset or OTP endpoints (brute force, credential stuffing).
- Weak password rules (below 8 characters, no check against breached passwords).
- User enumeration: different messages or timing for "no such user" and "wrong password".
- Password reset tokens that are guessable, long-lived, reusable or not tied to the user.
- Session IDs not rotated after login; sessions not invalidated on logout or password change.
- JWT problems: `alg: none` accepted, signature not verified (`jwt.decode` without verify), secret weak or
  hard-coded, no expiry, tokens in local storage.
- MFA that can be skipped by calling the next step directly.
- OAuth/OIDC: no `state` parameter, redirect URI not strictly matched, ID token not validated.

Where to search: login/signup/reset handlers, `jwt.`, `jsonwebtoken`, `session`, `passport`, `bcrypt.compare`,
`authenticate`, OAuth callback routes.

CWE: 287, 307 (brute force), 521 (weak password), 204 / 203 (enumeration), 640 (reset), 384 (session fixation),
613 (session expiry), 347 (JWT signature), 798 (hard-coded credentials).

## A08 Software or Data Integrity Failures

What to look for:
- Deserialising untrusted data into objects (see also A05).
- Webhooks accepted without verifying the signature (Stripe, GitHub, Slack and so on).
- Auto-update or plugin loading without signature checks.
- Scripts loaded from CDNs without Subresource Integrity (`integrity=`).
- Prototype pollution: deep merge of user objects (`_.merge`, `Object.assign` on parsed JSON into shared objects).
- Data from the client trusted for integrity (signed cookies not verified, hidden form fields with prices).

Where to search: webhook routes, `constructEvent`, `X-Hub-Signature`, `<script src="http`, `merge(`,
`__proto__`, `deserialize`.

CWE: 345, 347, 353 (missing SRI), 1321 (prototype pollution), 502, 494.

## A09 Security Logging and Alerting Failures

What to look for:
- No log of security events: logins (success and failure), access denied, password/role changes, admin actions.
- Secrets, passwords, tokens or full card numbers written to logs.
- Logs that users can inject fake lines into (no encoding of newlines).
- No alerting on repeated failures, or errors swallowed silently in auth paths.

Where to search: logger calls near auth and admin code, `console.log(req.body)`, `logger.info(user)`,
error handlers.

CWE: 778 (insufficient logging), 532 (sensitive data in logs), 117 (log injection), 223.

## A10 Mishandling of Exceptional Conditions

What to look for:
- Errors that fail open: a `catch` that grants access, or an auth check that returns `true` on exception.
- Stack traces, SQL errors or internal paths returned to users.
- Unchecked return values on security functions (signature verify, permission lookup).
- Crashes from unexpected input (null, huge numbers, wrong types) that take the service down.
- Partial transactions left behind after an error (money moved but order not created).

Where to search: `catch`, `except`, `rescue`, `recover()`, global error handlers, `return true` inside catch.

CWE: 636 (fail open), 209 (error message info leak), 252 / 754 (unchecked return / unusual condition),
755, 460.

---

## X1 Secrets in code and history

- API keys, passwords, private keys, tokens, connection strings in source, config, tests, notebooks, IaC or
  CI files.
- `.env` files committed. Check git history too: `git log --all -p -S 'BEGIN RSA PRIVATE KEY'`, or gitleaks.
- Secrets shipped to the browser (in front-end bundles, `NEXT_PUBLIC_*`, `VITE_*`, `REACT_APP_*`).

Search patterns: `AKIA[0-9A-Z]{16}`, `sk_live_`, `ghp_`, `xox[bp]-`, `-----BEGIN .*PRIVATE KEY-----`,
`password\s*=\s*['"]`, `api[_-]?key`, `secret`, `token`, `mongodb(\+srv)?://.*:.*@`, `postgres://.*:.*@`.

Never copy the value. Mask it. A secret in git history is still exposed after it is deleted: the fix is to
rotate it. CWE: 798, 540, 312.

## X2 Personal data and privacy

- Personal data collected that the app does not need, kept forever, or returned in APIs to users who should
  not see it (over-fetching: whole user objects with password hash, email, address).
- No way to delete or export a user's data, if the app is subject to GDPR or similar law.

CWE: 359, 200, 213.

## X3 Client and mobile specifics

Only if the app has a web front end or a mobile app.
- Auth tokens in `localStorage`; sensitive data in `AsyncStorage`/`SharedPreferences`/`UserDefaults` without
  encryption.
- `postMessage` handlers that do not check `event.origin`.
- Mobile: cleartext traffic allowed, exported Android components, WebViews with JavaScript bridges, no
  certificate pinning for high-risk apps.

CWE: 922, 346, 926, 749.

## X4 API specifics

- No authentication on internal-looking APIs (`/api/internal`, `/admin/api`) that are actually public.
- GraphQL introspection on in production; no query depth/cost limits.
- Responses that include more fields than the client uses (excessive data exposure).
- No request size limits; no pagination caps.
- API versions left running after they were replaced (old, unpatched endpoints).

CWE: 306, 200, 770, 1059.
