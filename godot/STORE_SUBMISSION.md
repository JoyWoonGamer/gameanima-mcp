# Godot Asset Store — 上架填写清单（v0.2）

> 这份是给**手动上架**时照着填的清单。需要账号的操作只能你本人做；其余材料都已备好。

## 0. 先决（你本人）

- 登录 <https://store.godotengine.org>（用 Godot 共享账号）。
- 首次需要**注册成为 Publisher（发布者）**：填发布者名、联系方式。审核通常很快。
- 确认你有一个可用的 Godot 账号（与 store 同一套）。

## 1. 新建 Asset（点 "Upload Asset"）

### Basic info

| 字段 | 填什么 |
|---|---|
| **Asset Name** | `GameAnima Design Assistant` |
| **Asset Type** | `Addon`（插件） |
| **License** | `MIT`（本插件目录是 MIT；服务端与知识库仍闭源，描述里已写明） |
| **Summary**（一句话） | `In-editor design assistant: query GameAnima's game-design knowledge base over remote MCP (pure GDScript, no companion server).` |
| **Category / Tags** | 建议 tags：`game-design`, `design`, `assistant`, `mcp`, `knowledge-base`, `ai`, `decision`, `sop` |
| **Repository / Source link** | `https://github.com/JoyWoonGamer/gameanima-mcp/tree/main/godot` |
| **Icon link**（若要求直链） | `https://raw.githubusercontent.com/JoyWoonGamer/gameanima-mcp/main/godot/screenshots/thumbnail.webp` |
| **Min Godot version** | `4.3`（已在 4.7.2 实测） |

### Detailed description（英文，可直接粘）

```
GameAnima Design Assistant is a design-decision panel that lives inside the Godot editor. It answers
"should we build this, why, and what should the numbers be?" — grounded, sourced game-design guidance —
without leaving the editor.

It talks directly to GameAnima's remote MCP endpoint (https://gameanima.com/mcp) over plain HTTPS:
no companion server, no local port, pure GDScript.

Four tabs:
- Ask — pull sourced design entries for a question (ga_recall)
- Plan — check whether a module has a plan and what parameters were fixed (ga_plan_check)
- Decide — structured decision: candidates, recomputation, evidence and boundaries (ga_decide);
  you can pass known facts and it will tell you exactly which facts are still missing
- Roles & SOP — fetch a role's duties & workflow, browse the SOP list and read any SOP (ga_role / ga_sop)

Interface is available in English and Chinese; content language follows the interface.

You need a GameAnima API key (get one at https://gameanima.com). The key is stored in the editor's
EditorSettings — never written into project.godot and never committed to git.

Scope note: this is a design-decision assistant, NOT an editor-automation plugin — it does not create
nodes, edit scenes, or run your game.

The addon folder is MIT-licensed; the GameAnima server, knowledge base and trademarks remain closed and
are governed by GameAnima's terms of service.
```

### AI disclosure（必须填，如实）

- 这个插件用了 AI 辅助编写（AI-assisted code generation）。在 AI usage 字段**如实勾选/说明**。

## 2. Media

| 项 | 文件 |
|---|---|
| **Thumbnail（16:9，≤600KB）** | `godot/screenshots/thumbnail.webp`（1920×1080） |
| **Screenshots** | `godot/screenshots/01-ask.png`、`02-plan.png`、`03-decide.png`、`04-role.png` |

## 3. Versions（上传发布包）

- 上传 zip：`H:/AgentsTemp/godot-store/gameanima-design-assistant-0.2.0.zip`
  （解压到项目根即得 `addons/gameanima/…`；含 plugin.cfg/plugin.gd/dock.gd/mcp_client.gd/README/LICENSE）
- **Version name**：`0.2.0`
- **Godot version**：`4.3` – `4.7`（或选当前商店支持的区间）
- **Changelog（英文）**：

```
v0.2.0 — Four tabs: Ask (ga_recall), Plan (ga_plan_check), Decide (ga_decide, with facts + missing-facts
hint), Roles & SOP (ga_role / ga_sop). English/Chinese UI. Pure GDScript, direct remote MCP, no companion
server.
```

## 4. 提交后

- 提交进入审核队列；被拒会说明原因，可改后重提。
- 审核通过后，把商店链接回填到本仓 README（`godot/README.md` 顶部）。

## 5. 我在旁边能做的（需要时喊）

- 审核反馈要求改文案/改代码 → 我改、重打 zip。
- 要补截图（不同 tab、中/英文）→ 我重新出图。
- 链接或字段不确定 → 一起核对。
