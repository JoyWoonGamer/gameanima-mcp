# Demo 4 · Source verification: who said it, how solid, and where's the quote

> **Demo prompt** (original public prompt, not a real user case). Real production call log — verified 2026-12-05 against service version `0.1.1916` (read live from `ga_ping`: 20 tools, `vectors_stale=0`, 1187 entries in each pool). Host: Hermes (personal-key access). Chinese original: [04-source-verification.md](../04-source-verification.md). Tool payloads are verbatim; titles stored in Chinese are kept with English glosses.

## The user asked

> "People cite 'flow' when discussing difficulty design. Where does that idea come from? Who said it, in which year, and how solid is the evidence? I want to check it myself."

## Actual calls and returns (verbatim excerpts)

**Step 1 `ga_sources`** (external-source lookup, query = `心流 难度曲线 设计` / "flow difficulty-curve design") — returns a **source index**, not full texts: 1621 sources matched in the library, top 5 shown:

| Source (stored title + gloss) | Authors | Year | Venue | Evidence tier |
|---|---|---|---|---|
| 从课堂到主机：《flOw》自传 — from classroom to console: the flOw memoir (GDC 2007) | Jenova Chen, Kellee Santiago | 2007 | Game Developers Conference | D |
| 我是怎么让我妈打通《植物大战僵尸》的 — how I got my mom to beat Plants vs. Zombies (GDC 2012) | George Fan | 2012 | Game Developers Conference | D |
| 《快乐之道》十年后 — A Theory of Fun, ten years later (GDC Online 2012) | Raph Koster | 2012 | GDC Online | D |
| 重访「趣味」：《快乐之道》二十年 — revisiting fun: twenty years of A Theory of Fun (GDC 2024) | Raph Koster | 2024 | Game Developers Conference | D |
| 《不可征服》与电子游戏 — Invictus and video games (YouTube) | The Game Overanalyser | 2019 | Video essay | D |

Each entry carries a public URL (e.g., `gdcvault.com/play/685/…`) that opens the original for manual checking. The tool also states honestly: this is a **source index** answering "where does this claim come from, and is it solid enough" — it does not return full texts; for "how do I do this design" use `ga_design`, for "numeric formulas" use `ga_balance`.

**Step 2 `ga_read`** (read a library entry's full text by path, rel = `内容/策划与设计/数值平衡/评分与计分/计分.md`) — returns evidence tier **B**, the public page link `gameanima.com/view/scoring`, and a text excerpt (honestly marked `truncated: true` where cut):

> 计分把有效行为或结果映射为可比较的数值，规定哪些表现值得奖励以及如何排序……应按合法可达状态计算上界，并拿真实完成轨迹证明每档可达，而非只在表格里相加。

*(Translation: "Scoring maps effective behaviors or outcomes onto comparable numbers, deciding which performances deserve rewards and how to rank them… The upper bound should be computed over legally reachable states, and each tier's reachability proven with real completion trajectories — not by summing rows in a table.")*

**Step 3 `ga_cite`** (compile the entries actually used this round into a reference list) — returns:

```json
{"ok": true, "tool": "ga_cite", "references": [{"rel": "内容/策划与设计/数值平衡/评分与计分/计分.md",
  "title": "计分", "evidence_level": "B", "doc_id": "scoring",
  "url": "https://gameanima.com/view/scoring", "quote": "应按合法可达状态计算上界，并拿真实完成轨迹证明每档可达，而非只在表格里相加"}]}
```

The reference list contains only entries **actually used** this round (not hit candidates), sorted by evidence tier, each with a clickable public URL and a verbatim quote excerpt.

## What the user gets

A **manually re-checkable evidence chain**: who wrote it (authors + year + venue) → how solid (evidence tiers A–E; GDC talks and video essays are honestly marked D, not inflated) → where the quote is (public URL + verbatim excerpt). None of the three steps requires trusting the agent's word — every step opens a link you can check yourself.

## Boundaries (stated honestly)

- `ga_sources` gives only the index and summaries, not full texts of external sources; summaries are Chinese translations, falling back to the English original when untranslated, and an empty string when both are empty (never invented).
- Evidence tiers are the knowledge base's own grading scheme (A–E, five tiers; meanings documented in the library's source-evidence spec). D = talks / video essays (secondary sources) — weigh the venue yourself when citing.
- `ga_read` returns only opening paragraphs for weak-permission accounts; a 403 is a permission boundary, not a failure.
- What still belongs to human judgment: how solid a source is, is a clue not a conclusion; check each entry's own applicability conditions before adopting it.