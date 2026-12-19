You are building the backend and web app for **PhishGuard**, a scam-message triage service, for a 24-hour hackathon (Yugmora 2026, track PS5). Read this whole prompt before writing anything.

## 0. Ground rules (non-negotiable)

- The project was created with **Serverpod App Studio** and is already running. **Do not install Flutter, Dart, the Serverpod CLI or any SDK, and do not create a new project.** If something seems missing, tell me instead of installing it.
- Stack: **Flutter (web first, responsive for phone browsers) + Riverpod + Serverpod 4 + PostgreSQL**, deployed on **Serverpod Cloud**.
- **n8n runs all the scam-detection logic** (extraction, threat checks, AI, scoring, human review). Serverpod must NOT decide verdicts. Serverpod stores, serves, syncs and streams data, and forwards scans and questions to n8n.
- **Never hand-edit generated code** (`*_server/lib/src/generated/`, `*_client/lib/src/protocol/`). Change `.spy.yaml` models and endpoints, then regenerate.
- **Never put secrets in code, prompts, config files or Git.** Use Serverpod passwords (`config/passwords.yaml` locally, which must stay gitignored, and `serverpod cloud password set NAME` in production).
- **Authorization on every endpoint, server-side.** A user can only read their own cases and messages. Internal routes accept only n8n's shared secret.
- **Synthetic data only.** Seed data and examples must use made-up names, numbers and `.example` domains. Never log or store raw message text: only the masked text that n8n returns.
- **Build one feature at a time** (section 9). For each feature: `.spy.yaml` model → migration → endpoint with authorization → regenerate the client → Riverpod provider with loading, success and error states → Flutter screen. Then explain every changed file, tell me how to test it, and **stop and wait for my approval** before the next feature.
- Inspect the existing project first and follow its conventions. Use the Serverpod 4 APIs the project actually has; if you are unsure of an API, check the project's packages rather than guessing.
- **Ask, don't assume.** When something is unclear, missing, contradictory, or could reasonably be done in more than one way (an API you can't confirm, a field name, a design choice, a package to add, anything that changes data or security), **stop and ask me a short, specific question** before building it. List your open questions at the end of each step. Never invent endpoint URLs, secret values, field names or behaviour that this prompt doesn't state.

## 1. Project structure (one root folder, three packages)

```
phishguard/
 phishguard_server/      endpoints, models, database, auth rules
   lib/src/endpoints/
   lib/src/models/       .spy.yaml files
   lib/src/generated/    never hand-edit
   config/
   migrations/
 phishguard_client/      generated type-safe calls
   lib/src/protocol/     never hand-edit
 phishguard_flutter/     screens, navigation, Riverpod state
   lib/features/  providers/  widgets/  core/
   pubspec.yaml
```

Request flow: Flutter app → generated client → server endpoint → database. Scans also flow: server → n8n webhook → n8n calls back into server → stream → app.

If the folder names differ in the existing project, keep the existing names.

## 2. What the product does

1. A user pastes a suspicious message or uploads a screenshot in the web app (or clicks our Chrome extension, built separately by another teammate).
2. Serverpod creates a **case** (one case = one chat in the app) with status `scanning` and sends the content to the **n8n webhook**.
3. n8n analyses it and calls Serverpod back with the verdict: score 0–100, `safe` / `unclear` / `scam`, plain-language reasons, a per-check score breakdown, next steps and urgent steps.
4. The app shows the result live (Serverpod stream). Unclear cases show "Under review" until a human reviewer decides on Telegram; n8n then calls Serverpod again and the chat updates live.
5. Reviewer-approved scams go into a **confirmed-scam list** (so the next person sees "Verified as scam by DEMO-CYBERCELL, 1 minute ago") and into a public **community feed**.
6. Inside a chat, the user can ask **follow-up questions** about that verdict ("Why is this a scam?", "What if I already clicked the link?"). The answer comes from n8n's AI with the case details as context (section 6c). This is a chatbot about the scanned message only, not a general assistant, and it never changes the verdict.

Users: students, parents and bank customers who are not technical. Every screen must be simple and readable on a phone.

## 3. Dependencies

