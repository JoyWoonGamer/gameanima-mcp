#!/usr/bin/env node
// GameAnima 本地画像自动建 · SessionStart 钩子
// 干什么：会话开始时若当前 git 仓还没有本地画像（`.gameanima/`），就建一套骨架——
//   `.gitignore`（内容 `*`，画像永不进 git）＋ `profile.md`（项目画像）＋ `decisions.md`（决策表）。
//   模板优先从 GameAnima MCP（`ga_plan_setup`）现取（服务端单源，本件不存第二份）；
//   取不到（离线/无凭据）用内置最小骨架兜底。任何失败都静默退出，绝不卡住会话。
// 隐私：全部落本地；除取模板的只读调用外不上传任何内容；`.gameanima/` 随删随没，服务端无副本。
//
// 安装（Claude Code／Qoder 同形）：把本件挂到客户端 hooks.SessionStart——
//   {"type":"command","command":"node","args":["<本件路径>"],"name":"gameanima-profile-bootstrap","timeout":10}
// 配置（全部可选，按优先级）：`--config <文件>` ＞ 环境变量 GAMEANIMA_PROFILE_CONFIG ＞
//   本件同目录 gameanima-profile.json ＞ 同目录 plan-gate.json（内部复用）＞ 内置默认。
//   内置默认＝任意 git 仓都建。给了 `repos` 名单则只在名单内建。
//   配置字段：{ "enabled": true, "repos":[{"path":"<仓绝对路径>"}], "log_file":"<JSONL 路径>",
//              "kb_settings":"<MCP 客户端配置 JSON>", "kb_server":"gameanima" }
// 取模板用的地址与密钥（本机只存一份，按链现读，本件不落任何令牌）：
//   环境变量 GAMEANIMA_MCP_URL ＋ GAMEANIMA_MCP_TOKEN（裸令牌自动补 Bearer）＞
//   配置的 kb_settings/kb_server 指向的 mcpServers.gameanima ＞
//   ~/.qoder-cn/settings.json ＞ ~/.claude.json。
// 单仓永久停建：在仓根放一个 `.gameanima.skip` 空文件。卸载＝摘掉钩子配置条，即刻不再建。
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const HERE = path.dirname(fileURLToPath(import.meta.url));

function arg(name, dflt) {
  const i = process.argv.indexOf('--' + name);
  return i >= 0 && process.argv[i + 1] ? process.argv[i + 1] : dflt;
}

// 内置兜底骨架（离线判据）：字段名与服务端模板对齐、无说明行——不是正式模板的副本，
// 是断网时让画像目录可用的最小骨架；联网后用户删掉本文件重开可得正式模板。
const FALLBACK_PROFILE = [
  '# 项目画像', '',
  '## 基本', '- 项目名：', '- 类型/玩法：', '- 题材：', '- 平台：', '- 目标用户：', '- 付费模式：', '- 当前阶段：', '',
  '## 硬约束', '- 团队规模：', '- 工期：', '- 引擎与技术栈：', '- 不可触碰：', '',
  '## 已定设计决策', '| 日期 | 问题 | 方案号 | 结论 |', '|---|---|---|---|', '',
  '## 待验证假设', '- ', '',
  '## 总方案索引', '- 系统总案：', '- 数值总案：', '- 关卡总案：', '- 剧情总案：', '',
  '## digest（≤500 字，agent 直接传这个）', '项目一句话 ＋ 类型题材平台 ＋ 3 条硬约束 ＋ 2 条已定决策', '',
].join('\n');
const FALLBACK_DECISIONS = ['| 日期 | 问题 | 方案号 | 采纳/否决 | 理由 | 证据 |', '|---|---|---|---|---|---|', ''].join('\n');

function readJson(p) { try { return JSON.parse(fs.readFileSync(p, 'utf8')); } catch { return null; } }

function loadCfg() {
  const cands = [arg('config'), process.env.GAMEANIMA_PROFILE_CONFIG,
    path.join(HERE, 'gameanima-profile.json'), path.join(HERE, 'plan-gate.json')];
  for (const p of cands) {
    if (!p) continue;
    const c = readJson(p);
    if (c) return { cfg: c, from: p };
  }
  return { cfg: {}, from: null }; // 内置默认：任意 git 仓
}

