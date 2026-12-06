# CHANGELOG

面向用户的接入变化；不复制内部施工日志。

## 0.1.4（2026-12-06，「可验证」行为契约）

- 中英 README 新增「「可验证」具体指什么」节：四条可观察行为（结论带出处／数值可复算／缺证据实停／决定权在人），逐条锚定对应真实演示，不新增未经验证的承诺。
- [docs/faq.md](docs/faq.md) 增「怎么验证回答靠不靠谱」条目，指向三个可人工复核的演示。

## 0.1.3（2026-12-06，专家技能包公开）

- 新增 [skills/](skills/) 目录：`SKILL.md` 与 `gameanima-query.zip` 两份内容一致的技能包，供别人下载后装到自己的客户端。技能只教取证方法，数据仍走 MCP，账号与密钥自备。
- 新增 [skills/安装说明.md](skills/安装说明.md)：豆包／Codex／WorkBuddy／Qoder 等端的装法与验证方式；验证状态照实标注，未验的端不挂徽章。
- 中英 README 文档导航增技能包入口。

## 0.1.2（2026-12-05，内容填补第一批）

- 新增工具参考 [docs/tools.md](docs/tools.md)：20 个 `ga_*` 工具按「检索与引用／决策与计算／方案台账／反馈与评价／连接与自检」五类速览；不复制 schema，参数以客户端内实际发现为准。
- 中英 README 各增「它怎么工作」mermaid 流程图与工具参考入口。
- 新增演示 4 [来源自验](examples/demos/04-source-verification.md)：真实调用记录（`ga_sources`／`ga_read`／`ga_cite` 三步证据链），演示「谁写的、硬不硬、引文在哪」如何人工复核。
- 新增演示 5 [方法卡与图谱邻居](examples/demos/05-method-cards-and-graph.md)：真实调用记录（`ga_design` 机制卡五段结构＋`ga_neighbors` 图谱真实连边 8 条），并如实保留信号「未判定」读数。
- 新增 [docs/knowledge-base.md](docs/knowledge-base.md)：知识库规模快照（双池各 1187 条）、模块构成前 10、证据分级 A–E 五档与检索原理；中英 README 增「文档导航」表串起全部文档。
- 「它怎么工作」流程图由 mermaid 改为静态矢量图 [assets/how-it-works.svg](assets/how-it-works.svg)（1180×190／2.5KB）：实测部分浏览器翻译扩展会改写 mermaid 源码导致渲染失败，静态图不受影响。
- [docs/clients/README.md](docs/clients/README.md) 补各客户端配置格式示例（Claude Code／Codex／Cursor／VS Code／opencode 等，均不含凭据，标注以官方文档为准）。

## 0.1.1（2026-12-05，版本复验与仓库装潢）

- 三份演示对生产 `0.1.1916`（`ga_ping` 现读）重跑复验，版本引用全部更新；演示 1 的检索结果按复验后的真实 top-5 如实重写。
- 仓库装潢：About 简介与官网链接、topics 标签、社交预览图（`assets/social-preview.png`，1280×640）已设置。
- 官方接入文档入口与官网首页对齐：[gameanima.com/public/docs.html](https://gameanima.com/public/docs.html)（与首页「接入 MCP」按钮同目标）。
- 客户端验证表：Hermes 行复验（2026-12-05，版本 `0.1.1916`、20 工具、`vectors_stale=0`）。

## 0.1.0（2026-12-05，首次公开）

- 仓库已在 GitHub 公开：https://github.com/JoyWoonGamer/gameanima-mcp（公共仓；首笔提交 `634ed0a`，17 个文件已回读远端核验齐全）。
- 英文 README 审校完成（老板授权由 AI 审：Gemini 逐条过＋Hermes 复核落实），摘除草稿标记；三份真实演示经老板确认全公开。
- Registry 登记与公开获客未获授权，未做。

## 0.1.0-prep（2026-12-05，备料，未公开）

- 完成公开接入包备料：README 中文正本＋英文审校草稿、有限接入资料许可草稿、客户端验证表与分客户端配置示例、三类真实演示记录（生产调用，验证时点 2026-12-05）、安全与隐私说明、漏洞私报与安全反馈说明、Issue 模板三件。
- 仓库尚未在 GitHub 公开；建仓、上传与 push 待单独授权，届时本文件补「首次公开」条目并回读仓库核验。
- 端点真源：`https://gameanima.com/mcp`（OAuth 发现文档与 `/mcp` 端点已实测在场：发现文档 200、无凭据访问 `/mcp` 返回 401 `login_required`）。