Add packages with `dart pub add` / `flutter pub add` inside the right package, using versions that resolve with the project's existing Dart, Flutter and Serverpod versions (check the existing `pubspec.yaml` files first; never downgrade Serverpod packages). Add a package only when a feature needs it, and list every package you add in your step summary. **Ask me before adding any package not listed here.**

**phishguard_server**
- Serverpod packages already in the template (do not add or change their versions)
- `http`: calling n8n
- `crypto`: SHA-256 for token hashes and UPI/phone hashes

**phishguard_client**
- Generated by Serverpod. Add nothing by hand.

**phishguard_flutter**
- `serverpod_flutter` and the generated `phishguard_client` (already in the template)
- `flutter_riverpod` (add `riverpod_annotation` + `riverpod_generator` only if the template already uses code generation)
- `shared_preferences`: store the anonymous device token
- `file_picker`: pick screenshots (works on Flutter web)
- `url_launcher`: open `tel:1930` and report links
- `intl`: relative times ("2 minutes ago") and dates
- `go_router`: only if the template doesn't already have routing

No other state-management, HTTP or UI libraries. No Firebase, no second backend, no analytics SDKs.

## 4. Database and chat storage

- **Database:** PostgreSQL through Serverpod. Locally, use the embedded PostgreSQL that Serverpod runs by default (do not set up a second database). In production, Serverpod Cloud's managed PostgreSQL. All schema changes go through `.spy.yaml` models and migrations: create and apply a migration for every model change, never edit tables by hand.
- **One chat = one `ScamCase`** row, owned by one user. The chat list is the user's cases.
- **Every message in a chat is a `ChatMessage`** row linked to the case: the scanned message, the verdict summary, the reviewer's update, and each follow-up question and answer. The chat screen shows them in order. The full verdict card is drawn from the `ScamCase` fields.
- Chats live in the database, not on the device, so they survive reloads and work across devices: a scan made in the Chrome extension appears as a chat in the web app.
- **What is stored:** the masked text from n8n, follow-up questions as typed (max 500 characters; the app tells the user not to type passwords or OTPs), verdicts and reviewer decisions.
- **What is never stored:** the raw scanned text, uploaded images, the device token itself, unhashed UPI IDs or phone numbers.

## 5. Data models (`.spy.yaml`)

Adjust field types to Serverpod 4 syntax. Add indexes where noted.

**AppUser** (table)
- `tokenHash` String (hash of the random device token; never store the token itself)
- `pairingCode` String, unique index (6 characters, uppercase letters and digits, no 0/O/1/I)
- `createdAt` DateTime

**ScamCase** (table, index on `userId` + `createdAt`, index on `published`)
- `userId` int (owner)
- `source` String: `web` or `extension`
- `inputType` String: `text` or `image`
- `status` String: `scanning`, `needs_review`, `final` or `failed`
- `maskedText` String? (from n8n; personal details already replaced with [PHONE_1] etc.)
- `urls`, `domains`, `upiIds` List<String>
- `score` int?, `verdict` String? (`safe`, `unclear`, `scam`)
- `scamType` String?, `language` String?
- `reasons` List<String>, `userReason` String?, `nextSteps` List<String>, `whatHappensNext` String?
- `actions` List<ActionLink>, `urgentSteps` List<String>
- `breakdown` List<CheckResult>
- `checksCompleted` String?, `disagreement` bool, `matchedConfirmed` bool, `verifiedBy` String?
- `reviewerDecision` String? (`scam`, `not_scam`, `timeout`), `published` bool
- `createdAt`, `updatedAt` DateTime

**ChatMessage** (table, index on `caseId` + `createdAt`)
- `caseId` int (the chat it belongs to), `userId` int (owner, for authorization)
- `role` String: `user` (scanned message or follow-up question), `system` (scanning status, verdict summary, reviewer update) or `assistant` (follow-up answer)
- `kind` String: `scan_input`, `verdict`, `review_update`, `question`, `answer` or `error`
- `text` String (masked for scan input; max 500 characters for questions)
- `status` String: `pending`, `done` or `failed` (an answer is `pending` until n8n replies)
- `createdAt` DateTime