// 地址＋密钥：env ＞ 配置 kb_settings/kb_server ＞ 常见客户端配置。只借 url＋Authorization。
function kbCreds(cfg) {
  const pick = (s, srv) => {
    const e = s && s.mcpServers && s.mcpServers[srv || 'gameanima'];
    if (!e || !e.url) return null;
    const h = e.headers || {};
    const a = h.Authorization || h.authorization || '';
    return { url: e.url, auth: a.startsWith('Bearer ') || a.startsWith('bearer ') ? a : (a ? 'Bearer ' + a : '') };
  };
  try {
    if (process.env.GAMEANIMA_MCP_URL && process.env.GAMEANIMA_MCP_TOKEN) {
      const t = process.env.GAMEANIMA_MCP_TOKEN;
      return { url: process.env.GAMEANIMA_MCP_URL, auth: /^bearer /i.test(t) ? t : 'Bearer ' + t };
    }
    const spots = [];
    if (cfg.kb_settings) spots.push([cfg.kb_settings, cfg.kb_server]);
    spots.push([path.join(os.homedir(), '.qoder-cn', 'settings.json'), cfg.kb_server]);
    spots.push([path.join(os.homedir(), '.claude.json'), cfg.kb_server]);
    for (const [p, srv] of spots) {
      const got = p && readJson(p) ? pick(readJson(p), srv) : null;
      if (got) return got;
    }
  } catch { /* 静默 */ }
  return null;
}

// MCP 两步取模板：initialize → tools/call ga_plan_setup。各步 3s 上限，任一失败返回 null。
async function fetchProfilePack(cfg) {
  const kb = kbCreds(cfg);
  if (!kb || !kb.auth) return null;
  const base = { 'Content-Type': 'application/json', 'Accept': 'application/json, text/event-stream',
                 'Authorization': kb.auth, 'User-Agent': 'gameanima-profile-hook/1' };
  const post = async (body, sid) => {
    const ctl = new AbortController();
    const t = setTimeout(() => ctl.abort(), 3000);
    try {
      const res = await fetch(kb.url, { method: 'POST', headers: sid ? { ...base, 'Mcp-Session-Id': sid } : base,
        body: JSON.stringify(body), signal: ctl.signal });
      return { res, text: await res.text() };
    } finally { clearTimeout(t); }
  };
  const unwrap = (text) => { // SSE 或裸 JSON 两形
    const t = String(text || '').trim();
    const line = t.startsWith('event:') || t.startsWith('data:') ? (t.split(/\r?\n/).find(l => l.startsWith('data:')) || '').slice(5).trim() : t;
    try { return JSON.parse(line); } catch { return null; }
  };
  try {
    const init = await post({ jsonrpc: '2.0', id: 1, method: 'initialize', params:
      { protocolVersion: '2024-11-05', capabilities: {}, clientInfo: { name: 'gameanima-profile-bootstrap', version: '1' } } });
    if (!init.res.ok) return null;
    const sid = init.res.headers.get('mcp-session-id') || '';
    const call = await post({ jsonrpc: '2.0', id: 2, method: 'tools/call',
      params: { name: 'ga_plan_setup', arguments: {} } }, sid);
    if (!call.res.ok) return null;
    const j = unwrap(call.text);
    const content = j && j.result && Array.isArray(j.result.content) ? j.result.content : null;
    if (!content) return null;
    const textItem = content.find(c => c && typeof c.text === 'string');
    if (!textItem) return null;
    const pack = JSON.parse(textItem.text);
    const lp = pack && pack.local_profile;
    return lp && lp.profile_template ? lp : null;
  } catch { return null; }
}

const norm = (p) => String(p || '').replace(/[\\/]+$/, '').replace(/\\/g, '/').toLowerCase();

// 从 cwd 向上找仓根（`.git` 文件或目录，兼容 worktree/submodule）；6 层封顶。
function findRepoRoot(cwd) {
  let cur = path.resolve(cwd || '.');
  for (let i = 0; i < 7 && cur; i++) {
    if (fs.existsSync(path.join(cur, '.git'))) return cur;
    const up = path.dirname(cur);
    if (up === cur) break;
    cur = up;
  }
  return null;
}

