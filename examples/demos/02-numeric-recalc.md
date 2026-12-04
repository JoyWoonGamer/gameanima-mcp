# 演示 2 · 数值复算：8 发只中 560 分、目标 1000 分

> **演示题**（原创公开题面，非真实用户案例）。真实生产调用记录，验证时点 2026-12-05，服务版本 `0.1.1916`。宿主：Hermes（个人密钥接入）。

## 用户问

> 计分玩法里 8 发只中 560 分、目标是 1000 分，这个数值目标可达吗？该怎么调？

## 实际调用与返回（原样摘录）

**第 1 步 `ga_decide`**（决策结构化，未给事实）——工具**拒绝拍脑袋**，如实列出缺口：

```json
{"ok": true, "status": "insufficient", "reason": "missing_facts",
 "missing_facts": ["target_score", "current_score", "turns", "legal_trajectory"],
 "recipe": "score_reachability", "role": "numeric_designer"}
```

**第 2 步 `ga_balance`**（公式复算，domain=评分与计分）——返回**公式卡＋变量表**，例如：

```
公式 1：ELO 期望胜率
E_A = 1 / (1 + 10^((R_B − R_A) / 400))
R_A = 1800, R_B = 1400 → E_A = 0.909, E_B = 0.091
变量表：R_A 玩家A评分（分，100~3000，默认 1500）……
```

同时返回适用边界：「这是**赛前**预测，非 runtime formula」「不适用：无平局的团队玩法」等，原样交出。

**第 3 步 `ga_decide`（补全事实）**——复验：首次补事实曾返回 `unsupported/out_of_scope`，归因为事实形状给错（`legal_trajectory` 给了文字，该 recipe 要求布尔值）；修正形状后同一调用返回完整决策卡：

```json
{"ok": true, "status": "complete", "recipe": "score_reachability",
 "calculation": {"status": "computed",
   "substitution": "target_score=1000；current_score=560；turns=8；gap=440；completion_ratio=0.56；current_average=70.0；required_average=125.0；average_gap=55.0"},
 "options": {"alternatives": [
   {"id": "A", "title": "先找合法路线或提高单发有效分，不改目标"},
   {"id": "B", "title": "下调目标分或增加发数（必须真人复测并补齐合法轨迹证据）"},
   {"id": "C", "title": "保持现状继续采集（不用平均分外推必达）"}]}}
```

## 用户得到什么

可复算的公式卡：符号、单位、定义域、默认值、适用／不适用场景全在表里，数值能自己按公式重算一遍——这是「可复算的方案」的实际形状。

## 边界（如实说明）

- **域匹配不保证精确**：本题是自定义计分规则，工具返回的是「评分与计分」域内最接近的公式卡（ELO／Glicko 匹配评分），并非直接给出「8 发×单发上限」的可达性结论。自定义规则应走 `ga_decide` 补全 `missing_facts` 后再算。
- **前版「待复核」项已复验销案**：首次补事实返回 `unsupported/out_of_scope` 是事实形状给错（`legal_trajectory` 应为布尔值），非工具缺陷；修正后返回 `status=complete`（见第 3 步）。工具行为一致：缺事实如实列缺口，事实齐则给选项、计算、证据与边界。
- 工具的价值在「把表和公式原封不动交出来＋诚实标缺口」，不在替人拍板；目标分是否合理仍由设计者定。