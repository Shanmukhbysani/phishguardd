# PhishGuard

Paste a suspicious message or upload a screenshot. PhishGuard tells you if it looks like a scam, why, and what to do next.

**Live demo:** https://phishguard2911.serverpod.space/

## How it works
1. The web app sends the message to the Serverpod server.
2. The server forwards it to an **n8n workflow**, which runs the checks (link reputation, domain age, AI analysis, scam rules, a list of confirmed scams) and decides the verdict.
3. n8n calls the server back, and the result appears live in the chat: verdict, score, a per-check breakdown and next steps.
4. Borderline ("unclear") cases go to a human reviewer on Telegram. Their decision comes back into the same chat.

The server never decides verdicts. It stores, serves, streams and forwards data.

## Features
- Text and screenshot (PNG, JPG, JPEG) scanning
- Live verdict card with score and score breakdown
- "I already paid / shared my OTP" urgent steps with a one-tap call to 1930
- Follow-up questions about a verdict
- Community feed of trending scams (reviewer-approved, no personal data)
- Chrome extension support through a pairing code (see `docs/extension-api.md`)

## Privacy
- No sign-up. Each browser gets an anonymous token, stored as a SHA-256 hash.
- Raw messages and images are never stored, only the masked text n8n returns.
- UPI IDs and phone numbers are stored only as salted hashes.
- Users can delete all their data from Settings.

## Tech
- **Backend:** Serverpod (Dart) on Serverpod Cloud, with PostgreSQL
- **App:** Flutter web, Riverpod, go_router
- **Verdicts:** n8n workflow, with Telegram for human review

## Project layout
- `phishguard_server/` Serverpod server, endpoints and the `/n8n/*` routes
- `phishguard_client/` generated client
- `phishguard_flutter/` the web app
- `docs/extension-api.md` HTTP guide for the Chrome extension

## Run locally
1. Fill the PhishGuard keys in `phishguard_server/config/passwords.yaml` (`n8nWebhookUrl`, `n8nSecret`, `indicatorSalt`, `mockN8n`). Set `mockN8n: 'true'` to run without n8n.
2. Start the server: `cd phishguard_server && serverpod start`.
3. Build the web app into the server:
   `cd phishguard_flutter && flutter build web --base-href / --output ../phishguard_server/web/app`
4. Open http://localhost:8082.

## Demo notes
All demo data is made up, using `.example` domains.
