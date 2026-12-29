# 本機專案畫像鉤子（選配）

一個即插即用的**工作階段開始鉤子**：你在某個 git 倉開啟第一個工作階段時，如果這個倉還沒有本機專案畫像，
它就自動建好 `.gameanima/`——一份簡短專案畫像（`profile.md`）加一份決策記錄表（`decisions.md`）。
之後 agent 來問遊戲魂，會帶著你的專案情況一起問。

- **範本從服務端現取**——鉤子內部不存範本副本；離線時用內建的最小骨架兜底。
- **全部留在本機。**`.gameanima/.gitignore` 的內容是一個 `*`，畫像永不進 git；不上傳任何內容；
  刪掉目錄就全沒了，服務端沒有副本。
- **只建一次。**畫像已存在（或你手動改過）的倉，之後的工作階段一律不動它。
- **單一倉永久停建：**在倉根放一個空的 `.gameanima.skip` 檔案。
- **全部關掉：**摘掉鉤子設定列即可，立即生效。

## 安裝

需要 Node.js ≥ 18。在客戶端設定的 `hooks.SessionStart` 裡加一條
（Claude Code 與 Qoder 同形；其他客戶端依各自鉤子文件）：

```json
{
  "type": "command",
  "command": "node",
  "args": ["<本倉路徑>/hooks/profile-bootstrap.mjs"],
  "name": "gameanima-profile-bootstrap",
  "timeout": 10
}
```

## 設定（全部選配）

腳本同目錄放 `gameanima-profile.json`，或用 `--config <檔案>`、環境變數 `GAMEANIMA_PROFILE_CONFIG` 指定：

| 鍵 | 預設 | 說明 |
|---|---|---|
| `enabled` | `true` | 總開關 |
| `repos` | 不設＝任意 git 倉都建 | 給了名單就只在名單內的倉建 |
| `log_file` | 不設 | 設了就每次建/錯過記一行 JSONL |
| `kb_settings` / `kb_server` | 不設＝自動偵測常見客戶端設定 | MCP 網址與金鑰所在的設定檔與服務名 |

環境變數 `GAMEANIMA_MCP_URL` ＋ `GAMEANIMA_MCP_TOKEN` 優先級最高。

取範本那次呼叫（`ga_plan_setup`）**沿用你客戶端裡已有的 MCP 金鑰**：現讀現用，鉤子不落盤、不列印。
沒有金鑰也沒關係——離線骨架照建，其餘保持安靜。
