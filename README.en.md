# GameAnima MCP

> **Draft — pending human review. Not yet official support.**
> 草稿，待人工审校；审校通过前不构成正式英文支持声明。

> In the era when AI assists game production, what is most lacking? The design document.

**GameAnima is a verifiable game-design decision layer: sourced diagnosis, recomputable plans, self-check criteria.**

This repository provides official access materials. The server side and knowledge assets are **not** open-sourced here, and self-deployment is not offered.

简体中文：[README.md](README.md)

## What it does

Connect your own MCP client (Claude Code, Codex, Cursor, VS Code / Copilot, Hermes, opencode, Qoder, WorkBuddy, …) to the GameAnima remote service, and get sourced game-design help while your agent works:

| Capability | Notes |
|---|---|
| Diagnosis & candidate plans | Symptom questions get a diagnosis path and candidate plans first; when key facts are missing, the tool lists the gaps instead of guessing |
| Numeric evidence & recalculation | Formula cards ship with variable tables, applicability and boundaries; numbers are recomputable |
| Methods & sources | Retrieval results carry entry paths, public page links, and evidence tiers |
| Scope & self-check | Answers state applicability conditions and failure boundaries; decisions that still belong to humans are marked |

## Real examples

The three demos below are real production call records (verified 2026-12-05, service version `0.1.1910`, read from `ga_ping`) — not screenshots, not invented conversations. Demo prompts are original public prompts, labeled as such, and are not presented as real user cases:

1. [Symptom triage: idle-game D2 retention drop](examples/demos/01-symptom-triage.md)
2. [Numeric recalculation: 560 points in 8 shots vs. a 1000-point target](examples/demos/02-numeric-recalc.md)
3. [System-rule trade-off: free vs. paid premium currency](examples/demos/03-system-tradeoff.md)

(Chinese originals: `examples/demos/`; English demo write-ups pending review.)

## Quick start

Prerequisite: a GameAnima account with MCP access permission (not every registered account is immediately usable).

1. Add the remote endpoint in your client: `https://gameanima.com/mcp`
2. Auth: prefer OAuth browser authorization (PKCE, scope `mcp:access`). Clients without OAuth may use a personal key — generate it yourself on the account page (shown once), send it as an `Authorization: Bearer <key>` header. **Never put keys in query strings or issues.**
3. Self-check: ask your agent to call `ga_ping`; it returns connection status, service version, tool count, and vector-pool state.
4. Per-client config examples and verification status: [docs/clients/](docs/clients/README.md)

"Supported" status follows the [client verification table](docs/clients/README.md): only hosts actually run end-to-end are marked verified; everything else stays "pending verification". No support badges are claimed in advance.

## Data & permissions

- Query content is sent to GameAnima servers; results may then be sent to the model vendor you choose. This is not pure local processing. See [Security & privacy](docs/security-and-privacy.md).
- Content readability is account-permission based; a 403 means the connection succeeded but this account cannot read that content.
- You are never required to upload full design documents or private GDDs through feedback channels; submit only the constraints needed to answer.

## Feedback & security

- Access problems, sourcing questions, capability suggestions: use this repository's Issues (enabled once the repo is public; **do not** attach keys, account emails, internal paths, database content, or full sessions).
- Vulnerability reports: see [SECURITY.md](SECURITY.md). Not collected via public issues.

## License & terms

- Materials license: see [LICENSE](LICENSE) (limited access-materials license; draft — the rights holder confirms subject and scope before formal release). No rights are granted to the GameAnima server side, knowledge-base content, or trademarks.
- Service terms, quotas, and account policy follow the official site's terms. This repository makes no unverified promises such as "unlimited free", "supports all clients", or "official-catalog certified safe".