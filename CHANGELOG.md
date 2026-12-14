# CHANGELOG

本仓面向使用者的可见变化。按日期倒序，只写「你能看到什么变了」，不写内部推进过程。

## 2026-12-14

- 技能包三语同步到现版：检索手法一段改正——整句直接问即可（语义召回＋名称匹配），命中 0 时换一种说法再问一轮（不再需要拆词，也没有 `suggest` 字段可读）。
- 技能包角色表补「商业化策划」一行。
- 技能包新增「开工前置：本地画像」：首次在某仓使用时，可从 `ga_plan_setup` 取模板在本地建 `.gameanima/`，让后续决策带上项目上下文。文件全在本地、不上传；已有文件不覆盖；取不到模板就跳过。
- `gameanima-query.zip` 与 `SKILL.md` 重新保持一致。

## 2026-12-11

- 文档口径整理：接入说明、常见问题、知识库说明与演示记录只保留对使用有用的信息（端点、装法、返回什么），删去内部版本号与内部推进记录。端点与能力没有任何变化，已配好的客户端不受影响。
- 接入说明改为「各客户端怎么接 + 配置示例 + 一键命令」三段，状态列只说可用与否，不再逐台汇报测试经过。

## 2026-12-10

- 五份演示按当期生产调用重跑：演示 4 的来源条目按当期入库情况更新；演示 5 的卡序、信号读数与模块文档量按新读数重写，`ga_neighbors` 的路径形态按当期行为改写（短名不再解析，要用全路径）。
- 三语（中文／繁體中文／English）演示记录、README 头部说明同步。

## 2026-12-09

- 演示记录与知识库说明的规模表述按当期读数刷新。
- 三语文档结构对齐：英文补 docs 与 skills 各段，繁體中文按中文正本机械转换并校验结构。

## 2026-12-07

- 新增三语整套：README、docs、examples、skills 各有 English 与 繁體中文版本，语言行互链、导航表指向对应语言。
- README 首屏新增「试试这样问」：三条可直接复制的演示题面，逐条链到对应真实调用记录。
- 两条服务边界改用 GitHub 提示框：`[!IMPORTANT]` 服务端与知识资产不公开、不提供自部署；`[!NOTE]` 账户与 MCP 访问权限前提。
- 接入说明补 Codex、Claude Code 的一键安装命令，以及 opencode 的个人密钥写法；命令均不含密钥。

## 2026-12-06

- 新增技能包 [skills/](skills/)：`SKILL.md` 与 `gameanima-query.zip` 两份内容一致，下载后可装进支持 Agent Skills 的客户端。技能只教取证方法，数据仍走 MCP，账号与密钥自备。
- 新增 [skills/安装说明.md](skills/安装说明.md)：豆包工作、Codex、WorkBuddy、Qoder 等端的装法与自检方式。
- README 新增「「可验证」具体指什么」：四条可观察行为（结论带出处／数值可复算／缺证据实停／决定权在人），逐条锚定对应演示。
- [docs/faq.md](docs/faq.md) 新增「怎么验证回答靠不靠谱」，指向三个可人工复核的演示。

## 2026-12-05

- 仓库首次公开。
- 新增工具参考 [docs/tools.md](docs/tools.md)：`ga_*` 工具按「检索与引用／决策与计算／设计决策记录／反馈与评价／连接与自检」五类速览；不复制参数 schema，以客户端内实际发现为准。
- 新增 [docs/knowledge-base.md](docs/knowledge-base.md)：知识库构成、证据分级 A–E 五档与检索原理。
- 新增演示 4 [来源自验](examples/demos/04-source-verification.md) 与演示 5 [方法卡与图谱邻居](examples/demos/05-method-cards-and-graph.md)，均为真实调用记录。
- 「它怎么工作」流程图改为静态矢量图 [assets/how-it-works.svg](assets/how-it-works.svg)：部分浏览器翻译扩展会改写 mermaid 源码导致渲染失败，静态图不受影响。
- 接入说明补各客户端配置格式示例（Claude Code／Codex／Cursor／VS Code／opencode 等），均不含凭据。
- 仓库门面：About 简介与官网链接、topics 标签、社交预览图。
- 官方接入文档入口与官网首页对齐：[gameanima.com/public/docs.html](https://gameanima.com/public/docs.html)。
