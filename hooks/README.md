# Local project profile hook (optional)

A drop-in **SessionStart hook**: when you open a session in a git repo that has no local
project profile yet, it creates `.gameanima/` — a short profile (`profile.md`) plus a
decision log (`decisions.md`) — so your agent can consult GameAnima with your project's
context in mind.

- **Template is fetched live from the server** — the hook ships no copy of it; offline it
  falls back to a minimal built-in skeleton.
- **Everything stays local.** `.gameanima/.gitignore` contains `*`, so the profile never
  enters git. Nothing is uploaded; delete the folder and it is gone — the server keeps no copy.
- **Created once.** If the profile already exists (or you edited it by hand), later sessions
  leave it untouched.
- **Opt out per repo:** drop an empty `.gameanima.skip` file in the repo root.
- **Opt out entirely:** remove the hook entry. Uninstall is instant.

## Install

Requires Node.js ≥ 18. Add one entry to your client's `hooks.SessionStart`
(Claude Code and Qoder share this shape; other clients follow their own hook docs):

```json
{
  "type": "command",
  "command": "node",
  "args": ["<path-to-this-repo>/hooks/profile-bootstrap.mjs"],
  "name": "gameanima-profile-bootstrap",
  "timeout": 10
}
```

## Configuration (all optional)

Put a `gameanima-profile.json` next to the script, or pass `--config <file>`,
or set `GAMEANIMA_PROFILE_CONFIG`:

| Key | Default | Meaning |
|---|---|---|
| `enabled` | `true` | Master switch |
| `repos` | unset — every git repo | If set, only these repos get a profile |
| `log_file` | unset | Optional JSONL trail of created/missed sessions |
| `kb_settings` / `kb_server` | auto-detected from common client configs | Where to read the MCP URL and token |

Environment overrides: `GAMEANIMA_MCP_URL` + `GAMEANIMA_MCP_TOKEN` win over everything.

The one server call (`ga_plan_setup`) reuses the MCP token already configured in your
client — it is read at run time, never stored by the hook, and never printed. No token?
The hook still creates the skeleton offline and stays silent about the rest.
