# 客户端接入

任何支持远程 MCP（HTTP／streamable HTTP）的客户端都能接。端点只有一个：

`https://gameanima.com/mcp`

OAuth 发现文档：`/.well-known/oauth-authorization-server`、`/.well-known/oauth-protected-resource`。个人密钥方式走 `Authorization` 请求头，不要放进查询字符串。

## 各客户端怎么接

下表列出常见客户端的配法；其余客户端按下方「配置示例」填地址即可，格式以各客户端官方文档为准。

| 客户端 | 认证 | 配置入口 | 状态 |
|---|---|---|---|
| Claude Code | 个人密钥 | `claude mcp add` 或项目 `.mcp.json` | 可用（出结果需你自己登录 Claude 账号） |
| Codex | 个人密钥（读环境变量） | `~/.codex/config.toml` 的 `[mcp_servers.gameanima]`，或 `codex mcp add` | 可用 |
| opencode | 个人密钥 | `opencode.json` 的 `mcp` 段，或 `opencode mcp add` | 可用（能否出结果取决于你选的模型） |
| Qoder／千问办公 | 个人密钥 | `settings.json` 的 `mcpServers` | 可用 |
| WorkBuddy | 个人密钥 | `~/.workbuddy/mcp.json`（`streamableHttp`） | 可用 |
| Hermes | 个人密钥／OAuth | MCP 服务器配置 `url` + `headers` | 可用 |
| Cursor | 个人密钥／OAuth | MCP 设置面板或 `.cursor/mcp.json` | 按通用配置 |
| VS Code／Copilot | 个人密钥／OAuth | `.vscode/mcp.json` | 按通用配置 |

加好后让 agent 调一次 `ga_ping`：能返回连接状态与工具清单，就算接通了。你自己环境里可不可用，以这一次调用为准。

## 配置示例（不含任何凭据）

### 个人密钥方式（客户端不支持 OAuth 时）

密钥在官网账户页自行生成，仅展示一次。以请求头使用，**不放进查询字符串**：

```json
{
  "mcpServers": {
    "gameanima": {
      "url": "https://gameanima.com/mcp",
      "headers": {
        "Authorization": "Bearer <在官网账户页生成，勿提交到仓库或 issue>"
      }
    }
  }
}
```

### 各客户端配置格式示例

> 以下为各客户端**公开的配置格式示例**（不含凭据）。示例格式随客户端升级可能变化，以各自官方文档与实际版本为准。

**Claude Code**（项目根 `.mcp.json`，或 `claude mcp add --transport http gameanima https://gameanima.com/mcp`）：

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

`bearer_token_env_var` 指向存个人密钥的环境变量名；也可以 `codex mcp login gameanima` 走 OAuth。

**Cursor**（`~/.cursor/mcp.json` 或项目 `.cursor/mcp.json`）：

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

个人密钥方式给上述条目补 `headers` 段（同上「url + headers」）。命令行写法：

```bash
opencode mcp add gameanima --url https://gameanima.com/mcp --header "Authorization=Bearer <你的个人密钥>"
```

**Qoder**（`settings.json` 的 `mcpServers` 段）、**WorkBuddy**（`~/.workbuddy/mcp.json`，type `streamableHttp`）、**Hermes** 等：在各自 MCP 设置中填远程地址 `https://gameanima.com/mcp`；个人密钥方式按「url + headers」填写。

### OAuth 方式（推荐）

支持 OAuth 的客户端直接添加远程地址 `https://gameanima.com/mcp`，浏览器完成授权（授权码＋PKCE，作用域 `mcp:access`）；令牌由客户端存储，配置中不放共享密钥。

### 只支持 stdio 的旧客户端

这类客户端要桥接才能接远程 HTTP 端点。我们不自带桥接器；用第三方桥接器时请固定版本，并自行评估凭据与运行风险。

## 一键安装命令

按钮与命令**不含密钥**；添加配置后仍需登录授权或填入你自己的密钥。

**Claude Code**（之后用你自己的 Claude 账号登录）：

```bash
claude mcp add --transport http -s user gameanima https://gameanima.com/mcp -H "Authorization: Bearer <你的个人密钥>"
```

**Codex**（先把个人密钥写入环境变量 `GAMEANIMA_KEY`）：

```bash
codex mcp add gameanima --url https://gameanima.com/mcp --bearer-token-env-var GAMEANIMA_KEY
```

**opencode**：

```bash
opencode mcp add gameanima --url https://gameanima.com/mcp --header "Authorization=Bearer <你的个人密钥>"
```

添加后让 agent 调用 `ga_ping` 自检：返回连接状态与工具清单即接通。
