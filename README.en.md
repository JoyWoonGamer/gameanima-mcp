# GameAnima MCP

![version](https://img.shields.io/badge/version-0.1.1916-blue)

> In the age of AI-assisted game production, what is missing most? The design document.

**GameAnima is a verifiable game-design decision layer: sourced diagnosis, recomputable plans, and self-check criteria.**

![GameAnima knowledge graph: linked design notes with hub-and-spoke navigation](assets/knowledge-graph.webp)

This repository provides official access materials. The server side and knowledge assets are **not** open-sourced here, and self-hosting is not offered.

简体中文：[README.md](README.md)

## What it does

Connect your own MCP client (Claude Code, Codex, Cursor, VS Code / Copilot, Hermes, opencode, Qoder, WorkBuddy, and more) to the GameAnima remote service and get sourced game-design help while your agent works:

| Capability | Notes |
|---|---|
| Diagnosis & candidate plans | Symptom-type questions get a diagnosis path and candidate plans first; when key facts are missing, the tool lists the gaps instead of guessing |
| Numeric evidence & recalculation | Formula cards come with variable tables, applicability conditions, and boundaries; every number can be recomputed |
| Methods & sources | Retrieval results include knowledge-base entry paths, public page links, and evidence tiers |
| Scope & self-check | Answers state applicability conditions and failure boundaries; decisions that still belong to humans are marked |

## What "verifiable" means in practice

"Verifiable" is not an adjective but a set of observable behaviors. Each row below maps to a real production call log, so you can check every claim yourself:

| Behavior | What it means | Where to verify |
|---|---|---|
| Conclusions carry sources | Retrieval returns entry paths, evidence tiers (A–E), public page links and verbatim excerpts; citation lists collect only entries actually used this round | [Demo 4](examples/demos/en/04-source-verification.md) |
| Numbers can be recomputed | Formula cards come with variable tables, units and applicability boundaries; when key facts are missing, the tool lists the gaps instead of producing a number | [Demo 2](examples/demos/en/02-numeric-recalc.md) |
| It stops when evidence is missing | Insufficient observations yield a missing-facts list rather than an invented answer; truncation and undetermined signals are labeled as-is | [Demo 3](examples/demos/en/03-system-tradeoff.md) · [Demo 5](examples/demos/en/05-method-cards-and-graph.md) |
| Decisions stay with humans | The tool provides structure, evidence and boundaries; "what to change, which option to pick" remains a human decision, and answers mark what is still up to humans | [Demo 1](examples/demos/en/01-symptom-triage.md) |

## How it works

![How it works: your MCP client → gameanima.com/mcp → 20 tools → dual-pool retrieval → sourced answers](assets/how-it-works.svg)

Authentication is OAuth browser authorization or a personal key (see "Quick start" below). Full tool reference: [docs/tools.md](docs/tools.md) (Chinese); parameter details follow the tool schemas your client actually discovers.

## Documentation map

| Document | What's inside |
|---|---|
| [docs/tools.md](docs/tools.md) | All 20 tools in five groups (Chinese) |
| [docs/knowledge-base.md](docs/knowledge-base.md) | What's in the knowledge base: scale snapshot, modules, evidence tiers, retrieval (Chinese) |
| [docs/faq.md](docs/faq.md) | FAQ: accounts, access, service boundaries, feedback (Chinese) |
| [docs/clients/README.md](docs/clients/README.md) | Per-client config examples and verification status |
| [skills/安装说明.md](skills/安装说明.md) | Expert skill package: download the ZIP and install it into your own client (Chinese) |
| [docs/security-and-privacy.md](docs/security-and-privacy.md) | Data flow, permissions, privacy boundaries |
| [examples/demos/](examples/demos/) | Five real production call demos |
| [CONTRIBUTING.md](CONTRIBUTING.md) · [CHANGELOG.md](CHANGELOG.md) · [SECURITY.md](SECURITY.md) | Contributing, change log, vulnerability reports |

## Real examples

The five demos below are real production call logs (verified 2026-12-05, service version `0.1.1916`, read from `ga_ping`) — not screenshots, not invented conversations. The demo prompts are original public prompts, labeled as such, and are not presented as real user cases. English write-ups live in `examples/demos/en/`; the Chinese originals (which contain the verbatim tool payloads) are in `examples/demos/`:

1. [Symptom triage: idle-game D2 retention drop](examples/demos/en/01-symptom-triage.md) · [中文](examples/demos/01-symptom-triage.md)
2. [Numeric recalculation: 560 points in 8 shots vs. a 1000-point target](examples/demos/en/02-numeric-recalc.md) · [中文](examples/demos/02-numeric-recalc.md)
3. [System-rule trade-off: free vs. paid premium currency](examples/demos/en/03-system-tradeoff.md) · [中文](examples/demos/03-system-tradeoff.md)
4. [Source verification: who said it, how solid, where's the quote](examples/demos/en/04-source-verification.md) — a three-step evidence chain: authors & year, evidence tier, public URL & verbatim excerpt · [中文](examples/demos/04-source-verification.md)
5. [Method cards & graph neighbors: how one mechanic pulls out a whole network](examples/demos/en/05-method-cards-and-graph.md) — five-part method cards plus real knowledge-graph edges (type / strength / provenance) · [中文](examples/demos/05-method-cards-and-graph.md)

## Quick start

Official access docs (same entry as the "Connect MCP" button on gameanima.com): [gameanima.com/public/docs.html](https://gameanima.com/public/docs.html)

Prerequisite: a GameAnima account with MCP access permission (not every registered account has access immediately).

1. Add the remote endpoint in your client: `https://gameanima.com/mcp`
2. Auth: prefer OAuth browser authorization (PKCE, scope `mcp:access`). Clients without OAuth can use a personal key: generate one on your account page (shown only once) and send it as an `Authorization: Bearer *** header. **Never put keys in query strings or issues.**
3. Self-check: ask your agent to call `ga_ping`; it returns connection status, service version, tool count, and vector-pool state.
4. Per-client config examples and verification status: [docs/clients/](docs/clients/README.md)

"Supported" status follows the [client verification table](docs/clients/README.md): only clients actually tested end-to-end are marked verified; everything else stays "pending verification". No support badges are claimed in advance.

## Data & permissions

- Query content is sent to GameAnima servers; results may then be sent to the model vendor you choose. Processing is not purely local. See [Security & privacy](docs/security-and-privacy.md).
- Content access is controlled by account permissions; a 403 means the connection succeeded but this account cannot read that content.
- You are never required to upload full design documents or private GDDs through feedback channels; submit only the constraints needed to answer your query.

## Feedback & security

- Access problems, sourcing questions, or capability suggestions: open an Issue in this repository (enabled once the repo is public; **do not** attach keys, account emails, internal paths, database content, or full sessions).
- Vulnerability reports: see [SECURITY.md](SECURITY.md). Not collected via public issues.

## License & terms

- Materials license: see [LICENSE](LICENSE) (limited access-materials license; draft — final terms and scope to be confirmed by the rights holder before formal release). No rights are granted to the GameAnima server side, knowledge-base content, or trademarks.
- Service terms, quotas, and account policy follow the official site's terms. This repository makes no unverified promises such as "unlimited free usage", "supports all clients", or "certified safe by official catalogs".
