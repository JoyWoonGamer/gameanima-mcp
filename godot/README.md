# GameAnima Design Assistant — Godot addon

An in-editor **design assistant** panel for Godot 4.x. Ask design questions and check plan-ledger entries
without leaving the editor. It talks **directly** to GameAnima's remote MCP endpoint
(`https://gameanima.com/mcp`) over plain HTTPS — **no companion server, no local port, pure GDScript.**

> Scope: this is a *design-decision* assistant (should we build it, why, what should the numbers be?).
> It is **not** an editor-automation plugin — it does not create nodes, edit scenes, or run your game.

Interface text is available in **English and Chinese**; content language follows the interface language
(the knowledge base is served in `en` / `zh-CN` / `zh-Hant-TW`).

## What it does (v0.2 — four areas)

The panel has four tabs:

| Tab | Tool | Purpose |
|---|---|---|
| Ask | `ga_recall` (via `ga_route`) | Pull sourced design entries and decision notes |
| Plan | `ga_plan_check` | Check whether a module has a plan and what parameters were fixed |
| Decide | `ga_decide` | Structured decision: candidates, recomputation, evidence, boundaries. Optionally pass facts (`target_score=1000; turns=8; legal_trajectory=true`); if info is missing it lists exactly which facts are still needed |
| Roles & SOP | `ga_role` / `ga_sop` | Fetch a role's duties & workflow, browse the SOP list and read any SOP |

Deep knowledge-base access is tied to your account tier; the panel works for basic queries with your key.

## Requirements

- **Godot 4.3+** (developed and verified on **4.7.2**).
- A **GameAnima API key**. Get one at <https://gameanima.com> (an account is required; deep knowledge-base
  access is tied to your account tier — the free panel still works for basic queries with your key).

## Install

1. Copy the `addons/gameanima/` folder into your project's `addons/` directory, so you have
   `res://addons/gameanima/plugin.cfg`.
2. Open **Project → Project Settings → Plugins** and enable **GameAnima 设计助手**.
3. A **GameAnima** dock appears (bottom-right by default). Paste your API key into the **API key** field and
   click **Save**. The key is stored in the editor's `EditorSettings` — **never** written into `project.godot`
   and **never** committed to git.

## Use

- **Ask**: type a design question (e.g. *"How do I build layered rain with ground reflections?"*) and press **Ask**.
- **Plan ledger**: type a module/topic name and press **Check plan**.
- Switch the interface language with the dropdown; queries then request content in that language.

## Privacy

- The panel only makes outbound HTTPS requests to `gameanima.com`. It does **not** read your project files,
  does not upload assets, and does not open any local port.
- The API key lives in local `EditorSettings` only. Clear it any time with **Clear**.

## Configuration notes

- **Headless / CI**: with no editor UI, the key falls back to the `GAMEANIMA_API_KEY` environment variable
  (used by the bundled headless end-to-end check below).
- **Rate limiting**: the server returns a `next_call_after_ms` hint on throttling; the panel disables prompts
  within that window rather than hammering the endpoint.

## Headless verification (how this addon was tested)

The addon was verified end-to-end with Godot headless against the live endpoint: a real `ga_recall` returns
real sourced entries (e.g. `two-dimensional-rain-effects`) in both `zh-CN` and `en`, and `ga_plan_check`
returns `found=true` for a registered plan. See the commit history for the exact checks run.

## License

MIT — see [LICENSE](LICENSE). This license covers **only this Godot addon directory**. The GameAnima server,
knowledge base, and trademarks are **not** open-sourced and are governed by GameAnima's terms of service.

## Links

- Main access kit / clients: [../README.md](../README.md)
- Service & docs: <https://gameanima.com>
