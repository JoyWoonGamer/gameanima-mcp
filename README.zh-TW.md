# 游戏魂 MCP · GameAnima MCP

![GameAnima MCP](https://img.shields.io/badge/MCP-server-blue) ![license](https://img.shields.io/badge/license-limited--access-orange) ![protocol](https://img.shields.io/badge/protocol-MCP-blueviolet) ![docs](https://img.shields.io/badge/docs-中文%20%7C%20EN-green) [![MCP Registry](https://img.shields.io/badge/MCP%20Registry-active-brightgreen)](https://registry.modelcontextprotocol.io/v0/servers/com.gameanima%2Fmcp/versions/0.1.2051)

> AI助力遊戲製作時代，最缺的是什麼？是企劃案。

**游戏魂（GameAnima）是可驗證的遊戲設計決策層：有出處的診斷、可復算的方案、自檢判據。**

MCP（Model Context Protocol）是讓 AI 用戶端標準化接入外部工具與知識的開放協議；本倉庫是游戏魂的官方接入說明——服務端與知識資產不在此公開。

> [!NOTE]
> 給誰用：遊戲企劃、製作人，以及需要遊戲設計依據的 AI agent。每條結論都帶條目出處、證據等級和可核對的原文，不靠"我覺得"；數值可復算，仍由人拍板的部分會明確標出。
> 支援任何能吃遠端 MCP（HTTP）的用戶端；Claude Code、Codex、opencode、Qoder、WorkBuddy、Hermes 有現成配法，見[用戶端接入說明](docs/zh-TW/clients/README.md)。

![游戏魂知識圖譜視圖：設計條目互聯成網，中心條目輻射導航](assets/knowledge-graph.webp)

> [!IMPORTANT]
> 本倉庫提供官方接入材料；服務端與知識資產不在本倉庫公開，不提供自部署。

🌐 語言 / Language：**繁體中文**（目前）· [English](README.md) · [简体中文](README.zh.md)

## 目錄

- [試試這樣問](#試試這樣問)
- [它能做什麼](#它能做什麼)
- [「可驗證」具體指什麼](#可驗證具體指什麼)
- [它怎麼工作](#它怎麼工作)
- [文檔導航](#文檔導航)
- [真實示例](#真實示例)
- [快速接入](#快速接入)
- [資料與權限](#資料與權限)
- [回饋與安全](#回饋與安全)
- [許可與服務條款](#許可與服務條款)

## 試試這樣問

下面三個問題都可以直接複製去問，每條都對應一份真實生產調用記錄，點進去可逐條核對：

- 「放置類遊戲第二天留存下降，先診斷什麼？」→ [演示 1 · 症狀分診](examples/demos/zh-TW/01-symptom-triage.md)
- 「計分玩法裡 8 發只中 560 分、目標是 1000 分，這個數值目標可達嗎？該怎麼調？」→ [演示 2 · 數值復算](examples/demos/zh-TW/02-numeric-recalc.md)
- 「付費貨幣應該允許 gameplay 免費獲取還是隻賣？兩種獲取政策的權衡怎麼定？」→ [演示 3 · 系統規則權衡](examples/demos/zh-TW/03-system-tradeoff.md)

## 它能做什麼

把你自己的 MCP 用戶端（Claude Code、Codex、Cursor、VS Code／Copilot、Hermes、opencode、Qoder、WorkBuddy 等）連到游戏魂遠程服務，讓 agent 在工作時獲得有出處的遊戲設計幫助：

| 能力 | 說明 |
|---|---|
| 診斷與候選方案 | 症狀類問題先給診斷路徑與候選方案；缺關鍵事實時如實列出缺口，不拍腦袋 |
| 數值依據與復算 | 公式卡帶變數表、適用場景與邊界，數值可復算 |
| 設計方法與來源 | 檢索結果帶條目路徑、公開頁面連結與證據等級 |
| 適用範圍與自檢 | 每類回答附適用條件與失敗邊界；仍由人拍板的部分明確標出 |

## 「可驗證」具體指什麼

「可驗證」不是一個形容詞，而是一組可觀察的行為。下面四條各自對應一個真實調用記錄，可逐條核對：

| 行為 | 具體含義 | 在哪核對 |
|---|---|---|
| 結論帶出處 | 檢索結果帶條目路徑、證據等級（A–E）、公開頁面連結與原句摘錄；引用清單隻收本輪實際用到的條目 | [演示 4](examples/demos/zh-TW/04-source-verification.md) |
| 數值可復算 | 公式卡帶變數表、單位與適用邊界；缺關鍵事實時先列缺口，不硬給數 | [演示 2](examples/demos/zh-TW/02-numeric-recalc.md) |
| 缺證據實停 | 觀測不足時返回缺失清單而不是編造答案；截斷與未判定信號如實標註 | [演示 3](examples/demos/zh-TW/03-system-tradeoff.md) · [演示 5](examples/demos/zh-TW/05-method-cards-and-graph.md) |
| 決定權在人 | 工具給結構、依據與邊界；「改什麼、選哪個」仍由人拍板，回答會標出哪些仍由人決定 | [演示 1](examples/demos/zh-TW/01-symptom-triage.md) |

## 它怎麼工作

![它怎麼工作：用戶端 → gameanima.com/mcp → 工具集 → 知識池雙檢索 → 帶出處的回答](assets/how-it-works.zh-TW.svg)

### 三層能力架構

```mermaid
flowchart TB
  subgraph F["前端層 · 觸達與決策通道"]
    direction LR
    F1["知識圖譜<br/>線上瀏覽 · 3D 大腦 · 公開文檔"]
    F2["MCP 服務<br/>24 個工具（檢索 / 數值 / 方案）"]
    F3["技能注入<br/>查庫手冊 · 判據唯一源"]
    F4["專家包<br/>三條鐵律 · 現查不帶副本"]
    F5["用戶畫像<br/>本地設計記錄 .gameanima/（不出本機）"]
    F4 -->|直連調用| F2
    F4 -->|讀寫| F5
    F4 -.->|判據指向| F3
    F3 -.->|調用順序| F2
  end
  subgraph I["索引層 · 導航與關聯"]
    IDX["全庫索引與 4 軸立項定位（品類 / 題材 / 畫風 / 類型）"]
  end
  subgraph K["資訊層 · 受控資產底座"]
    direction LR
    K1["設計庫<br/>8 大門類：方法、公式、案例、取捨"]
    K2["劇情語料<br/>11 個題材的對白素材"]
  end
  K --> I --> F
```

認證優先走 OAuth 瀏覽器授權，不支援 OAuth 的用戶端可用個人密鑰作為備用（見下「快速接入」）。全部工具的分類速覽見 [docs/tools.md](docs/zh-TW/tools.md)；參數與返回結構以用戶端內實際發現的工具 schema 為準。

## 文檔導航

| 文檔 | 內容 |
|---|---|
| [docs/tools.md](docs/zh-TW/tools.md) | 工具五類速覽（檢索與引用／決策與計算／設計決策記錄／回饋與評價／連接與自檢） |
| [docs/knowledge-base.md](docs/zh-TW/knowledge-base.md) | 知識庫裡有什麼：規模快照、模組構成、證據分級、檢索原理 |
| [docs/faq.md](docs/zh-TW/faq.md) | 常見問題：賬戶與權限、接入與工具、服務邊界、回饋 |
| [docs/clients/README.md](docs/zh-TW/clients/README.md) | 分用戶端設定示例與驗證狀態表 |
| [技能包安裝說明](skills/安装说明.zh-TW.md) | 專家技能包：下載 ZIP，裝到豆包／Codex／Qoder 等用戶端 |
| [安全與隱私](docs/zh-TW/security-and-privacy.md) | 數據流向、權限與隱私邊界 |
| [真實範例](examples/demos/zh-TW/) | 五個真實生產調用演示 |
| [貢獻指南](CONTRIBUTING.zh-TW.md) · [變更記錄](CHANGELOG.md) · [漏洞報告](SECURITY.zh-TW.md) | 貢獻、變更記錄、漏洞報告 |

## 真實示例

以下五個演示均為真實生產調用記錄（複驗於 2026-12-10），不是截圖、不是編造對話：

1. [症狀分診：放置類遊戲第二天留存下降](examples/demos/zh-TW/01-symptom-triage.md)——先診斷什麼、查哪些有出處的條目
2. [數值復算：8 發只中 560 分、目標 1000 分](examples/demos/zh-TW/02-numeric-recalc.md)——公式卡與變數表，以及事實不足時的誠實邊界
3. [系統規則權衡：付費貨幣免費獲取還是隻賣](examples/demos/zh-TW/03-system-tradeoff.md)——工具列出缺失事實、拒絕編造
4. [來源自驗：這個說法誰寫的、硬不硬、引文在哪](examples/demos/zh-TW/04-source-verification.md)——證據鏈三步：作者年份、證據等級、公開 URL 與原句摘錄
5. [方法卡與圖譜鄰居：一個機制怎麼牽出一張網](examples/demos/zh-TW/05-method-cards-and-graph.md)——機制卡五段結構＋知識圖譜真實連邊（類型／強度／來源）

演示題均為原創公開題面，明確標註「演示題」，不包裝為真實使用者案例。

## 快速接入

### 30 秒一句話接入（不用手改 JSON）

直接把下面這句話發給你的 AI 用戶端（Claude Code / Cursor / Windsurf / Codex / Qoder 等），讓它自動寫好設定並引導你完成 **OAuth 登入授權**：

> 幫我接入遊戲魂 MCP（`https://gameanima.com/mcp`），按你的用戶端格式寫入設定，引導我完成 OAuth 登入授權，並驗證連線。

- **12 類高頻場景提示詞與工具對照**（寫新遊戲草案 / 查數值平衡 / 寫系統方案 / 寫對白台詞等）：[gameanima.com/public/usage.html](https://gameanima.com/public/usage.html)
- **官方接入文檔**（與官網首頁「接入 MCP」按鈕同一入口）：[gameanima.com/public/docs.html](https://gameanima.com/public/docs.html)

> [!NOTE]
> 前提：擁有游戏魂賬戶，並確認賬戶具有 MCP 訪問權限（不承諾任一註冊賬戶立刻可用）。

1. 在用戶端新增遠程地址：`https://gameanima.com/mcp`
2. 認證：優先 OAuth 瀏覽器授權（支援 PKCE，作用域 `mcp:access`）；不支援 OAuth 的用戶端可用個人密鑰——在官網賬戶頁自行生成、僅展示一次，以 `Authorization: Bearer <个人密钥>` 請求頭使用，**不要把密鑰放進查詢字串或 issue**
3. 自檢：讓 agent 調用 `ga_ping`，確認連接狀態與可用工具清單
4. 分用戶端設定示例：[用戶端接入](docs/zh-TW/clients/README.md)

一鍵安裝（新增設定後仍需登錄授權；各宿主可用情況見下）：

**Codex**——先把個人密鑰寫入環境變數 `GAMEANIMA_KEY`：

```bash
codex mcp add gameanima --url https://gameanima.com/mcp --bearer-token-env-var GAMEANIMA_KEY
```

用設定檔案接入的用戶端：**Qoder／千問辦公**、**WorkBuddy**、**Hermes**——按 [用戶端接入](docs/zh-TW/clients/README.md) 的設定示例填遠程地址與密鑰。

需自備賬號或模型才能出結果：**Claude Code**（用你自己的 Claude 賬號登錄）、**opencode**（取決於你選的模型）：

```bash
claude mcp add --transport http -s user gameanima https://gameanima.com/mcp -H "Authorization: Bearer ***"
opencode mcp add gameanima --url https://gameanima.com/mcp --header "Authorization=Bearer <你的个人密钥>"
```

「支援」狀態以[用戶端接入說明](docs/zh-TW/clients/README.md)為準：表裡列出的用戶端可用；其餘用戶端按通用配置接遠端 MCP 即可。

## 資料與權限

- 查詢內容會發送給游戏魂伺服器；返回結果可能繼續發送給你選擇的模型廠商；不是純本地處理。詳見[安全與隱私](docs/zh-TW/security-and-privacy.md)。
- 內容可讀性由賬戶權限控制；收到 403 表示連接已成功、但當前賬戶不能讀取這部分內容。
- 不要求通過任何回饋通路上傳完整企劃案或私有 GDD；只提交回答必需的約束。

## 回饋與安全

- 如果這套接入套件與設計決策層對你的遊戲企劃或 AI 工作流有幫助，歡迎在右上角點一顆 **Star** ⭐️ 支持持續更新。
- 接入問題、內容來源問題、能力建議：走本倉庫 Issues（倉庫公開後啟用；**不要**附密鑰、賬戶郵件、內部路徑、資料庫內容或完整會話）。
- 漏洞報告：見 [SECURITY.md](SECURITY.zh-TW.md)。不通過公開 issue 收漏洞。

## 許可與服務條款

- 本倉庫材料許可：見 [LICENSE](LICENSE)（有限接入資料許可；草稿，正式條款發佈前由權利主體確認主體與範圍）。不授予游戏魂服務端、知識庫內容或商標的授權。
- 服務條款、額度與賬戶政策以官網條款為準。本倉庫不承諾「無限免費」「已支援所有用戶端」「官方目錄認證安全」等未經驗證的說法。