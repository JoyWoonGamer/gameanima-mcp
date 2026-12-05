# Demo 5 · Method cards & graph neighbors: how one mechanic pulls out a whole network

> **Demo prompt** (original public prompt, not a real user case). Real production call log — verified 2026-12-05 against service version `0.1.1916` (read live from `ga_ping`: 20 tools, `vectors_stale=0`, 1187 entries in each pool). Host: Hermes (personal-key access). Chinese original: [05-method-cards-and-graph.md](../05-method-cards-and-graph.md). Tool payloads are verbatim; entry titles are identifiers and stay in Chinese, with English glosses.

## The user asked

> "How do I build the reincarnation (prestige) system of an idle game so it doesn't get stale? Give me actionable mechanic cards, not empty talk."

## Actual calls and returns (verbatim excerpts)

**Step 1 `ga_design`** (find design methods by module, module = `mechanics`, limit = 3) — returns 3 mechanic cards, each with a five-part structure ("composition elements / design goals / common pitfalls / cases / self-check questions") and a public page link:

| Method card (stored title + gloss) | Public link | One-line shape |
|---|---|---|
| 上手曲线 — learning curve | gameanima.com/view/learning-curve | A three-stage learning trajectory: novice (no frustration) → growth (sustained novelty) → mastery (ceiling height) |
| 随机机制 — randomness mechanics | gameanima.com/view/random-mechanism | Combat randomness controls variance, content randomness manages rarity — the source of surprise and replay value |
| 回合制 — turn-based | gameanima.com/view/turn-based | Discrete-turn action budget and ordering system (weakest fit to this question; kept honestly) |

At the same time it returns the **signal reading honestly**: `signal: {ratio: 0.143, threshold: 0.5, judged: false}` — the literal-word hits were only the two generic words "game" and "system", below the threshold, so the tool marks "not judged" instead of pretending to answer the reincarnation question. The return also includes per-module document counts (e.g., commercial 293, theory 95, systems 82) so you can judge retrieval coverage.

**Step 2 `ga_neighbors`** (graph-neighbor navigation, rel = the learning-curve entry, hops = 1) — returns the entry's real edges in the knowledge graph: **out-degree 1, in-degree 7, 8 edges total**, each carrying type, strength, provenance, and a context excerpt:

| Neighbor entry | Edge type | Strength | Direction | Provenance |
|---|---|---|---|---|
| 上手精通曲线 — mastery-progression curve (design-theory module) | 同源 same-origin | strong | out | auto |
| 上手精通曲线 (same as above) | 同源 same-origin | strong | in | auto |
| 心流区间机制 — flow-zone mechanic | 关联 association | medium | in | manual |
| 教学顺序与撤扶节奏 — teaching order & scaffolding withdrawal | 关联 association | medium | in | auto |
| 导航辅助的取舍 — navigation-aid trade-offs | 关联 association | medium | in | auto |
| 完整数值设计案例 — a complete numeric-design case | 关联 association | medium | in | auto |
| 关卡节奏 — level pacing | 关联 association | medium | in | auto |
| 网吧渠道地推作业体系 — internet-café channel field-promotion playbook | 关联 association | medium | in | auto |

"Same-origin" edges are bidirectional strong edges across modules (context excerpt: "跨模块同源对（全库索引 §五），双向强边" — "cross-module same-origin pairs (full-library index §5), bidirectional strong edges"); every edge carries a context excerpt explaining **why it is connected** — e.g., the flow-zone mechanic's edge context reads "the learning curve is the player's learning path into the game channel". Edges come from two provenances: auto (extracted from in-text references) and manual (human-annotated); the two are never mixed.

## What the user gets

Two things: **actionable mechanic cards** (five parts: elements / goals / pitfalls / cases / self-checks, plus public links you can open and verify) and **a navigable graph** (follow "same-origin" to the theory-level mastery-progression curve; follow "association" to adjacent mechanics like teaching order and level pacing) — retrieval stops being one-shot Q&A and becomes following the vine to the melon.

## Boundaries (stated honestly)

- The three cards from Step 1 are the **closest mechanics**, not a direct answer to "reincarnation systems"; when the signal is insufficient the tool marks "not judged" (here ratio 0.143 < 0.5) instead of pretending.
- Graph edges mean "related", not "equivalent": strength (strong / medium / weak) and type (same-origin / association / conflict / counter / …) help ranking, but check each entry's own applicability conditions before adopting.
- What still belongs to human judgment: mechanic cards give structure and criteria; "which card to pick, and how much to change" depends on the project's own player data.