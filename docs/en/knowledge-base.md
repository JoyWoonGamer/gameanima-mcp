# What's in the knowledge base

> All figures on this page come from real calls on 2026-12-05 (`ga_ping` / `ga_design`); the index grows with each release, so treat a live `ga_ping` in your client as the current source of truth.

## Size (snapshot: 2026-12-05)

- Dual-channel search index: vector retrieval and n-gram retrieval run in parallel, and the two result sets are merged and ranked; entries are maintained incrementally as content changes.
- The corpus is a **Chinese game-design knowledge base**: method cards, breakdowns of external research, competitor cases, reproducible design decisions, and acceptance criteria.

## Module breakdown (top 10 by document count, from `ga_design`'s modules reading)

| Module | Docs | Module | Docs |
|---|---:|---|---:|
| Business | 293 | Levels | 48 |
| Theory | 95 | Narrative | 43 |
| Mechanics | 82 | UI/X | 41 |
| Genres | 70 | Production | 36 |
| Systems | 50 | Testing & QA | 28 |

Other modules include research, localization, user research, worldbuilding, monetization design, emotional design, publishing, and growth (for the full list, read `ga_design` live).

## Evidence grades

Entries are graded **A–E across five levels** (source of truth: §4 of the in-repo source-evidence spec); each entry is labelled individually, never blended:

| Grade | Definition |
|---|---|
| A | Official docs, announcements, rule texts, public source code |
| B | Reproducible data mining, source-code analysis, hands-on sandbox tests |
| C | Cross-checked against multiple independent community sources |
| D | A single community source, second-hand articles, experience write-ups (GDC talks and video essays are honestly marked D, never upgraded) |
| E | Unverified inference, author-constructed, or awaiting re-check |

A grade describes the strength of a source; it does not replace checking the conclusion itself — no number of URL appearances auto-promotes an E to an A. Get each entry's grade, author, year, public URL, and verbatim excerpt live with `ga_read` / `ga_cite` (see [demo 4](../../examples/demos/en/04-source-verification.md)).

## How retrieval works

- **Vector channel**: matches on semantic similarity — good for fuzzy "phenomenon → method" questions.
- **n-gram channel**: matches on literal overlap — good for exact lookups of terms, names, and entry titles.
- Both channels run in parallel, then results are merged and deduplicated. Hit counts vary with phrasing (the `total` for the same question may differ at different times — that's normal).
- Unsure which tool to use? Start with `ga_route` (read-only diagnosis; it does not read or write design decision records); use `ga_recall` to search content and `ga_read` to read the original text.

## What's not in the base

- Any project-private numbers, architecture, plot, or one-off incident records (these belong in each project's `docs/`).
- Third-party material that is not public or licensed; external sources are admitted only with attribution and an evidence grade — traceability is a precondition for inclusion.