Create messages automatically: a `scan_input` message when the scan starts ("Scanning…" until the masked text arrives, then replaced with it), a `verdict` message when `/n8n/verdict` arrives (for example "Scam, 92/100"), a `review_update` message when `/n8n/finalize` arrives, and an `error` message when a case fails.

**CheckResult** (not a table): `check`, `label`, `status` (`ok`, `skipped`, `not_applicable`), `points` int, `max` int, `detail`

**ActionLink** (not a table): `label`, `url`

**ConfirmedScam** (table, unique index on `indicatorType` + `indicatorValue`)
- `indicatorType`: `url`, `domain`, `upi` or `phone`
- `indicatorValue`: URLs and domains as plain lowercase text; **UPI IDs and phone numbers stored as SHA-256 hashes** with a salt from the password `indicatorSalt`
- `scamType` String?, `verifiedBy` String, `verifiedAt` DateTime, `seenCount` int, `lastSeenAt` DateTime?

## 6. Endpoints

### 6a. Public endpoints (Flutter app and Chrome extension)

Use Serverpod's built-in authentication if the project template already includes it and it supports anonymous users. Otherwise implement **anonymous device accounts**: the server creates a random 32-byte token, returns it once, stores only its hash, and every call sends the token (and the server checks it). Choose one approach, explain it, ask me if unsure, and use it everywhere.

- `account.createAnonymous()` → `{ token, pairingCode }`. Called silently on first launch; the app keeps the token in local storage.
- `account.pairExtension(pairingCode)` → a token for the Chrome extension, linked to the same user. Rate-limit wrong codes.
- `account.deleteMyData()` → deletes the user's cases, messages and account.
- `scan.submitText(text, links?, pageUrl?, sender?, source)` → caseId.
  - Validate: text 1–8,000 characters; `links` is a list of `{text, href}` (max 50); `source` is `web` or `extension`.
  - Rate limit: max 5 scans per user per minute.
  - Create the case (`status = scanning`) and its `scan_input` message, then call the n8n webhook (section 7) **without blocking the response**. If the n8n call fails, set the case to `failed`.
  - Never store the raw text in the database.
- `scan.submitImage(bytes, mimeType)` → caseId. PNG or JPEG only, max 4 MB. Send it to n8n as base64; do not store the image.
- `cases.list()` → the user's cases, newest first (summary fields only).
- `cases.get(caseId)` → full case; **owner only**.
- `cases.watch(caseId)` → a **stream** that pushes the case and its new or changed `ChatMessage`s every time something changes (verdict arrives, reviewer decides, an answer arrives). Owner only.
- `chat.messages(caseId)` → all messages of a chat, oldest first. Owner only.
- `chat.ask(caseId, question)` → see section 6c.
- `feed.trending()` → public, no login: published cases from the last 7 days (scamType, a short masked snippet, top reasons, createdAt) plus a count per scamType. Never return userId, URLs with personal parameters, phone numbers or UPI IDs.

**Timeout rule:** a case still `scanning` after 90 seconds becomes `failed` (check on read and/or with a scheduled future call), and the app shows "Couldn't check this, please try again".

**For the Chrome extension** (plain JavaScript, not Dart): document the exact raw HTTP request (URL, method, headers, JSON body) for `account.pairExtension`, `scan.submitText` and `cases.get`, so the extension teammate can call them with `fetch`.

### 6b. Internal routes (n8n only)

n8n calls these with header `X-PhishGuard-Secret`. Compare it to the password `n8nSecret` using a constant-time comparison; reject anything else with 401. Implement them as **custom routes on Serverpod's web server** (they need to read a header and a plain JSON body), or as endpoint methods if that works cleanly in this Serverpod version. **Tell me the final full URLs**, because they must be entered in n8n. Respond 2xx quickly; n8n continues even if these fail, so log errors clearly.

- `POST /n8n/lookup`
  - Request: `{ "urls": [], "domains": [], "upiIds": [], "phones": [] }`
  - Hash UPI IDs and phones the same way as stored, look them up in ConfirmedScam, increase `seenCount` and `lastSeenAt` on each match.
  - Response: `{ "matched": true, "matches": [{ "type": "domain", "value": "sbi-kyc-update.example", "scamType": "kyc_bank_update", "verifiedBy": "DEMO-CYBERCELL", "verifiedAt": "2026-12-19T12:01:00Z", "seenCount": 3 }] }` or `{ "matched": false }`. Never return hashed values; for UPI and phone matches return the type only.
