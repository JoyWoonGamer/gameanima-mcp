# 客户端接入与验证表

「支持」以本表为准：只有**实际跑通**（真实宿主列出工具＋只读调用成功＋一条有可核查来源的答复）的客户端才标「已验证」；未跑的保留「待验证」，不提前挂支持徽章。

端点真源：`https://gameanima.com/mcp`（OAuth 发现文档：`/.well-known/oauth-authorization-server` 与 `/.well-known/oauth-protected-resource`；bearer 走请求头）。

## 验证表

| 客户端 | 认证方式 | 配置入口 | 工具发现 | 只读查询 | 断开／撤权 | 验证时间 | 状态 | 已知限制 |
|---|---|---|---|---|---|---|---|---|
| Hermes | 个人密钥（`Authorization: Bearer` 请求头） | MCP 服务器配置 `url` + `headers` | ✅ `ga_ping` 返回 20 工具、版本 `0.1.1916`、`vectors_stale=0` | ✅ `ga_recall`／`ga_balance`／`ga_decide`／`ga_route` 真实调用成功 | 未测 | 2026-12-05 | **已验证** | 无 |
| Claude Code | 待测（OAuth 优先） | `.mcp.json` | — | — | — | — | 待验证 | — |
| Codex | 待测（OAuth 优先） | `config.toml` | — | — | — | — | 待验证 | — |
| Cursor | 待测 | MCP 设置面板 | — | — | — | — | 待验证 | — |
| VS Code／Copilot | 待测 | `mcp.json`／设置 | — | — | — | — | 待验证 | — |
| opencode | 待测 | 配置 `mcp` 段 | — | — | — | — | 待验证 | — |
| Qoder／千问办公 | 待测 | MCP 设置 | — | — | — | — | 待验证 | — |
| WorkBuddy | 待测 | MCP 设置 | — | — | — | — | 待验证 | — |

每个条目验证时须记录：客户端与版本、认证方式、配置入口、工具发现、只读查询、断开／撤权结果、验证时间与已知限制。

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

> 以下为各客户端**公开的配置格式示例**（不含凭据）；「已验证」栏只标真实跑通的宿主，未验证客户端请以各自官方文档与实际版本为准，示例格式随客户端升级可能变化。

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
```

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

**Hermes／Qoder／WorkBuddy 等**：在各自 MCP 设置中填远程地址 `https://gameanima.com/mcp`；个人密钥方式按上表「url + headers」填写。

### OAuth 方式（推荐）

支持 OAuth 的客户端直接添加远程地址 `https://gameanima.com/mcp`，浏览器完成授权（授权码＋PKCE，作用域 `mcp:access`）；令牌由客户端存储，配置中不放共享密钥。

### 只支持 stdio 的旧客户端

先标「需要桥接、未验证」。实施时再评估现成桥接器，固定版本、说明凭据和运行风险，真实跑通才提供；不为首发承诺所有旧客户端可用，不开发自家桥接器。

## 安装按钮

安装按钮只覆盖**实际验过**的宿主；按钮不含密钥，并明确「添加配置后仍需登录授权」。验证表更新前不放按钮。