# TravelBuddy server (Cloudflare Worker, WP-03)

Plain JavaScript, no dependencies.  Tests: `cd worker && npm test` (Node 22).  Deployed by
`.github/workflows/worker.yml`; setup steps in `docs/RELEASE_SETUP.md` part D.

| Route | What it does |
|---|---|
| `GET /health` | what is configured (`gemini`, `installs`, `usage`), never a secret value |
| `GET /v1/config` | remote config read by the app: is live conversation on, which model |
| `POST /v1/install` | a signed install token the app keeps (identifies a phone for its daily allowance; expires after 90 days; registrations limited per network address) |
| `POST /v1/live/token` | a single-use Gemini Live token, 1 minute to start, 30 minutes to run, with the whole session locked: model, Lina's instructions (`src/lina.js`), the server's own copy of the action declarations for the action names the app sends (`src/app_tools.json`), voice, language, captions of both sides |

Why a token and not the key: the phone talks to Gemini Live directly (lowest delay, no audio through this
server) but must never hold the API key.  Request format from Google's ephemeral-token guide and create-token
reference (read 22-Dec-2026).  `src/app_tools.json` is generated from the app; the app's test
`app/test/core/tool_declarations_fixture_test.dart` keeps it equal to the app's real declarations.

Spending guard: live conversation is off (`LIVE_ENABLED = "false"`, caps 0) until Abhishek sets the caps.
Counts live in one Durable Object (`Usage` in `src/limits.js`), which serves one request at a time with
strongly consistent storage, so parallel requests cannot exceed a cap.

Not yet: store-verified passes (REV-02) and App Attest / Play Integrity (PRV-03) in place of the open install
registration; per-minute metering (REV-03).  Until then the caps (daily, per phone, per network address) and
the Google Cloud quota bound spending.
