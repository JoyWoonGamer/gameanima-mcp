# 游戏魂 MCP · GameAnima MCP

![version](https://img.shields.io/badge/version-0.1.1916-blue)

> AI助力游戏制作时代，最缺的是什么？是策划案。

**游戏魂（GameAnima）是可验证的游戏设计决策层：有出处的诊断、可复算的方案、自检判据。**

![游戏魂知识图谱视图：设计条目互联成网，中心条目辐射导航](assets/knowledge-graph.webp)

本仓库提供官方接入材料；服务端与知识资产不在本仓库公开，不提供自部署。

English: [README.en.md](README.en.md)

## 它能做什么

把你自己的 MCP 客户端（Claude Code、Codex、Cursor、VS Code／Copilot、Hermes、opencode、Qoder、WorkBuddy 等）连到游戏魂远程服务，让 agent 在工作时获得有出处的游戏设计帮助：

| 能力 | 说明 |
|---|---|
| 诊断与候选方案 | 症状类问题先给诊断路径与候选方案；缺关键事实时如实列出缺口，不拍脑袋 |
| 数值依据与复算 | 公式卡带变量表、适用场景与边界，数值可复算 |
| 设计方法与来源 | 检索结果带条目路径、公开页面链接与证据等级 |
| 适用范围与自检 | 每类回答附适用条件与失败边界；仍由人拍板的部分明确标出 |

## 「可验证」具体指什么

「可验证」不是一个形容词，而是一组可观察的行为。下面四条各自对应一个真实调用记录，可逐条核对：

| 行为 | 具体含义 | 在哪核对 |
|---|---|---|
| 结论带出处 | 检索结果带条目路径、证据等级（A–E）、公开页面链接与原句摘录；引用清单只收本轮实际用到的条目 | [演示 4](examples/demos/04-source-verification.md) |
| 数值可复算 | 公式卡带变量表、单位与适用边界；缺关键事实时先列缺口，不硬给数 | [演示 2](examples/demos/02-numeric-recalc.md) |
| 缺证据实停 | 观测不足时返回缺失清单而不是编造答案；截断与未判定信号如实标注 | [演示 3](examples/demos/03-system-tradeoff.md) · [演示 5](examples/demos/05-method-cards-and-graph.md) |
| 决定权在人 | 工具给结构、依据与边界；「改什么、选哪个」仍由人拍板，回答会标出哪些仍由人决定 | [演示 1](examples/demos/01-symptom-triage.md) |

## 它怎么工作

![它怎么工作：客户端 → gameanima.com/mcp → 20 个工具 → 知识池双检索 → 带出处的回答](assets/how-it-works.svg)

认证走 OAuth 浏览器授权或个人密钥（见下「快速接入」）。全部工具的分类速览见 [docs/tools.md](docs/tools.md)；参数与返回结构以客户端内实际发现的工具 schema 为准。

## 文档导航

| 文档 | 内容 |
|---|---|
| [docs/tools.md](docs/tools.md) | 20 个工具五类速览（检索与引用／决策与计算／方案台账／反馈与评价／连接与自检） |
| [docs/knowledge-base.md](docs/knowledge-base.md) | 知识库里有什么：规模快照、模块构成、证据分级、检索原理 |
| [docs/faq.md](docs/faq.md) | 常见问题：账户与权限、接入与工具、服务边界、反馈 |
| [docs/clients/README.md](docs/clients/README.md) | 分客户端配置示例与验证状态表 |
| [skills/安装说明.md](skills/安装说明.md) | 专家技能包：下载 ZIP，装到豆包／Codex／Qoder 等客户端 |
| [docs/security-and-privacy.md](docs/security-and-privacy.md) | 数据流向、权限与隐私边界 |
| [examples/demos/](examples/demos/) | 五个真实生产调用演示 |
| [CONTRIBUTING.md](CONTRIBUTING.md) · [CHANGELOG.md](CHANGELOG.md) · [SECURITY.md](SECURITY.md) | 贡献、变更记录、漏洞报告 |

## 真实示例

以下五个演示均为真实生产调用记录（验证时点 2026-12-05，服务版本 `0.1.1916`，取自 `ga_ping` 现读），不是截图、不是编造对话：

1. [症状分诊：放置类游戏第二天留存下降](examples/demos/01-symptom-triage.md)——先诊断什么、查哪些有出处的条目
2. [数值复算：8 发只中 560 分、目标 1000 分](examples/demos/02-numeric-recalc.md)——公式卡与变量表，以及事实不足时的诚实边界
3. [系统规则权衡：付费货币免费获取还是只卖](examples/demos/03-system-tradeoff.md)——工具列出缺失事实、拒绝编造
4. [来源自验：这个说法谁写的、硬不硬、引文在哪](examples/demos/04-source-verification.md)——证据链三步：作者年份、证据等级、公开 URL 与原句摘录
5. [方法卡与图谱邻居：一个机制怎么牵出一张网](examples/demos/05-method-cards-and-graph.md)——机制卡五段结构＋知识图谱真实连边（类型／强度／来源）

演示题均为原创公开题面，明确标注「演示题」，不包装为真实用户案例。

## 快速接入

官方接入文档（与官网首页「接入 MCP」按钮同一入口）：[gameanima.com/public/docs.html](https://gameanima.com/public/docs.html)

前提：拥有游戏魂账户，并确认账户具有 MCP 访问权限（不承诺任一注册账户立刻可用）。

1. 在客户端添加远程地址：`https://gameanima.com/mcp`
2. 认证：优先 OAuth 浏览器授权（支持 PKCE，作用域 `mcp:access`）；不支持 OAuth 的客户端可用个人密钥——在官网账户页自行生成、仅展示一次，以 `Authorization: Bearer <个人密钥>` 请求头使用，**不要把密钥放进查询字符串或 issue**
3. 自检：让 agent 调用 `ga_ping`，返回连接状态、服务版本、工具数与向量池状态
4. 分客户端配置示例与验证状态：[docs/clients/](docs/clients/README.md)

「支持」状态以[客户端验证表](docs/clients/README.md)为准：只有实际跑通的宿主才标已验证；未跑的一律保留「待验证」，不提前挂支持徽章。

## 数据与权限

- 查询内容会发送给游戏魂服务器；返回结果可能继续发送给你选择的模型厂商；不是纯本地处理。详见[安全与隐私](docs/security-and-privacy.md)。
- 内容可读性由账户权限控制；收到 403 表示连接已成功、但当前账户不能读取这部分内容。
- 不要求通过任何反馈渠道上传完整策划案或私有 GDD；只提交回答必需的约束。

## 反馈与安全

- 接入问题、内容来源问题、能力建议：走本仓库 Issues（仓库公开后启用；**不要**附密钥、账户邮件、内部路径、数据库内容或完整会话）。
- 漏洞报告：见 [SECURITY.md](SECURITY.md)。不通过公开 issue 收漏洞。

## 许可与服务条款

- 本仓库材料许可：见 [LICENSE](LICENSE)（有限接入资料许可；草稿，正式条款发布前由权利主体确认主体与范围）。不授予游戏魂服务端、知识库内容或商标的授权。
- 服务条款、额度与账户政策以官网条款为准。本仓库不承诺「无限免费」「已支持所有客户端」「官方目录认证安全」等未经验证的说法。