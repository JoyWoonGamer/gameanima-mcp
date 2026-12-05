# Demo 3 · System-rule trade-off: should premium currency be earnable in gameplay, or sold only?

> **Demo prompt** (original public prompt, not a real user case). Real production call log — verified 2026-12-05 against service version `0.1.1916` (read live from `ga_ping`). Host: Hermes (personal-key access). Chinese original: [03-system-tradeoff.md](../03-system-tradeoff.md).

## The user asked

> "In my simulation/management game, should the premium currency be earnable for free through gameplay, or sold only? How do I weigh the two acquisition policies?"

## Actual call and return (verbatim excerpt)

**`ga_decide`** (recipe = `resource_policy_tradeoff`) — the tool does not invent; it honestly lists which observations are **missing** for this decision:

```json
{"ok": true, "status": "insufficient", "reason": "missing_facts",
 "missing_facts": ["food", "survivors", "minutes", "heat", "stress",
                   "hope", "discontent", "policy", "route_verified"],
 "recipe": "resource_policy_tradeoff", "role": "system_designer"}
```

## What the user gets

A **pre-decision observation checklist**: exactly which facts this trade-off recipe needs (resource stockpiles, population, time scale, sentiment indicators, policy options, route verification) before it can produce structured options and computations. The user fills in the data instead of receiving a guessed "we suggest a dual-track system".

## Boundaries (stated honestly)

- `missing_facts` is the **input requirement of that recipe**, not a final answer; only after the facts are complete does the tool produce the four-piece set: options, computation, evidence, and limitations.
- The tool states "never invent missing observations" — it lists exactly what is missing. That is the core behavior this demo shows: **an honest gap notice is more useful than a cheap conclusion**.
- The policy choice itself (what share is free-earnable, where the paid points sit) still belongs to humans; the tool provides structure and evidence, not a stance.