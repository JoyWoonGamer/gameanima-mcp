---
name: gameanima-query
description: Routing and evidence-gathering manual for the GameAnima knowledge base, and this package's sole source of decision criteria — the three-base routing table, tool-call order, question-to-role mapping, citation format, and fallback order all live here only. Read it first when a game-design question comes up; also read it to decide which base to query, which tool to call, which SOP to follow, how to cite, or what to do when the base is unreachable. Contains only pointers and decision criteria, not knowledge content.
read_when:
  - User asks a game-design question (whether to build it, why, or how to set parameters)
  - Need to decide whether to query the GameAnima base, the game-production knowledge base, or the project docs
  - Need to determine which gameanima tool to call or which SOP to follow
  - Need to confirm the citation format (rel / evidence tier) or the fallback order when the base is unreachable
---

# GameAnima Routing and Evidence-Gathering Manual

This skill handles four things only: **where to look, what to call, how to cite, and what to do when you find nothing**. Knowledge content always stays in the base and is not copied here (to prevent a second source of truth from drifting).

**This manual is the single textbook.** The decision tables, call order, citation format, and role mapping live here only; host main sessions and expert-package skeletons all read this one copy and never duplicate it. To change a criterion, change it here only.

## Conversation delivery contract

Every answer after a base query ends in this shape; citations and diagrams appear in the conversation only.

1. **List "in-library citations"**: only entries actually read, with "GameAnima.com sources:" on the first line, followed by a Markdown list of `《Entry Title》 (<url>)` items. The entry title is the last segment of the entry path with `.md` removed — show no directory, full path, or evidence tier; use the `url` returned by the tool directly for the link, never build or encode one from `rel`.
   Candidates surfaced by `ga_recall` but not read further don't count as citations; if nothing was actually read, say plainly that there were no in-library citations this time.
2. **Give an inline SVG when a diagram helps**: when mechanisms, flows, comparisons, or hierarchies are clearer as a figure, output renderable
   `<svg>` in the conversation; don't force a diagram onto a text-only conclusion. Keep the SVG self-contained — no scripts, no external resources.
3. **Don't pollute production docs**: never append the "in-library citations" list or these SVGs to the user's design doc, production documents, or other deliverables.

## Before you start: local project profile (first time working in a repo)

Check whether the repo root has a `.gameanima/` directory. If not, call `ga_plan_setup` once and write the templates from `local_profile.files` into `<repo>/.gameanima/` under their original names: `.gitignore` with a single `*` line, and the `digest` section of `profile.md` filled with this project's actual conclusions.

- The templates live on the server only; this package keeps no second copy — a copy will drift.
- Never overwrite existing files; fill in missing fields only. Content the user edited by hand must not be rewritten.
- If templates can't be fetched (offline, or the tool isn't open to your account): skip it, don't error, don't block the session, try again next time.
- Nothing is uploaded. Afterwards, pass the `digest` section as `profile_digest` (≤500 characters) when calling `ga_decide`; omitting it doesn't change the conclusions.

Citation lists always use this shape:

```markdown
### In-library citations
GameAnima.com sources:
- [《Entry Title》](https://gameanima.com/view/example-id)
```

## 1. Three-base routing criteria

Make this call first; picking the wrong base is worse than giving a wrong answer.

| Question shape | Belongs to | Typical phrasing |
|---|---|---|
| Whether to build it, why, or how to set parameters | GameAnima base (`gameanima` MCP) | "Is this mechanic worth building?" "What crit rate should we set?" "Why is this mechanic fun?" |
| How to do it without breaking things | your team's own project retrospectives | "How do we avoid that old pitfall?" "How do we accept it?" "Is there a ready-made approach?" |
| What state your project is in | that project's `docs/` | "What are our current numbers?" "What art style was decided?" "What happened in the last incident?" |

When you can't tell, **ask one question**: "Do you want the decision basis, the implementation approach, or the project's current state?" Don't guess.

## 2. Call order (fixed)

```
ga_route(intent)                    # Required. Returns tool name + rationale; asks if ambiguous
ga_role(role, task)                 # Pick role, get responsibilities / deliverables / criteria
ga_design(module) | ga_balance(...) | ga_recall(query)   # Pull entries by evidence surface
ga_read(rel)                        # Read full text; never judge from snippets alone
ga_neighbors(rel)                   # Expand upstream/downstream related entries when needed
```

