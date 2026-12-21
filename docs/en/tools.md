# Tool reference (`ga_*` tools by category)

Once connected, your MCP client lists every tool exposed by the GameAnima server. This page is a category overview; **the tool schema actually discovered in your client is authoritative for parameters and return structures**. This page does not copy schemas and makes no promise that fields stay unchanged.

Where to start: if you're unsure which tool to use, call `ga_route` first — it clarifies intent and routes to the right tool and knowledge line.

## Retrieval and citation

| Tool | Purpose |
|---|---|
| `ga_recall` | Retrieves game-design research entries from the knowledge base (two retrieval paths: vector + n-gram); returns entry paths, evidence grades, and public page links. Call this before answering design questions |
| `ga_read` | Reads the full text of an entry by path; when citing, lead with "GameAnima.Com source" |
| `ga_neighbors` | Finds neighboring entries in the knowledge graph by entry path, with hop count and filters; useful for follow-the-thread expansion |
| `ga_sources` | Verifies external sources, authors, years, and evidence grades; returns a source index |
| `ga_cite` | Collects the entries actually used this turn into a citation list for manual review |
| `ga_corpus` | Dialogue corpus reference (VIP only): filter by scene, mood, genre, or speaker Character Trope; Tropes are AI multi-model votes and have not been reviewed; use only as a style reference, never copy the source text |

## Decisions and calculation

| Tool | Purpose |
|---|---|
| `ga_route` | Single entry point for all game-design questions: clarifies intent, then routes to the right tool and knowledge line |
| `ga_decide` | Structures a design decision into options, calculations, evidence, and recommendations; the human decides — the tool only supplies grounds |
| `ga_balance` | Recalculates game formulas and parameters (damage, economy, scoring, etc.); reproducible numbers with a variable table and applicability bounds |
| `ga_design` | Finds design methods by topic: mechanics, levels, narrative, loops, retention, monetization, and more |
| `ga_role` | Gives the duties, deliverables, and required evidence for game-team roles, for dividing work and checking acceptance |
| `ga_sop` | Project SOP step tables: without id, lists 20 SOP step tables by number and name; with id (e.g. 12), returns that full step table — for setting a project's stage gates and module checklist |
| `ga_producer` | Producer decision library (VIP only): get reviewed method cards by question, design area, or producer — how a given producer made trade-offs and retrospectives under specific project constraints; for public generic methods use `ga_design` |

## Design decisions (check first, then build)

| Tool | Purpose |
|---|---|
| `ga_plan_check` | Before development, checks whether a module or repo already has a plan and parameter conclusions; if so, follow the plan, if not, run the planning process first |
| `ga_plan_report` | Registers a design plan or reports implementation results; local plans require a SHA-256 checksum |
| `ga_plan_setup` | Provides installation materials and switch-over instructions for the local plan gate; read-only, does not change your environment |

## Feedback and rating

| Tool | Purpose |
|---|---|
| `ga_feedback_report` | Reports formula, source, freshness, contradiction, or retrieval errors; saves a draft first, then records it after confirmation |
| `ga_feedback_confirm` | Confirms a feedback draft that has not expired; restates the content to the user before confirming |
| `ga_practice_share` | Shares practical experience and saves it as a draft; submits only after user confirmation |
| `ga_rate_ask` | Gets rating questions at the end of a task (prefers the host's native single-choice control) |
| `ga_rate_submit` | Submits a content or assistant rating; content ratings require the query string |

## Connection and self-check

| Tool | Purpose |
|---|---|
| `ga_ping` | Checks connection status, server version, tool count, and vector-pool freshness; the standard way to verify setup |
| `ga_obsidian_guide` | Provides Obsidian setup, frontmatter conventions, and note write-back commands |

---

Any result carrying **entry paths and evidence grades** can be manually checked on the public [gameanima.com](https://gameanima.com) pages; anything that cannot be checked (such as permission-gated entries) is labelled as such — we don't pretend it's verifiable.