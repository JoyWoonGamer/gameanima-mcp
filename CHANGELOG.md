# Changelog

> Language: **English** (current) · [简体中文](CHANGELOG.zh.md)

User-visible changes to the GameAnima MCP public access kit, in reverse chronological order.

> For news about the service itself — new knowledge-base content and features going live — see the [GameAnima site updates](https://gameanima.com/public/en/docs.html#changelog). This file covers changes to the kit in this repository only.

## 2027-01-02

- **Godot Design Assistant addon → v0.2 (four areas).** The panel now has four tabs: Ask (`ga_recall`),
  Plan (`ga_plan_check`), **Decide** (`ga_decide` — structured candidates/recomputation/evidence, with an
  optional facts field and a clear "still need these facts" list), and **Roles & SOP** (`ga_role` /
  `ga_sop`). Still pure GDScript, direct remote MCP, no companion server. Verified headless on Godot 4.7.2
  across all paths (recall zh/en, plan, decide complete + missing-facts, role, SOP list + single).
- **New: Godot Design Assistant addon (v0.1, pre-release)** under [`godot/`](godot/README.md). An in-editor panel
  (Godot 4.3+) that talks directly to the remote MCP endpoint over plain HTTPS — no companion server, pure
  GDScript. First two areas: ask a design question (`ga_recall`) and check the plan ledger (`ga_plan_check`).
  English/Chinese UI, content language follows the UI. Verified end-to-end with Godot headless against the live
  endpoint. This is a design-decision assistant, not editor automation. MIT-licensed addon; server/knowledge
  base remain closed.

## 2026-12-29

- Added an optional local project-profile hook (`hooks/profile-bootstrap.mjs`): the first time you open a session in a git repo it creates `.gameanima/` (profile + decision log) so your agent asks GameAnima with your project context in mind. Stays local — never uploaded, never enters git — can be disabled per repo. See [hooks/README.md](hooks/README.md).

## 2026-12-28

- **English-first repository experience**: translated top-level `CONTRIBUTING.md`, `SECURITY.md`, `CHANGELOG.md`, and issue templates to English (Chinese originals moved to `*.zh.md`); renamed `skills/en/安装说明.md` to `skills/en/install.md`.
- **Fixed English README links & wording**: pointed all client-setup, security, and official docs links in `README.md` to their English pages; removed outdated pre-launch/draft wording across all three READMEs; cleaned simplified-Chinese brand leaks in Traditional Chinese docs and inline Chinese comments in `skills/en/SKILL.md`.
- **Fixed placeholder links in skill manuals**: replaced relative placeholder links with code-formatted placeholders so they no longer render as 404 links on GitHub.
- **Community health files**: added `CODE_OF_CONDUCT.md`, `.github/PULL_REQUEST_TEMPLATE.md`, and `.github/ISSUE_TEMPLATE/config.yml`; replaced the raw-JSON Registry badge link with a human-readable docs link.
- **English-first storefront**: updated repository About description, website link (`/public/en/docs.html`), topics (`gamedev`, `mcp-server`), and social preview cover image (1280×640).
- **Trilingual README brand tagline**: updated titles in English, Simplified Chinese, and Traditional Chinese to carry the latest GameAnima tagline.

## 2026-12-22

- Updated trilingual tool references (`docs/*/tools.md`) with three additional available tools: `ga_sop`, `ga_producer` (VIP), and `ga_corpus` (VIP).
- Refreshed source counts in Demo 4 (source verification).

## 2026-12-14

- Updated trilingual skill packages (`skills/`): clarified full-sentence retrieval guidance, added the `monetization_designer` role row, introduced the optional local `.gameanima/` project profile setup via `ga_plan_setup`, and documented the `_meta.gaHostVersion` header convention.
- Rebuilt `skills/gameanima-query.zip` to match the updated manual.

## 2026-12-11

- Streamlined documentation wording across setup guides, FAQ, knowledge-base overview, and demos to focus strictly on user-facing endpoints, setup steps, and outputs.

## 2026-12-10

- Refreshed all five real call demos and synchronized README headers across English, Simplified Chinese, and Traditional Chinese.

## 2026-12-07

- Added full trilingual documentation structure (English, Simplified Chinese, Traditional Chinese), first-screen demo prompts, GitHub alert callouts, and one-line CLI setup commands for Codex, Claude Code, and opencode.

## 2026-12-06

- Added the `gameanima-query` agent skill package (`skills/`) and cross-client installation guides.
- Added the "What 'verifiable' means in practice" section to README and FAQ.

## 2026-12-05

- Initial public release of the GameAnima MCP access kit: tool reference, knowledge-base overview, five real demos, static architecture SVGs, per-client configs, and official docs links.
