# 游戏魂 MCP · GameAnima MCP

![GameAnima MCP](https://img.shields.io/badge/MCP-server-blue) ![license](https://img.shields.io/badge/license-limited--access-orange) ![protocol](https://img.shields.io/badge/protocol-MCP-blueviolet) ![docs](https://img.shields.io/badge/docs-中文%20%7C%20EN-green) [![MCP Registry](https://img.shields.io/badge/MCP%20Registry-active-brightgreen)](https://registry.modelcontextprotocol.io/v0/servers/com.gameanima%2Fmcp/versions/0.1.2051)

> AI助力游戏制作时代，最缺的是什么？是策划案。

**游戏魂（GameAnima）是可验证的游戏设计决策层：有出处的诊断、可复算的方案、自检判据。**

MCP（Model Context Protocol）是让 AI 客户端标准化接入外部工具与知识的开放协议；本仓库是游戏魂的官方接入说明——服务端与知识资产不在此公开。

> [!NOTE]
> 给谁用：游戏策划、制作人，以及需要游戏设计依据的 AI agent。每条结论都带条目出处、证据等级和可核对的原文，不靠"我觉得"；数值可复算，仍由人拍板的部分会明确标出。
> 支持任何能吃远程 MCP（HTTP）的客户端；Claude Code、Codex、opencode、Qoder、WorkBuddy、Hermes 有现成配法，见[客户端接入说明](docs/clients/README.md)。

![游戏魂知识图谱视图：设计条目互联成网，中心条目辐射导航](assets/knowledge-graph.webp)

> [!IMPORTANT]
> 本仓库提供官方接入材料；服务端与知识资产不在本仓库公开，不提供自部署。

🌐 语言 / Language：**简体中文**（当前）· [English](README.md) · [繁體中文](README.zh-TW.md)

## 目录

- [试试这样问](#试试这样问)
- [它能做什么](#它能做什么)
- [「可验证」具体指什么](#可验证具体指什么)
- [它怎么工作](#它怎么工作)
- [文档导航](#文档导航)
- [真实示例](#真实示例)
- [快速接入](#快速接入)
- [数据与权限](#数据与权限)
- [反馈与安全](#反馈与安全)
- [许可与服务条款](#许可与服务条款)

## 试试这样问

下面三个问题都可以直接复制去问，每条都对应一份真实生产调用记录，点进去可逐条核对：

- 「放置类游戏第二天留存下降，先诊断什么？」→ [演示 1 · 症状分诊](examples/demos/01-symptom-triage.md)
- 「计分玩法里 8 发只中 560 分、目标是 1000 分，这个数值目标可达吗？该怎么调？」→ [演示 2 · 数值复算](examples/demos/02-numeric-recalc.md)
- 「付费货币应该允许 gameplay 免费获取还是只卖？两种获取政策的权衡怎么定？」→ [演示 3 · 系统规则权衡](examples/demos/03-system-tradeoff.md)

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

![它怎么工作：客户端 → gameanima.com/mcp → 工具集 → 知识池双检索 → 带出处的回答](assets/how-it-works.svg)

### 三层能力架构

```mermaid
flowchart TB
  subgraph F["前端层 · 触达与决策通道"]
    direction LR
    F1["知识图谱<br/>在线浏览 · 3D 大脑 · 公开文档"]
    F2["MCP 服务<br/>24 个工具（检索 / 数值 / 方案）"]
    F3["技能注入<br/>查库手册 · 判据唯一源"]
    F4["专家包<br/>三条铁律 · 现查不带副本"]
    F5["用户画像<br/>本地设计记录 .gameanima/（不出本机）"]
    F4 -->|直连调用| F2
    F4 -->|读写| F5
    F4 -.->|判据指向| F3
    F3 -.->|调用顺序| F2
  end
  subgraph I["索引层 · 导航与关联"]
    IDX["全库索引与 4 轴立项定位（品类 / 题材 / 画风 / 类型）"]
  end
  subgraph K["信息层 · 受控资产底座"]
    direction LR
    K1["设计库<br/>8 大门类：方法、公式、案例、取舍"]
    K2["剧情语料<br/>11 个题材的对白素材"]
  end
  K --> I --> F
```

认证优先走 OAuth 浏览器授权，不支持 OAuth 的客户端可用个人密钥作为备用（见下「快速接入」）。全部工具的分类速览见 [docs/tools.md](docs/tools.md)；参数与返回结构以客户端内实际发现的工具 schema 为準。

## 文档导航

| 文档 | 内容 |
|---|---|
| [docs/tools.md](docs/tools.md) | 工具五类速览（检索与引用／决策与计算／设计决策记录／反馈与评价／连接与自检） |
| [docs/knowledge-base.md](docs/knowledge-base.md) | 知识库里有什么：规模快照、模块构成、证据分级、检索原理 |
| [docs/faq.md](docs/faq.md) | 常见问题：账户与权限、接入与工具、服务边界、反馈 |
| [docs/clients/README.md](docs/clients/README.md) | 分客户端配置示例与验证状态表 |
| [skills/安装说明.md](skills/安装说明.md) | 专家技能包：下载 ZIP，装到豆包／Codex／Qoder 等客户端 |
| [docs/security-and-privacy.md](docs/security-and-privacy.md) | 数据流向、权限与隐私边界 |
| [examples/demos/](examples/demos/) | 五个真实生产调用演示 |
| [CONTRIBUTING.md](CONTRIBUTING.md) · [CHANGELOG.md](CHANGELOG.md) · [SECURITY.md](SECURITY.md) | 贡献、变更记录、漏洞报告 |

## 真实示例

以下五个演示均为真实生产调用记录（复验于 2026-12-10），不是截图、不是编造对话：

1. [症状分诊：放置类游戏第二天留存下降](examples/demos/01-symptom-triage.md)——先诊断什么、查哪些有出处的条目
2. [数值复算：8 发只中 560 分、目标 1000 分](examples/demos/02-numeric-recalc.md)——公式卡与变量表，以及事实不足时的诚实边界
3. [系统规则权衡：付费货币免费获取还是只卖](examples/demos/03-system-tradeoff.md)——工具列出缺失事实、拒绝编造
4. [来源自验：这个说法谁写的、硬不硬、引文在哪](examples/demos/04-source-verification.md)——证据链三步：作者年份、证据等级、公开 URL 与原句摘录
5. [方法卡与图谱邻居：一个机制怎么牵出一张网](examples/demos/05-method-cards-and-graph.md)——机制卡五段结构＋知识图谱真实连边（类型／强度／来源）

演示题均为原创公开题面，明确标注「演示题」，不包装为真实用户案例。

## 快速接入

### 30 秒一句话接入（不用手改 JSON）

直接把下面这句话发给你的 AI 客户端（Claude Code / Cursor / Windsurf / Codex / Qoder 等），让它自动写好配置并引导你完成 **OAuth 登录授权**：

> 帮我接入游戏魂 MCP（`https://gameanima.com/mcp`），按你的客户端格式写入配置，引导我完成 OAuth 登录授权，并验证连接。

- **12 类高频场景提示词与工具对照**（写新游戏草案 / 查数值平衡 / 写系统方案 / 写对白台词等）：[gameanima.com/public/usage.html](https://gameanima.com/public/usage.html)
- **官方接入文档**（与官网首页「接入 MCP」按钮同一入口）：[gameanima.com/public/docs.html](https://gameanima.com/public/docs.html)

> [!NOTE]
> 前提：拥有游戏魂账户，并确认账户具有 MCP 访问权限（不承诺任一注册账户立刻可用）。

1. 在客户端添加远程地址：`https://gameanima.com/mcp`
2. 认证：优先 OAuth 浏览器授权（支持 PKCE，作用域 `mcp:access`）；不支持 OAuth 的客户端可用个人密钥——在官网账户页自行生成、仅展示一次，以 `Authorization: Bearer <个人密钥>` 请求头使用，**不要把密钥放进查询字符串或 issue**
3. 自检：让 agent 调用 `ga_ping`，确认连接状态与可用工具清单
4. 分客户端配置示例：[客户端接入](docs/clients/README.md)

一键安装（添加配置后仍需登录授权；各宿主可用情况见下）：

**Codex**——先把个人密钥写入环境变量 `GAMEANIMA_KEY`：

```bash
codex mcp add gameanima --url https://gameanima.com/mcp --bearer-token-env-var GAMEANIMA_KEY
```

用配置文件接入的客户端：**Qoder／千问办公**、**WorkBuddy**、**Hermes**——按 [客户端接入](docs/clients/README.md) 的配置示例填远程地址与密钥。

需自备账号或模型才能出结果：**Claude Code**（用你自己的 Claude 账号登录）、**opencode**（取决于你选的模型）：

```bash
claude mcp add --transport http -s user gameanima https://gameanima.com/mcp -H "Authorization: Bearer ***"
opencode mcp add gameanima --url https://gameanima.com/mcp --header "Authorization=Bearer <你的个人密钥>"
```

「支持」状态以[客户端接入说明](docs/clients/README.md)为准：表里列出的客户端可用；其余客户端按通用配置接远程 MCP 即可。

## 数据与权限

- 查询内容会发送给游戏魂服务器；返回结果可能继续发送给你选择的模型厂商；不是纯本地处理。详见[安全与隐私](docs/security-and-privacy.md)。
- 内容可读性由账户权限控制；收到 403 表示连接已成功、但当前账户不能读取这部分内容。
- 不要求通过任何反馈渠道上传完整策划案或私有 GDD；只提交回答必需的约束。

## 反馈与安全

- 如果这套接入套件与设计决策层对你的游戏策划或 AI 工作流有帮助，欢迎在右上角点一颗 **Star** ⭐️ 支持持续更新。
- 接入问题、内容来源问题、能力建议：走本仓库 Issues（仓库公开后启用；**不要**附密钥、账户邮件、内部路径、数据库内容或完整会话）。
- 漏洞报告：见 [SECURITY.md](SECURITY.md)。不通过公开 issue 收漏洞。

## 许可与服务条款

- 本仓库材料许可：见 [LICENSE](LICENSE)（有限接入资料许可；草稿，正式条款发布前由权利主体确认主体与范围）。不授予游戏魂服务端、知识库内容或商标的授权。
- 服务条款、额度与账户政策以官网条款为准。本仓库不承诺「无限免费」「已支持所有客户端」「官方目录认证安全」等未经验证的说法。