- `POST /n8n/verdict`
  - Request (from n8n): `caseId, maskedText, urls, domains, upiIds, score, verdict, status, scamType, language, reasons, userReason, nextSteps, whatHappensNext, actions[{label,url}], urgentSteps, breakdown[{check,label,status,points,max,detail}], checksCompleted, disagreement, matchedConfirmed, verifiedBy`. Ignore any other fields (for example `telegramText`, `reviewText`).
  - Update the case and `updatedAt`, replace the `scan_input` message text with `maskedText`, add the `verdict` message, push to `cases.watch` listeners. Unknown caseId → 404.
- `POST /n8n/finalize`
  - Request: `{ caseId, verdict, status, reviewerDecision, verifiedBy, verifiedAt, publish, addToConfirmed, indicators: { urls, domains, upiIds, phones, scamType } | null }`
  - Update the case (`published = publish`), add a `review_update` message, push to listeners.
  - If `addToConfirmed`: upsert each indicator into ConfirmedScam with `verifiedBy`/`verifiedAt` (hash UPI IDs and phones). Skip empty values.
- `POST /n8n/answer` (for section 6c): `{ "messageId": "987", "text": "...", "status": "done" }` (or `"failed"`). Update the pending answer message and push it to listeners.

### 6c. Follow-up questions (chatbot)

- `chat.ask(caseId, question)`: owner only; allowed only once the case has a verdict. Validate 1–500 characters, max 10 questions per case, max 5 per user per minute. Creates a `question` message and a `pending` `answer` message, then calls n8n without blocking the response.
- Outgoing call: `POST {n8nAskUrl}` with header `X-PhishGuard-Secret`, body:
  `{ "caseId": "123", "messageId": "987", "question": "What if I already clicked the link?", "verdict": "scam", "score": 92, "scamType": "kyc_bank_update", "reasons": [...], "maskedText": "...", "language": "en", "history": [ { "role": "user", "text": "..." }, { "role": "assistant", "text": "..." } ] }`
  (`history` = the last 6 question/answer messages of this chat.)
- n8n answers through `POST /n8n/answer` (section 6b).
- If no answer arrives within 30 seconds, mark the message `failed` and show "Couldn't answer right now, please try again".
- In mock mode, answer after 2 seconds with a canned reply that mentions the case's verdict.
- The n8n "ask" workflow does not exist yet. Until `n8nAskUrl` is set, answers use mock mode. Ask me before connecting it.

## 7. Calling n8n (outgoing scan)

`POST {n8nWebhookUrl}` with headers `Content-Type: application/json` and `X-PhishGuard-Secret: {n8nSecret}`:

```json
{
  "caseId": "123",
  "userId": "45",
  "source": "web",
  "text": "Dear Customer, your SBI account ...",
  "pageUrl": null,
  "links": [{ "text": "sbi.co.in", "href": "https://secure-login.example/sbi" }],
  "sender": null,
  "imageBase64": null,
  "imageMime": "image/png"
}
```

Passwords to add (names only; values come from me): `n8nWebhookUrl`, `n8nAskUrl`, `n8nSecret`, `indicatorSalt`, `mockN8n`.

**Mock mode for parallel development:** n8n is being finished by a teammate. When `mockN8n` is `true`, instead of calling n8n the server waits 3 seconds and writes a realistic fake verdict into the case (rotate between a scam, a safe and an unclear example, with a full breakdown of 5 checks, one of them `skipped`), creates the matching messages and pushes them to the stream. For unclear examples, also send a fake reviewer decision 10 seconds later. It must be `false` in production and clearly logged when on.

## 8. Flutter screens (web first, responsive)

Riverpod for all state; every async screen has loading, empty and error states with a retry button. Use colour **and** a text label for verdicts (Scam = red, Unclear = amber, Safe = green), never colour alone. Large tap targets, plain words, no jargon.