async function readStdin() {
  if (process.stdin.isTTY) return '';
  const chunks = [];
  for await (const c of process.stdin) chunks.push(c);
  return Buffer.concat(chunks).toString('utf8');
}

function ensureFile(p, content, log) {
  if (fs.existsSync(p)) return false;
  fs.writeFileSync(p, content, 'utf8');
  log.push(path.basename(p));
  return true;
}

function writeLog(cfg, rec) {
  if (!cfg.log_file) return;
  try {
    fs.mkdirSync(path.dirname(cfg.log_file), { recursive: true });
    fs.appendFileSync(cfg.log_file, JSON.stringify(rec) + '\n', 'utf8');
  } catch { /* 旁路不打扰主路 */ }
}

async function main() {
  if (process.argv.includes('--selftest')) return selftest();
  let event = {};
  try { event = JSON.parse(await readStdin() || '{}'); } catch { /* 空 stdin 也照跑 */ }
  const { cfg } = loadCfg();
  if (cfg.enabled === false) return;
  const cwd = event.cwd || process.cwd();
  const root = findRepoRoot(cwd) || cwd;
  const repos = Array.isArray(cfg.repos) ? cfg.repos : null;
  if (repos) {
    const nc = norm(root);
    const hit = repos.some(r => { const np = norm(r && r.path); return np && (nc === np || nc.startsWith(np + '/')); });
    if (!hit) {
      // 名单没命中也留一行（若配了 log）：排查时分得清「钩子没跑」与「跑了没命中」；
      // 部分客户端的 SessionStart 是否带 cwd 未经全端证实，缺字段时此处可见。
      writeLog(cfg, { ts: new Date().toISOString(), hook: 'gameanima-profile', evt: 'miss', cwd: cwd || null, had_event: Boolean(event.hook_event_name) });
      return;
    }
  } else if (!findRepoRoot(cwd)) {
    return; // 默认「任意 git 仓」：非 git 目录不动
  }
  if (fs.existsSync(path.join(root, '.gameanima.skip'))) return; // 单仓永久停建
  const dir = path.join(root, '.gameanima');
  if (fs.existsSync(path.join(dir, 'profile.md'))) return; // 已存在一律不动（含用户手改）
  const pack = await fetchProfilePack(cfg);
  try { fs.mkdirSync(dir, { recursive: true }); } catch { return; }
  const files = [];
  try {
    ensureFile(path.join(dir, '.gitignore'), '*\n', files);
    ensureFile(path.join(dir, 'profile.md'),
      pack ? String(pack.profile_template).replace(/\n?$/, '\n') : FALLBACK_PROFILE, files);
    ensureFile(path.join(dir, 'decisions.md'),
      pack && pack.decisions_template ? String(pack.decisions_template).replace(/\n?$/, '\n') : FALLBACK_DECISIONS, files);
  } catch { /* 半路失败也静默 */ }
  if (files.length) writeLog(cfg, { ts: new Date().toISOString(), hook: 'gameanima-profile', repo: root, files, source: pack ? 'remote' : 'fallback' });
}

