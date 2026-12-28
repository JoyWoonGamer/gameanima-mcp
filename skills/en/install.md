# GameAnima Expert Skill Pack · Installation Guide

This pack teaches AI clients to answer game-design questions the GameAnima way: **route first, then gather evidence, and always cite sources**. It is a **skill pack** (`SKILL.md`) — not a server, and it contains no knowledge-base content.

## Three things to know before you start

1. **An MCP connection is required for evidence gathering.** The skill teaches only the method; the data comes from `https://gameanima.com/mcp`; you provide your own account and key (see the [client setup guide](../../docs/en/clients/README.md)). Without MCP, it should say plainly that "the base is unreachable" rather than answering from memory.
2. **Not open source, no self-hosting.** The pack contains only skill instructions — no server code and no knowledge assets.
3. **Self-check right after installing:** once MCP is configured, have your agent call `ga_ping`; connection status plus the tool list means you're set. If it fails, check the key and the URL first.

## What's in the pack

| File | Purpose |
|---|---|
| `SKILL.md` | The skill body (routing and evidence-gathering manual). Use this one to read or copy directly |
| `gameanima-query.zip` | The same skill as a ZIP archive, for clients that require an uploaded archive |

Both contain the same content; pick either one.

## Install on each client

### Doubao Work

1. Go to "Plugins · Skills · Partners > Skills" → `+ Add` → "Upload skill", and select `gameanima-query.zip`.
2. Go to "Work Partners > + Create > Create new partner", set the persona to "a game designer who routes first, gathers evidence, and always cites sources", and attach the skill you just uploaded.
3. On the partner page, add the `gameanima` MCP connector (URL above).
4. Verify: ask "help me decide whether this mechanic is worth building" and check that it gathers evidence first and cites links.

### Codex

1. MCP: `~/.codex/config.toml` already has `[mcp_servers.gameanima]`, with the key passed via `bearer_token_env_var`; if not, add it using the TOML snippet in the [client setup guide](../../docs/en/clients/README.md).
2. Skill: put the directory containing `SKILL.md` at `~/.agents/skills/gameanima-query/`, or add this to `config.toml`:

   ```toml
   [[skills.config]]
   path = "/absolute/path/gameanima-query/SKILL.md"
   enabled = true
   ```

3. Verify: ask a game-design question and check that it calls `ga_*` tools instead of answering from memory.

### WorkBuddy Expert Center

This pack is a generic `SKILL.md`; the WorkBuddy Expert Center card additionally needs an `agent.md` + `plugin.json` shell. The public repo doesn't include that shell — build your own skill following the official docs if you need it.

### Qoder / Claude Code / Cursor / other Agent Skills clients

These clients recognize the standard "a folder containing `SKILL.md`" format: unzip the archive, place the whole `gameanima-query/` directory in the client's skills directory, and configure MCP using the [client setup guide](../../docs/en/clients/README.md). Each client's directory location follows its own official docs.

### Clients that support MCP only, not skills

Just configure MCP with the [client setup guide](../../docs/en/clients/README.md); the tool's built-in `prompts/get` provides nine expert roles, covering most use cases — though without this complete evidence-gathering manual.

## FAQ

**Installed but nothing happens?** First check MCP: run `ga_ping` in the client; it should return the connection status and the tool list. A 401 response means the key or authorization isn't configured correctly.

**Answers without sources?** The skill wasn't loaded. Make sure it's in the client's skill list and that the trigger condition matches "game-design question".

**Can the knowledge base be bundled too?** No, and it isn't offered. Knowledge assets live only on the server, behind MCP access control.

## License

See [LICENSE](../../LICENSE) at the repo root (limited-access materials license). No license is granted for the server, the knowledge-base content, or the trademarks.
