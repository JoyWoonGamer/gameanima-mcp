# Demo 1 · Symptom triage: idle-game D2 retention drop

> **Demo prompt** (original public prompt, not a real user case). Real production call log — verified 2026-12-05 against service version `0.1.1916` (read live from `ga_ping`). Host: Hermes (personal-key access). Chinese original: [01-symptom-triage.md](../01-symptom-triage.md). Tool payloads are verbatim; knowledge-base entry titles are identifiers and stay in Chinese, with English glosses.

## The user asked

> "My idle game's day-2 retention dropped. What should I diagnose first?"

## Actual calls and returns (verbatim excerpts)

**Step 1 `ga_route`** (intent routing) — returns the candidate tool family and usage shape:

```json
{"ok": true, "tool": "ga_route", "intent": "放置类游戏第二天留存下降，先诊断什么？",
 "candidates": [{"tool": "ga_design",
   "why": "解决游戏设计怎么做：机制、关卡、剧情、玩法循环、留存、商业、测试；非游戏设计先 ga_route 取迁移方法。给问题或模块，回「定义概述＋要点＋误区＋自检」卡；",
   "skill_shape": {"defaults": "默认 module 自动判定、topic 可省",
                   "steps": "说清设计问题→挑 1–2 个模块卡→只读最像的几篇",
                   "verify": "把卡里的判据对照当前设计，逐条打勾"}}]}
```

*(The `why` field, in English: "Answers how-to game-design questions — mechanics, levels, narrative, gameplay loops, retention, monetization, testing; for non-design questions, run ga_route first to get a transferable method. Given a problem or module, it returns a 'definition overview + key points + pitfalls + self-check' card.")*

**Step 2 `ga_recall`** (in-library retrieval, top=5) — returns a sourced entry list:

| Entry (stored title + gloss) | Link | Evidence tier | Relevance |
|---|---|---|---|
| 流失诊断 — player-churn diagnosis | gameanima.com/view/player-churn-diagnosis | B | 0.70 |
| 游戏 A/B 实验与留存判断 — A/B testing & retention decisions | gameanima.com/view/game-ab-test-retention-decision | B | 0.6494 |
| 运行时性能自适应降档 — runtime performance adaptive down-scaling | gameanima.com/view/runtime-performance-adaptive-scaling | — | 0.6484 |
| 06 · 放置与转生系统 — idle & reincarnation systems | gameanima.com/view/idle-reincarnation-system | B | 0.648 |
| 每日挑战中期胜利巡游 — daily-challenge mid-run victory lap | gameanima.com/view/daily-challenge-victory-lap-diagnosis | — | 0.6423 |

(Entries 3 and 5 — runtime performance down-scaling and the daily-challenge victory lap — are only weakly related to the retention question; kept honestly rather than deleted.)

Live retrieval signals: `vectors_stale=0`, both channels (vec + n-gram) returned 5 hits each, `signal.judged=false` (signal ratio 0.467 is below the 0.5 threshold — the tool honestly marks "not judged" instead of forcing an answer).

## What the user gets

A **sourced diagnosis path**: first confirm with first-login cohorts which checkpoint (D1 / D7 / D30) went abnormal earliest, then verify the cause against player behavior (excerpt from the retrieved player-churn-diagnosis entry); every suggestion links back to a public page you can check yourself.

## Boundaries (stated honestly)

- The tool does not invent project data: when the signal is insufficient it marks "not judged" instead of pretending to know.
- Retrieval relevance is a ranking signal, not a guarantee of conclusions; check each entry's own applicability conditions before adopting it.
- What still belongs to human judgment: once the diagnosis path is given, "what to change" depends on the project's own observed data.