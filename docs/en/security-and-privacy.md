# Security and privacy

## Data flow

- Query content is sent to the **GameAnima server** (`https://gameanima.com/mcp`); results may then be sent to **the model provider you choose**. This is not purely local processing.
- The server uses a third-party vector service for queries; its actual retention policy is governed by the terms published on the official site and the production configuration. **This material does not state a specific retention period**, and we do not claim zero logs or zero data retention just because "telemetry is off".

## Logs and retention (itemized, not conflated)

| Item | Status |
|---|---|
| HTTP logs | Present (standard server-side); retention per official-site terms |
| Query logs | Used to run the service; retention per official-site terms — no zero-retention claim |
| Account records | Kept per the account policy |
| Feedback & telemetry | Feedback is submitted voluntarily by users; telemetry switch status is read live from `ga_ping` / the official site — no single reading is taken as the full picture |

## User-side red lines (what we ask you to do too)

- We do **not** ask you to upload a full design doc or private GDD; submit only the constraints needed for the answer.
- Public issues are not a channel for collecting private design material.
- The feedback template asks only for: client version, redacted error, timestamp, and a minimal repro. **Never** submit secrets, account email, internal paths, database contents, real business documents, or full transcripts.
- Never put secrets in query strings or attach them to issues; if exposed, revoke and reissue them.

## Content risks

- Content comes from external material and carries a **prompt-injection** risk; we make no promise of passing an MCP security audit.
- High-impact actions are confirmed by the host client and the user; the setup material does not require installing any hooks.
- "Insufficient evidence found" in an answer is an honest signal: at that point we do not pass off a general model's answer as evidence from the base.

## Vulnerabilities

Use the private channel in [SECURITY.md](../../SECURITY.md); until that channel exists, we do not accept public vulnerability reports and do not list a dummy security email.