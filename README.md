# GameAnima MCP

![GameAnima MCP](https://img.shields.io/badge/MCP-server-blue) ![license](https://img.shields.io/badge/license-limited--access-orange) ![protocol](https://img.shields.io/badge/protocol-MCP-blueviolet) ![docs](https://img.shields.io/badge/docs-中文%20%7C%20EN-green) [![MCP Registry](https://img.shields.io/badge/MCP%20Registry-active-brightgreen)](https://registry.modelcontextprotocol.io/v0/servers/com.gameanima%2Fmcp/versions/0.1.2051)

> In the age of AI-assisted game production, what is missing most? The design document.

**GameAnima is a verifiable game-design decision layer: sourced diagnosis, recomputable plans, and self-check criteria.**

MCP (Model Context Protocol) is an open protocol that lets AI clients connect to external tools and knowledge in a standard way. This repo is GameAnima's official access kit — the server and knowledge assets are not open-sourced here.

> [!NOTE]
> Who it's for: game designers, producers, and AI agents that need grounded game-design answers. Every conclusion carries its source entry, evidence grade, and verifiable excerpt — no guesswork; numbers are recomputable, and human decisions are flagged as such.
> Works with any client that speaks remote MCP (HTTP). Ready-made setup for Claude Code, Codex, opencode, Qoder, WorkBuddy and Hermes — see the [client setup guide](docs/clients/README.md).

![GameAnima knowledge graph: linked design notes with hub-and-spoke navigation](assets/knowledge-graph.webp)

> [!IMPORTANT]
> This repository provides official access materials. The server side and knowledge assets are **not** open-sourced here, and self-hosting is not offered.

🌐 Language / 语言：**English** (current) · [简体中文](README.zh.md) · [繁體中文](README.zh-TW.md)

## Table of Contents

- [Try a question like this](#try-a-question-like-this)
- [What it does](#what-it-does)
- [What "verifiable" means in practice](#what-verifiable-means-in-practice)
- [How it works](#how-it-works)
- [Documentation map](#documentation-map)
- [Real examples](#real-examples)
- [Quick start](#quick-start)
- [Data & permissions](#data--permissions)
- [Feedback & security](#feedback--security)
- [License & terms](#license--terms)

## Try a question like this

The three prompts below can be copied and asked as-is; each maps to a real production call log you can check line by line:

- "My idle game's day-2 retention dropped. What should I diagnose first?" → [Demo 1 · Symptom triage](examples/demos/en/01-symptom-triage.md)
- "In my scoring mode, 8 shots only reached 560 points against a 1000-point target. Is this numeric target reachable? How should I adjust it?" → [Demo 2 · Numeric recalculation](examples/demos/en/02-numeric-recalc.md)
- "In my simulation/management game, should the premium currency be earnable for free through gameplay, or sold only? How do I weigh the two acquisition policies?" → [Demo 3 · System-rule trade-off](examples/demos/en/03-system-tradeoff.md)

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

![How it works: your MCP client → gameanima.com/mcp → tool set → dual-pool retrieval → sourced answers](assets/how-it-works.en.svg)

### Capability architecture

```mermaid
flowchart TB
  subgraph F["Frontend Layer · Access & Decision Channels"]
    direction LR
    F1["Web & 3D Brain<br/>Browse · Graph · Public Docs"]
    F2["MCP Service<br/>24 tools (Recall / Balance / Plans)"]
    F3["Skill Injection<br/>gameanima-query playbook"]
    F4["Expert Pack<br/>3 iron rules · live query only"]
    F5["Local Profile<br/>.gameanima/ (stays local)"]
    F4 -->|direct call| F2
    F4 -->|read/write| F5
    F4 -.->|rule pointer| F3
    F3 -.->|tool order| F2
  end
  subgraph I["Index Layer · Navigation & Links"]
    IDX["Global Index & 4-Axis Positioning (category / theme / style / type)"]
  end
  subgraph K["Knowledge Layer · Controlled Assets"]
    direction LR
    K1["Design Library<br/>8 categories: methods, formulas, cases"]
    K2["Narrative Corpus<br/>Dialogue across 11 genres"]
  end
  K --> I --> F
```

Authentication prefers OAuth browser authorization (`PKCE`, `mcp:access`), with personal keys as fallback for clients without OAuth (see "Quick start" below). Full tool reference: [docs/en/tools.md](docs/en/tools.md); parameter details follow the tool schemas your client actually discovers.

## Documentation map

| Document | What's inside |
|---|---|
| [docs/tools.md](docs/en/tools.md) | All tools in five groups |
| [docs/knowledge-base.md](docs/en/knowledge-base.md) | What's in the knowledge base: scale snapshot, modules, evidence tiers, retrieval |
| [docs/faq.md](docs/en/faq.md) | FAQ: accounts, access, service boundaries, feedback |
| [docs/clients/README.md](docs/en/clients/README.md) | Per-client config examples |
| [skills/installation.md](skills/en/安装说明.md) | Expert skill package: download the ZIP and install it into your own client |
| [docs/security-and-privacy.md](docs/en/security-and-privacy.md) | Data flow, permissions, privacy boundaries |
| [examples/demos/en/](examples/demos/en/) | Five real production call demos |
| [CONTRIBUTING.md](CONTRIBUTING.md) · [CHANGELOG.md](CHANGELOG.md) · [SECURITY.md](SECURITY.md) | Contributing, change log, vulnerability reports (Chinese) |

## Real examples

The five demos below are real production call logs (re-verified 2026-12-10) — not screenshots, not invented conversations. The demo prompts are original public prompts, labeled as such, and are not presented as real user cases. English write-ups live in `examples/demos/en/`; the Chinese originals (which contain the verbatim tool payloads) are in `examples/demos/`:

1. [Symptom triage: idle-game D2 retention drop](examples/demos/en/01-symptom-triage.md) · [中文](examples/demos/01-symptom-triage.md)
2. [Numeric recalculation: 560 points in 8 shots vs. a 1000-point target](examples/demos/en/02-numeric-recalc.md) · [中文](examples/demos/02-numeric-recalc.md)
3. [System-rule trade-off: free vs. paid premium currency](examples/demos/en/03-system-tradeoff.md) · [中文](examples/demos/03-system-tradeoff.md)
4. [Source verification: who said it, how solid, where's the quote](examples/demos/en/04-source-verification.md) — a three-step evidence chain: authors & year, evidence tier, public URL & verbatim excerpt · [中文](examples/demos/04-source-verification.md)
5. [Method cards & graph neighbors: how one mechanic pulls out a whole network](examples/demos/en/05-method-cards-and-graph.md) — five-part method cards plus real knowledge-graph edges (type / strength / provenance) · [中文](examples/demos/05-method-cards-and-graph.md)

## Quick start

### 30-second one-line setup (no manual JSON)

Send this single sentence to your AI client (Claude Code, Cursor, Windsurf, Codex, Qoder, etc.) and let it write the config and guide you through **OAuth sign-in**:

> Connect me to the GameAnima MCP (`https://gameanima.com/mcp`), write the config for your client, guide me through OAuth sign-in, and verify the connection.

- **12 scenario prompts & tool mapping** (draft a new game, diagnose balance, design a system, write dialogue, etc.): [gameanima.com/public/usage.html](https://gameanima.com/public/usage.html)
- **Official access docs** (same entry as the "Connect MCP" button on gameanima.com): [gameanima.com/public/docs.html](https://gameanima.com/public/docs.html)

Prerequisite: a GameAnima account with MCP access permission (not every registered account has access immediately).

1. Add the remote endpoint in your client: `https://gameanima.com/mcp`
2. Auth: prefer OAuth browser authorization (PKCE, scope `mcp:access`). Clients without OAuth can use a personal key: generate one on your account page (shown only once) and send it as an `Authorization: Bearer ***` header. **Never put keys in query strings or issues.**
3. Self-check: ask your agent to call `ga_ping` and confirm the connection status and the tools it exposes.
4. Per-client config examples: [client setup](docs/clients/README.md)

One-click install (you still need to log in or authorize after adding the config; verification level per host is noted below):

**Codex** — put your personal key into the environment variable `GAMEANIMA_KEY` first:

```bash
codex mcp add gameanima --url https://gameanima.com/mcp --bearer-token-env-var GAMEANIMA_KEY
```

Configured by file: **Qoder**, **WorkBuddy**, **Hermes** — see the [client setup guide](docs/clients/README.md) for config examples.

Needs your own account or model: **Claude Code** (sign in with your own Claude account), **opencode** (depends on the model you choose):

```bash
claude mcp add --transport http -s user gameanima https://gameanima.com/mcp -H "Authorization: Bearer <your-personal-key>"
opencode mcp add gameanima --url https://gameanima.com/mcp --header "Authorization=Bearer <your-personal-key>"
```

"Supported" status follows the [client setup guide](docs/clients/README.md): the clients listed there work as described; for anything else, connect it as a remote MCP server using the generic config.

## Data & permissions

- Query content is sent to GameAnima servers; results may then be sent to the model vendor you choose. Processing is not purely local. See [Security & privacy](docs/security-and-privacy.md).
- Content access is controlled by account permissions; a 403 means the connection succeeded but this account cannot read that content.
- You are never required to upload full design documents or private GDDs through feedback channels; submit only the constraints needed to answer your query.

## Feedback & security

- If this MCP access kit helps your game design or AI workflow, feel free to leave a **Star** ⭐️ in the top right to support ongoing updates.
- Access problems, sourcing questions, or capability suggestions: open an Issue in this repository (enabled once the repo is public; **do not** attach keys, account emails, internal paths, database content, or full sessions).
- Vulnerability reports: see [SECURITY.md](SECURITY.md). Not collected via public issues.

## License & terms

- Materials license: see [LICENSE](LICENSE) (limited access-materials license; draft — final terms and scope to be confirmed by the rights holder before formal release). No rights are granted to the GameAnima server side, knowledge-base content, or trademarks.
- Service terms, quotas, and account policy follow the official site's terms. This repository makes no unverified promises such as "unlimited free usage", "supports all clients", or "certified safe by official catalogs".