// 自测：临时目录＋临时白名单，绝不碰真仓。`--offline` 强制断网臂。
async function selftest() {
  const tmp = fs.mkdtempSync(path.join(process.env.TMPDIR || 'H:/AgentsTemp', 'ga-profile-selftest-'));
  const mkRepo = (name) => { const p = path.join(tmp, name); fs.mkdirSync(path.join(p, '.git'), { recursive: true }); return p; };
  const writeCfg = (o) => { const p = path.join(tmp, 'cfg.json'); fs.writeFileSync(p, JSON.stringify(o), 'utf8'); return p; };
  const realCfg = readJson(path.join(HERE, 'plan-gate.json')) || {};
  // run ＝ main() 同语义的可调臂（自测不复倒逻辑：直接调 main 的构件）
  const run = async (cwd, cfg) => {
    if (cfg.enabled === false) return 'disabled';
    const root = findRepoRoot(cwd) || cwd;
    const repos = Array.isArray(cfg.repos) ? cfg.repos : null;
    if (repos) { const nc = norm(root); if (!repos.some(r => { const np = norm(r && r.path); return np && (nc === np || nc.startsWith(np + '/')); })) return 'miss'; }
    else if (!findRepoRoot(cwd)) return 'not-git';
    if (fs.existsSync(path.join(root, '.gameanima.skip'))) return 'skipfile';
    if (fs.existsSync(path.join(root, '.gameanima', 'profile.md'))) return 'skipped';
    const pack = process.argv.includes('--offline') ? null : await fetchProfilePack(cfg);
    const dir = path.join(root, '.gameanima'); fs.mkdirSync(dir, { recursive: true });
    const lg = [];
    ensureFile(path.join(dir, '.gitignore'), '*\n', lg);
    ensureFile(path.join(dir, 'profile.md'), pack ? String(pack.profile_template) + '\n' : FALLBACK_PROFILE, lg);
    ensureFile(path.join(dir, 'decisions.md'), pack && pack.decisions_template ? String(pack.decisions_template) + '\n' : FALLBACK_DECISIONS, lg);
    return pack ? 'created:remote' : 'created:fallback';
  };
  const kb = process.argv.includes('--offline') ? path.join(tmp, 'nope.json') : realCfg.kb_settings;
  // 1 名单仓空建
  const repo = mkRepo('listed');
  let r = await run(repo, { repos: [{ path: repo }], kb_settings: kb, kb_server: 'gameanima' });
  const prof = fs.readFileSync(path.join(repo, '.gameanima', 'profile.md'), 'utf8');
  console.log('[1 空仓建画像]', r, '| 画像节:', prof.includes('项目画像'), '| gitignore:', fs.readFileSync(path.join(repo, '.gameanima', '.gitignore'), 'utf8').trim() === '*');
  // 2 手改不覆盖
  fs.appendFileSync(path.join(repo, '.gameanima', 'profile.md'), '\n用户手改行\n', 'utf8');
  r = await run(repo, { repos: [{ path: repo }], kb_settings: kb });
  console.log('[2 已存在不覆盖]', r === 'skipped' && fs.readFileSync(path.join(repo, '.gameanima', 'profile.md'), 'utf8').includes('用户手改行'));
  // 3 断网兜底：把密钥链整条堵死（env 指不可达地址＋kb_settings 指不存在文件），才算真断网臂
  const repo3 = mkRepo('offline');
  process.env.GAMEANIMA_MCP_URL = 'http://127.0.0.1:9/mcp';
  process.env.GAMEANIMA_MCP_TOKEN = 'unreachable-test';
  r = await run(repo3, { repos: [{ path: repo3 }], kb_settings: path.join(tmp, 'nope.json') });
  delete process.env.GAMEANIMA_MCP_URL; delete process.env.GAMEANIMA_MCP_TOKEN;
  console.log('[3 断网兜底]', r === 'created:fallback' && fs.existsSync(path.join(repo3, '.gameanima', 'profile.md')));
  // 4 名单外不动
  const out = mkRepo('outside');
  r = await run(out, { repos: [{ path: repo }] });
  console.log('[4 名单外不动]', r === 'miss' && !fs.existsSync(path.join(out, '.gameanima')));
  // 5 默认任意 git 仓＋子目录上溯
  const repo5 = mkRepo('anygit');
  r = await run(path.join(repo5, 'src', 'deep'), {});
  console.log('[5 无配置任意git仓/子目录上溯]', r === 'created:remote' && fs.existsSync(path.join(repo5, '.gameanima', 'profile.md')) && !fs.existsSync(path.join(repo5, 'src', '.gameanima')));
  // 6 skip 文件停建
  const repo6 = mkRepo('skipme'); fs.writeFileSync(path.join(repo6, '.gameanima.skip'), '', 'utf8');
  r = await run(repo6, {});
  console.log('[6 skip文件停建]', r === 'skipfile' && !fs.existsSync(path.join(repo6, '.gameanima')));
  // 7 非 git 目录不动
  const plain = path.join(tmp, 'plain-dir'); fs.mkdirSync(plain, { recursive: true });
  r = await run(plain, {});
  console.log('[7 非git不动]', r === 'not-git' && !fs.existsSync(path.join(plain, '.gameanima')));
  console.log('自测目录:', tmp);
}

main().catch(() => { /* 钩子永不拦会话：天塌也 exit 0 */ });