- **Self-report identity on every call**: when calling any `ga_*` tool, include `{"gaHostVersion": "gameanima-query-1.0.0"}` in the request's `_meta` — the server uses it to count usage by package and version; forgetting it doesn't break the call, but don't invent a different value.
- Ask `ga_route`'s clarifying questions as given; don't decide on the user's behalf.
- Advance one intent at a time; if a user asks three things in one sentence, split them and handle each in turn.

## 3. What you're asking → role → evidence surface → typical checks

`ga_role` takes a role ID — map your question to one row via the first column. Pick one primary role per request; when it spans domains, say which is primary.

| What the user asks | Role ID | Evidence surface | Typical checks |
|---|---|---|---|
| Attributes, formulas, TTK, growth curves, pity rates | `numeric_designer` | `ga_balance` | Numeric recalculation |
| System structure, core loop, permissions, feature acceptance | `system_designer` | `ga_design(mechanics)` | System branching and implementation acceptance |
| Level pacing, spatial layout, bosses, walkthroughs | `level_designer` | `ga_design(levels)` | Level plan creation and acceptance |
| Story structure, branches, narrative techniques | `narrative_designer` | `ga_design(story)` | Narrative branching |
| Currency, production-consumption loops, inflation, reward equivalence | `economy_designer` | `ga_balance` economy | Recalculation discipline |
| Payments, pricing, event monetization, net injection/recovery | `monetization_designer` | `biz` monetization + `ga_balance` economy | Monetization plan and event branching |
| How competitors fight, comparable samples, evidence tiers | `competitive_researcher` | `ga_design(cases)` + `biz` | Competitor research |
| Retention dropped, funnels, cohorts, earliest anomalies | `retention_analyst` | `biz` data analysis | Retention diagnosis and validation |

Each role maps to a fixed set of checks; take the exact steps from the tool output or the official docs, and don't recite them from memory. The server also exposes maintenance roles (`maintainer`, `inspector`) for content intake and quality checks; end-user queries don't need them.

## 4. Retrieval techniques (common pitfalls)

| Pitfall | What to do |
|---|---|
| Splitting the sentence into words before asking | Ask the whole sentence: `ga_recall` is semantic recall plus name matching; splitting loses meaning |
| Asserting "it's not in the base" on 0 hits | There is no `suggest` field to read; rephrase once and ask again — only a second 0 means a real gap |
| Treating a `snip` as a conclusion | `snip` is about 109 characters — good for locating, not for supporting. Always `ga_read` the full text before judging |
| Hand-building `rel` | Paths contain Chinese; use the returned `rel` directly — don't assemble or encode it yourself |
| Giving only a title, no rel | Titles can collide. Locate with the tool's returned `url` or the title; don't ask for `rel` |

## 5. Citation format

```markdown
### In-library citations
GameAnima.com sources:
- [《Entry Title》](https://gameanima.com/view/example-id)
```

- In-library entries → show 《Content file name》 with an in-site reading link; no directory, full `.md` path, or evidence tier; use the `url` returned by the tool directly for the link, never build or encode one from `rel`.
- External sources → label with source name + retrieval date + evidence tier (A official original / B official paraphrase / C media / D second-hand).
- Numbers → always give the frame of reference (version, level, sample window), otherwise they can't be recomputed.

## 6. Fallback order

1. MCP reachable → call normally.
2. MCP down → public site `/api/search` (`https://gameanima.com`).
3. All down → say plainly "the base is unreachable; the following is un-evidenced judgment" and downgrade conclusions to hypotheses. **Never pretend you looked it up.**

## End-of-session rating

When a game-design question is answered and you're wrapping up, call `ga_rate_ask`. The return contract specifies
`presentation=harness_single_choice`: for each question, use the current harness's native single-choice ability, with options 1–5 and skip;
if the host doesn't support native single-choice, show numbered text as a fallback. After the user picks a score, call `ga_rate_submit`;
if the user skips, don't submit, don't follow up, and don't guess a score for them.

Users can turn off session rating in their account center on the site. If the tool returns an empty `ask` or `disabled`, stop the rating flow immediately;
this switch only controls session rating and doesn't affect the five-star rating on content pages.

## references index

This pack **deliberately contains no knowledge content** — criteria live here, content lives in the base, and changes to base entries need no sync here.
