# PhishGuard: Chrome extension HTTP guide

Base URL (local): `http://localhost:8080`. After deploy: `https://PROJECT-ID.api.serverpod.space`.
All calls are `POST` with header `Content-Type: application/json`. The URL is `/<endpoint>/<method>`.
CORS is open, so `fetch` works from an extension.

Store the token in `chrome.storage.local`. Never log it.

## 1. Pair with the web app
The user copies the 6-character code from the web app's Settings screen.

```js
const r = await fetch(`${BASE}/account/pairExtension`, {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({ pairingCode: 'ABC234' }),
});
const { token } = await r.json();
```
Success: `{"__className__":"AccountCredentials","token":"..."}`.
Wrong code: `{"className":"PhishGuardException","data":{"message":"That code is not valid.","code":"invalid_code"}}`.
Too many wrong codes: `code` is `rate_limited`.

## 2. Submit a scan
```js
const r = await fetch(`${BASE}/scan/submitText`, {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    token,
    text: 'Dear Customer, your account ...',   // 1 to 8000 characters
    source: 'extension',                        // must be 'extension' or 'web'
    links: [{ text: 'sbi.co.in', href: 'https://secure-login.example/sbi' }], // max 50, optional
    pageUrl: 'https://mail.example/inbox',      // optional
    sender: null,                               // optional
  }),
});
const caseId = await r.json();   // a plain number, e.g. 3
```
Limit: 5 scans per minute. The result chat also appears in the web app.

## 3. Read the result
```js
const r = await fetch(`${BASE}/cases/get`, {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({ token, caseId }),
});
const c = await r.json();
```
Poll every 2 seconds until `c.status` is `final`, `needs_review` or `failed` (a scan times out after 90 seconds).
Useful fields: `status`, `verdict` (`safe`/`unclear`/`scam`), `score` (0 to 100), `userReason`, `reasons`, `nextSteps`, `urgentSteps`, `actions`.
`needs_review` means a human reviewer is checking; keep polling for the final decision.

## Errors
Failures return `{"className":"PhishGuardException","data":{"message":"...","code":"..."}}`.
`code: "unauthorized"` means the token is invalid. Ask the user to pair again.
