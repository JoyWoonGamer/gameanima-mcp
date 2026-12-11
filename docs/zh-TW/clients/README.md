# 用戶端接入

任何支援遠端 MCP（HTTP／streamable HTTP）的用戶端都能接。端點只有一個：

`https://gameanima.com/mcp`

OAuth 發現文檔：`/.well-known/oauth-authorization-server`、`/.well-known/oauth-protected-resource`。個人密鑰方式走 `Authorization` 請求頭，不要放進查詢字串。

## 各用戶端怎麼接

下表列出常見用戶端的配法；其餘用戶端按下方「配置示例」填地址即可，格式以各用戶端官方文檔為準。

| 用戶端 | 認證 | 配置入口 | 狀態 |
|---|---|---|---|
| Claude Code | 個人密鑰 | `claude mcp add` 或專案 `.mcp.json` | 可用（出結果需你自己登入 Claude 帳號） |
| Codex | 個人密鑰（讀環境變數） | `~/.codex/config.toml` 的 `[mcp_servers.gameanima]`，或 `codex mcp add` | 可用 |
| opencode | 個人密鑰 | `opencode.json` 的 `mcp` 段，或 `opencode mcp add` | 可用（能否出結果取決於你選的模型） |
| Qoder／千問辦公 | 個人密鑰 | `settings.json` 的 `mcpServers` | 可用 |
| WorkBuddy | 個人密鑰 | `~/.workbuddy/mcp.json`（`streamableHttp`） | 可用 |
| Hermes | 個人密鑰／OAuth | MCP 伺服器配置 `url` + `headers` | 可用 |
| Cursor | 個人密鑰／OAuth | MCP 設定面板或 `.cursor/mcp.json` | 按通用配置 |
| VS Code／Copilot | 個人密鑰／OAuth | `.vscode/mcp.json` | 按通用配置 |

加好後讓 agent 調一次 `ga_ping`：能回傳連線狀態與工具清單，就算接通了。你自己環境裡可不可用，以這一次調用為準。

## 配置示例（不含任何憑證）

### 個人密鑰方式（用戶端不支援 OAuth 時）

密鑰在官網帳戶頁自行生成，僅展示一次。以請求頭使用，**不放進查詢字串**：

```json
{
  "mcpServers": {
    "gameanima": {
      "url": "https://gameanima.com/mcp",
      "headers": {
        "Authorization": "Bearer <在官網帳戶頁生成，勿提交到倉庫或 issue>"
      }
    }
  }
}
```

### 各用戶端配置格式示例

> 以下為各用戶端**公開的配置格式示例**（不含憑證）。示例格式隨用戶端升級可能變化，以各自官方文檔與實際版本為準。

**Claude Code**（專案根 `.mcp.json`，或 `claude mcp add --transport http gameanima https://gameanima.com/mcp`）：

```json
{
  "mcpServers": {
    "gameanima": {
      "type": "http",
      "url": "https://gameanima.com/mcp",
      "headers": { "Authorization": "***" }
    }
  }
}
```

**Codex**（`~/.codex/config.toml`）：

```toml
[mcp_servers.gameanima]
url = "https://gameanima.com/mcp"
bearer_token_env_var = ***
```

`bearer_token_env_var` 指向存個人密鑰的環境變數名；也可以 `codex mcp login gameanima` 走 OAuth。

**Cursor**（`~/.cursor/mcp.json` 或專案 `.cursor/mcp.json`）：

```json
{
  "mcpServers": {
    "gameanima": {
      "url": "https://gameanima.com/mcp"
    }
  }
}
```

**VS Code／Copilot**（`.vscode/mcp.json`）：

```json
{
  "servers": {
    "gameanima": {
      "type": "http",
      "url": "https://gameanima.com/mcp"
    }
  }
}
```

**opencode**（`opencode.json`）：

```json
{
  "$schema": "https://opencode.ai/config.json",
  "mcp": {
    "gameanima": {
      "type": "remote",
      "url": "https://gameanima.com/mcp",
      "enabled": true
    }
  }
}
```

個人密鑰方式給上述條目補 `headers` 段（同上「url + headers」）。命令列寫法：

```bash
opencode mcp add gameanima --url https://gameanima.com/mcp --header "Authorization=Bearer <你的個人密鑰>"
```

**Qoder**（`settings.json` 的 `mcpServers` 段）、**WorkBuddy**（`~/.workbuddy/mcp.json`，type `streamableHttp`）、**Hermes** 等：在各自 MCP 設定中填遠端地址 `https://gameanima.com/mcp`；個人密鑰方式按「url + headers」填寫。

### OAuth 方式（推薦）

支援 OAuth 的用戶端直接添加遠端地址 `https://gameanima.com/mcp`，瀏覽器完成授權（授權碼＋PKCE，作用域 `mcp:access`）；令牌由用戶端儲存，配置中不放共享密鑰。

### 只支援 stdio 的舊用戶端

這類用戶端要橋接才能接遠端 HTTP 端點。我們不自帶橋接器；用第三方橋接器時請固定版本，並自行評估憑證與執行風險。

## 一鍵安裝命令

按鈕與命令**不含密鑰**；添加配置後仍需登入授權或填入你自己的密鑰。

**Claude Code**（之後用你自己的 Claude 帳號登入）：

```bash
claude mcp add --transport http -s user gameanima https://gameanima.com/mcp -H "Authorization: Bearer <你的個人密鑰>"
```

**Codex**（先把個人密鑰寫入環境變數 `GAMEANIMA_KEY`）：

```bash
codex mcp add gameanima --url https://gameanima.com/mcp --bearer-token-env-var GAMEANIMA_KEY
```

**opencode**：

```bash
opencode mcp add gameanima --url https://gameanima.com/mcp --header "Authorization=Bearer <你的個人密鑰>"
```

添加後讓 agent 調用 `ga_ping` 自檢：回傳連線狀態與工具清單即接通。
