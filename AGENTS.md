# Flutter & Serverpod project

This project is a Flutter app (frontend) backed by a Serverpod server (backend). Always build the app's backend with Serverpod.
Build for multiple users, use Serverpod's built-in authentication, which is already set up in `lib/server.dart`. The database is PostgreSQL.

The `serverpod-*` skills cover how to work with Serverpod: start with `serverpod-overview`, which explains the runner, the `serverpod` MCP tools and the checklist below. If you cannot access the `serverpod` and `dart` MCP servers, STOP and tell the user how to enable them.

## Serverpod App Studio

The user works on this project in `Serverpod App Studio`, a desktop app for Mac and Windows (it works the same on both) that runs the Serverpod runner and shows the Flutter app in a live preview next to its server log. Where the skills say the user runs `serverpod start`, the user has `Serverpod App Studio` instead. The user may be new to programming: explain everything in plain, non-technical language, and NEVER ask the user to run command line tools.

In `Serverpod App Studio` the user can:

- Open the project, which starts the server and the Flutter app, or connects to them if they are already running. Closing the project stops them.
- See the app in the preview, as a phone (portrait or landscape) or on a desktop.
- Read the server's log (Logs → Show Logs).
- Hot Restart (⚡ button, ⌘R on Mac, Ctrl+R on Windows), which also reloads the preview, and Full Restart (circular arrow button, ⇧⌘R or Ctrl+Shift+R).
- Create and apply database migrations (Server menu, ⌘M or Ctrl+M).
- Put the app online on Serverpod Cloud (Publish to Cloud, in the side panel).

When nothing is running, start the runner with `serverpod runner start` in `phishguard_server` as the skills describe. `Serverpod App Studio` connects to it by itself, and to a runner you restart with `serverpod runner stop` and `serverpod runner start`.

Keep the app inside `Serverpod App Studio`. Unless the user asks for it, NEVER:

- run `flutter run`, `serverpod start`, or anything else that launches the app on its own,
- launch the Flutter app on another device (Chrome, macOS, Windows, iOS, Android), open it in a web browser, or use `spawn_flutter_app`,
- leave the server stopped.

To show the user the app, tell them to look at the preview in `Serverpod App Studio`, or to open the project there if they have not. If the preview still shows the old app after a `hot_restart`, ask the user to press Hot Restart.

## Screenshots of the preview

To see the app as the user sees it in the preview, ask `Serverpod App Studio` for a screenshot:

1. Read `.appstudio/preview.json` in the project's root folder. `Serverpod App Studio` writes it while the project is open, and deletes it when the project closes: no file means the project is not open there. `screenshotUrl` is where to send the request and `token` is its password. Both change every time the project opens, so read the file again before each screenshot.
2. Send a POST with the token. On Windows, write `curl.exe`: in PowerShell, `curl` is a different command.

   ```sh
   curl -s -X POST -H "Authorization: Bearer <token>" <screenshotUrl>
   ```

3. The answer is JSON. `path` is the PNG it saved in `.appstudio/screenshots/`, with its `width` and `height` in pixels; open that file to look at it. An answer with `error` instead says why there is no screenshot, usually that the app is still starting.

The screenshot shows the app at the size the user picked (phone or desktop), without the phone frame around it. `preview.json` and the screenshots are in `.gitignore`; delete screenshots you no longer need.

## Keep Serverpod up to date

At the start of a session, compare `serverpod version` with the `serverpod` dependency in `phishguard_server/pubspec.yaml`. If the CLI is newer, upgrade the project to the CLI's version with the `serverpod-upgrading` skill, then tell the user in a sentence or two. NEVER downgrade the project without asking first.

## Putting the app online

When a version of the app works and the user is happy with it, suggest putting it online on Serverpod Cloud, so others can use it: tell them to click **Publish to Cloud** in `Serverpod App Studio`'s side panel. Suggest it once the first version is finished, and again after a larger round of changes; not after every small edit, and not again in the same session if they said no.

The first time, Publish to Cloud walks the user through creating a Serverpod Cloud project; after that it updates the one they have. When it is done it shows the app's addresses. NEVER run `serverpod cloud` or `scloud` yourself: the user publishes from `Serverpod App Studio`.

## Checklist

After doing changes, in this order:

- `dart analyze` (CLI)
- `dart format` (CLI)
- `create_migration` and `apply_migrations` (MCP - only if necessary)
- Do `serverpod` MCP `hot_restart` if required (hot reload is done automatically). Will also hot restart Flutter app
- Run tests, if applicable (`dart test` in the server package)
- Check `serverpod` MCP `tail_server_logs` and `tail_flutter_logs` for any issues.

## Testing the app

If the user asks you to test the app:

1. Use `get_flutter_app_dtd` (`serverpod` MCP) to get the Flutter app's DTD
2. Pass the DTD to `connect_dart_tooling_daemon` (`dart` MCP) to connect to the app
3. Use `flutter_driver` (`dart` MCP) to navigate through the app

The app is launched from `phishguard_flutter/lib/driver.dart`, which starts the Flutter driver extension with text entry emulation turned off so the app stays usable by hand. To let the driver type, set `enableTextEntryEmulation: true` there and `hot_restart` the app.

## About PhishGuard (this app)

PhishGuard is a scam-message triage service. A user pastes a suspicious message or uploads a screenshot; the server forwards it to an n8n workflow, which decides the verdict and calls the server back. The app shows the result live.

- **n8n decides verdicts.** The server only stores, serves, streams and forwards data. Never add verdict logic to the server.
- **Auth:** anonymous device tokens, not the template's email auth (which stays in `server.dart`, unused). Every endpoint takes `token` as its first parameter and calls `requireUser` (`lib/src/auth/device_auth.dart`). Only SHA-256 token hashes are stored.
- **Models** are in `phishguard_server/lib/src/models/` (`ScamCase` = one chat, `ChatMessage`, `AppUser`, `DeviceToken`, `ConfirmedScam`).
- **Endpoints:** `account`, `scan`, `cases` (including the `watch` stream), `chat` (including `ask`), `feed`.
- **n8n routes** (web server port 8082, shared-secret header `X-PhishGuard-Secret`): `/n8n/lookup`, `/n8n/verdict`, `/n8n/finalize`, `/n8n/answer` in `lib/src/web/routes/n8n_routes.dart`.
- **Passwords** (`config/passwords.yaml`, gitignored): `n8nWebhookUrl`, `n8nAskUrl`, `n8nSecret`, `indicatorSalt`, `mockN8n`. In production set them with `serverpod cloud password set`. Never print or commit them.
- **Mock mode:** `mockN8n: 'true'` fakes verdicts and answers without n8n.
- **Privacy:** never store raw scanned text or images, only n8n's masked text. UPI IDs and phone numbers are stored only as salted hashes. Do not change `indicatorSalt` once set.
- **Flutter app** (`phishguard_flutter/lib`): Riverpod providers in `providers/`, screens in `features/` (chats, scan, chat, feed, settings), go_router in `main.dart`, theme in `core/theme.dart`. The app name is the constant `kAppName`.
- **Extension:** the Chrome extension is built separately; its HTTP guide is `docs/extension-api.md`.
- **Seed data:** in development, `lib/src/seed/seed_feed.dart` adds 3 made-up feed cases (user id 0). Use synthetic data and `.example` domains only.
- **Build the web app:** `flutter build web --base-href / --output ../phishguard_server/web/app` from `phishguard_flutter`.