1. **Chats (home):** list of the user's cases, newest first: verdict chip, scam type, time, first line of masked text. Floating "Check a message" button. Empty state explains what the app does, with an example.
2. **New scan:** tabs "Paste text" and "Upload screenshot". A short note: "Never paste your passwords or OTPs." Submit opens the chat screen.
3. **Chat / result** (live via `cases.watch`):
   - Laid out like a chat from `ChatMessage`s: the user's message bubble on the right (masked text once returned; "Scanning…" with a subtle animation before that), PhishGuard's system and assistant messages on the left, with times.
   - **Verdict card** (from `ScamCase`): label + score out of 100 (a simple gauge or bar), `userReason`, top reasons as bullets, `checksCompleted` (e.g. "4 of 5 checks completed").
   - **"Verified as scam by …" badge** when `matchedConfirmed` is true.
   - **Score breakdown:** one row per check with label, points/max bar, status (`skipped` shown in grey with its detail, e.g. "VirusTotal unavailable").
   - **What to do:** `nextSteps`, then `whatHappensNext` in a muted style.
   - **Report actions** (`actions`) as buttons; open `tel:` and web links with url_launcher.
   - **"I already paid / I shared my OTP"** button → a bottom sheet with `urgentSteps`, numbered, with a big "Call 1930" button.
   - `needs_review` → an "Under review: a reviewer is checking this. Don't click links or pay yet." banner, replaced live when the decision arrives. If `disagreement` is true, add "Our checks disagreed, so a human is double-checking."
   - `failed` → friendly error and a "Try again" button.
   - **Question box** at the bottom (after the verdict): suggested chips ("Why is this a scam?", "What if I already clicked?") plus free text. Pending answers show a typing indicator; failed ones show "Try again".
4. **Community feed:** "Trending scams this week": counts per scam type as simple bars, then recent reviewer-approved examples (masked snippet + top reasons). No personal data.
5. **Settings:** extension pairing code (large, copyable) with one line of instructions; "Delete my data" with a confirmation dialog; a short privacy note (masked data only, synthetic demo data).

Name the app "PhishGuard" in one place (a constant) so it can be renamed.

## 9. Build order (one feature per step; stop after each)

1. **Inspect only:** confirm the project runs locally, list the packages and Serverpod version, and propose the exact model syntax and auth approach. List your questions. No code yet.
2. **Models + migrations + anonymous accounts** (`AppUser`, `ScamCase`, `ChatMessage`, `CheckResult`, `ActionLink`, `ConfirmedScam`, `account.*`).
3. **Scans:** `scan.submitText`, `scan.submitImage`, the n8n call, mock mode, rate limit, 90-second timeout, automatic messages, `cases.list/get/watch`, `chat.messages`.
4. **Internal n8n routes:** `/n8n/lookup`, `/n8n/verdict`, `/n8n/finalize` with secret check, messages and stream push. Give me curl commands to test each one.
5. **Flutter: Chats + New scan + Chat/result screen** (live updates, chat bubbles, verdict card, under-review and failed states), working in mock mode.
6. **Flutter: breakdown, Verified badge, report actions, urgent-steps sheet.**
7. **Flutter: Community feed + Settings** (pairing code, delete data), plus the raw HTTP docs for the extension teammate.
8. **Follow-up chatbot:** `chat.ask`, `/n8n/answer`, the 30-second answer timeout, mock answers, and the question box. Keep it in mock mode until I give you `n8nAskUrl`.
9. **Review before demo:** check authorization on every endpoint, secrets in source files (including `config/passwords.yaml` not committed), loading/empty/error states, that a brand-new user can complete a scan end to end, and that no raw message text or unhashed phone/UPI is stored. List problems by priority and fix only what I approve.
10. **Demo prep and deploy:** add a seed script with 3 synthetic published feed cases (`.example` domains, made-up text). Then deploy: `serverpod cloud launch` (first time), set the passwords with `serverpod cloud password set` (`n8nWebhookUrl`, `n8nAskUrl`, `n8nSecret`, `indicatorSalt`, and `mockN8n` = false), `serverpod cloud deploy`. Set `apiUrl` in `assets/config.json` to `https://PROJECT-ID.api.serverpod.space/`, rebuild, test the live web link (`https://PROJECT-ID.serverpod.space/`) on another device as a new user, and give me the final URLs of the internal routes for n8n.
