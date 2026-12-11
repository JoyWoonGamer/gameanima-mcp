# Client setup

Any client that speaks remote MCP (HTTP / streamable HTTP) can connect. There is one endpoint:

`https://gameanima.com/mcp`

OAuth discovery documents: `/.well-known/oauth-authorization-server`, `/.well-known/oauth-protected-resource`. Personal-key access goes in the `Authorization` request header — never in a query string.

## How to connect each client

The clients below are ones we have installed and walked through end to end. For anything else, use the [config examples](#config-examples-no-credentials) and follow that client's own docs.

| Client | Auth | Config entry | Status |
|---|---|---|---|
| Claude Code | Personal key | `claude mcp add`, or project `.mcp.json` | Works (needs your own Claude account login to return answers) |
| Codex | Personal key (from env var) | `[mcp_servers.gameanima]` in `~/.codex/config.toml`, or `codex mcp add` | Works |
| opencode | Personal key | `mcp` section of `opencode.json`, or `opencode mcp add` | Works (answers depend on the model you route to) |
| Qoder / Qwen Office | Personal key | `mcpServers` in `settings.json` | Works |
| WorkBuddy | Personal key | `~/.workbuddy/mcp.json` (`streamableHttp`) | Works |
| Hermes | Personal key / OAuth | MCP server config `url` + `headers` | Works |
| Cursor | Personal key / OAuth | MCP settings panel, or `.cursor/mcp.json` | Use the generic config |
| VS Code / Copilot | Personal key / OAuth | `.vscode/mcp.json` | Use the generic config |

Once configured, ask your agent to call `ga_ping`: if it returns connection status and the tool list, you are connected. That call is the authority on whether your own setup works.

## Config examples (no credentials)

### Personal key (when the client doesn't support OAuth)

Generate the key yourself on the official account page; it is shown only once. Use it in a request header, **never in a query string**:

```json
{
  "mcpServers": {
    "gameanima": {
      "url": "https://gameanima.com/mcp",
      "headers": {
        "Authorization": "Bearer <generated on the official account page; never commit to a repo or issue>"
      }
    }
  }
}
```

### Config format examples by client

> These are **public config format examples** (no credentials). Formats may change as clients upgrade — follow each client's official docs and the version you run.

**Claude Code** (project-root `.mcp.json`, or `claude mcp add --transport http gameanima https://gameanima.com/mcp`):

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

**Codex** (`~/.codex/config.toml`):

```toml
[mcp_servers.gameanima]
url = "https://gameanima.com/mcp"
bearer_token_env_var = ***
```

`bearer_token_env_var` names the environment variable holding your personal key; `codex mcp login gameanima` is the OAuth alternative.

**Cursor** (`~/.cursor/mcp.json` or project `.cursor/mcp.json`):

```json
{
  "mcpServers": {
    "gameanima": {
      "url": "https://gameanima.com/mcp"
    }
  }
}
```

**VS Code / Copilot** (`.vscode/mcp.json`):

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

**opencode** (`opencode.json`):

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

For personal-key access, add the `headers` block to the entry above (same `url` + `headers` pattern). Command-line equivalent:

```bash
opencode mcp add gameanima --url https://gameanima.com/mcp --header "Authorization=Bearer <your personal key>"
```

**Qoder** (`mcpServers` in `settings.json`), **WorkBuddy** (`~/.workbuddy/mcp.json`, type `streamableHttp`), **Hermes**: enter the remote URL `https://gameanima.com/mcp` in their MCP settings; for personal keys follow the `url` + `headers` pattern.

### OAuth (recommended)

Clients that support OAuth can add the remote URL `https://gameanima.com/mcp` directly and authorize in the browser (authorization code + PKCE, scope `mcp:access`); the token is stored by the client, no shared secret in the config.

### stdio-only legacy clients

These need a bridge to reach a remote HTTP endpoint. We do not ship one; if you use a third-party bridge, pin its version and assess credential and runtime risk yourself.

## One-click install commands

Buttons and commands carry **no key**; you still authorize or paste your own key after adding the config.

**Claude Code** (then log in with your own Claude account):

```bash
claude mcp add --transport http -s user gameanima https://gameanima.com/mcp -H "Authorization: Bearer <your personal key>"
```

**Codex** (put your personal key in the environment variable `GAMEANIMA_KEY` first):

```bash
codex mcp add gameanima --url https://gameanima.com/mcp --bearer-token-env-var GAMEANIMA_KEY
```

**opencode**:

```bash
opencode mcp add gameanima --url https://gameanima.com/mcp --header "Authorization=Bearer <your personal key>"
```

After adding, ask your agent to call `ga_ping`: connection status plus the tool list means you are connected.
