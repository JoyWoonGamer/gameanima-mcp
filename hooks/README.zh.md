# 本地项目画像钩子（可选）

一个即插即用的**会话开始钩子**：你在某个 git 仓开第一个会话时，如果这个仓还没有本地项目画像，
它就自动建好 `.gameanima/`——一份简短项目画像（`profile.md`）加一份决策记录表（`decisions.md`）。
之后 agent 来问游戏魂，会带着你的项目情况一起问。

- **模板从服务端现取**——钩子内部不存模板副本；断网时用内置的最小骨架兜底。
- **全部留在本机。**`.gameanima/.gitignore` 内容是一个 `*`，画像永不进 git；不上传任何内容；
  删掉目录就全没了，服务端没有副本。
- **只建一次。**画像已存在（或你手改过）的仓，之后的会话一律不动它。
- **单个仓永久停建：**在仓根放一个空的 `.gameanima.skip` 文件。
- **全部关掉：**摘掉钩子配置条即可，即刻生效。

## 安装

需要 Node.js ≥ 18。在客户端配置的 `hooks.SessionStart` 里加一条
（Claude Code 与 Qoder 同形；其他客户端按各自钩子文档）：

```json
{
  "type": "command",
  "command": "node",
  "args": ["<本仓路径>/hooks/profile-bootstrap.mjs"],
  "name": "gameanima-profile-bootstrap",
  "timeout": 10
}
```

## 配置（全部可选）

脚本同目录放 `gameanima-profile.json`，或用 `--config <文件>`、环境变量 `GAMEANIMA_PROFILE_CONFIG` 指过来：

| 键 | 默认 | 说明 |
|---|---|---|
| `enabled` | `true` | 总开关 |
| `repos` | 不设＝任意 git 仓都建 | 给了名单就只在名单内的仓建 |
| `log_file` | 不设 | 设了就每次建/错过记一行 JSONL |
| `kb_settings` / `kb_server` | 不设＝自动探测常见客户端配置 | MCP 地址与密钥所在的配置文件与服务名 |

环境变量 `GAMEANIMA_MCP_URL` ＋ `GAMEANIMA_MCP_TOKEN` 优先级最高。

取模板那次调用（`ga_plan_setup`）**复用你客户端里已有的 MCP 密钥**：现读现用，钩子不落盘、不打印。
没有密钥也没有关系——离线骨架照建，其余保持安静。
