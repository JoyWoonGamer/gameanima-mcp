# Demo 2 · Numeric recalculation: 560 points in 8 shots against a 1000-point target

> **Demo prompt** (original public prompt, not a real user case). Real production call log — verified 2026-12-05 against service version `0.1.1916` (read live from `ga_ping`). Host: Hermes (personal-key access). Chinese original: [02-numeric-recalc.md](../02-numeric-recalc.md). Tool payloads are verbatim; translated excerpts are labeled as such.

## The user asked

> "In my scoring mode, 8 shots only reached 560 points against a 1000-point target. Is this numeric target reachable? How should I adjust it?"

## Actual calls and returns (verbatim excerpts)

**Step 1 `ga_decide`** (decision structuring, no facts supplied) — the tool **refuses to guess** and honestly lists the gaps:

```json
{"ok": true, "status": "insufficient", "reason": "missing_facts",
 "missing_facts": ["target_score", "current_score", "turns", "legal_trajectory"],
 "recipe": "score_reachability", "role": "numeric_designer"}
```

**Step 2 `ga_balance`** (formula recalculation, domain = scoring & scorekeeping) — returns a **formula card + variable table**. Translated excerpt (formulas unchanged):

```
Formula 1: ELO expected win rate
E_A = 1 / (1 + 10^((R_B − R_A) / 400))
R_A = 1800, R_B = 1400 → E_A = 0.909, E_B = 0.091
Variable table: R_A = player A's rating (points, range 100–3000, default 1500) …
```

It also returns applicability boundaries verbatim: "this is a **pre-match** prediction, not a runtime formula", "not applicable: team play without draws", and so on.

**Step 3 `ga_decide` (facts completed)** — re-verification: the first fact-completion attempt returned `unsupported/out_of_scope`, attributed to a wrong fact shape (`legal_trajectory` was given as text, but this recipe requires a boolean); after fixing the shape, the same call returned a complete decision card:

```json
{"ok": true, "status": "complete", "recipe": "score_reachability",
 "calculation": {"status": "computed",
   "substitution": "target_score=1000；current_score=560；turns=8；gap=440；completion_ratio=0.56；current_average=70.0；required_average=125.0；average_gap=55.0"},
 "options": {"alternatives": [
   {"id": "A", "title": "先找合法路线或提高单发有效分，不改目标"},
   {"id": "B", "title": "下调目标分或增加发数（必须真人复测并补齐合法轨迹证据）"},
   {"id": "C", "title": "保持现状继续采集（不用平均分外推必达）"}]}}
```

*(The three option titles, in English: A — "find a legal route or raise the per-shot effective score first, without changing the target"; B — "lower the target score or add more shots (must be re-tested by a real player, with a complete legal-trajectory record)"; C — "keep the status quo and keep collecting data (do not extrapolate guaranteed reachability from averages)".)*

## What the user gets

A recomputable formula card: symbols, units, domains, defaults, and applicable / non-applicable scenarios are all in the table, and you can redo the arithmetic yourself from the formula — this is what a "recomputable plan" actually looks like.

## Boundaries (stated honestly)

- **Domain match does not guarantee precision**: this question uses a custom scoring rule; the tool returned the closest formula cards within the "scoring & scorekeeping" domain (ELO / Glicko-style rating formulas), not a direct reachability verdict for "8 shots × per-shot cap". For custom rules, complete `missing_facts` via `ga_decide` first, then compute.
- **The earlier "pending re-check" item has been re-verified and closed**: the first fact-completion attempt returned `unsupported/out_of_scope` because the fact shape was wrong (`legal_trajectory` must be a boolean), not a tool defect; after the fix the same call returned `status=complete` (see Step 3). Tool behavior is consistent: missing facts → honest gap list; complete facts → options, computation, evidence, and boundaries.
- The tool's value is "handing over the tables and formulas verbatim + honestly marking gaps", not deciding for you; whether the target score is reasonable still belongs to the designer.