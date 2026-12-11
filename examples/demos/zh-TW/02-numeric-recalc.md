# 演示 2 · 數值復算：8 發只中 560 分、目標 1000 分

> **演示題**（原創公開題面，非真實使用者案例）。真實生產調用記錄，複驗於 2026-12-10。

## 使用者問

> 計分玩法裡 8 發只中 560 分、目標是 1000 分，這個數值目標可達嗎？該怎麼調？

## 實際調用與返回（原樣摘錄）

**第 1 步 `ga_decide`**（決策結構化，未給事實）——工具**拒絕拍腦袋**，如實列出缺口：

```json
{"ok": true, "status": "insufficient", "reason": "missing_facts",
 "missing_facts": ["target_score", "current_score", "turns", "legal_trajectory"],
 "recipe": "score_reachability", "role": "numeric_designer"}
```

**第 2 步 `ga_balance`**（公式復算，domain=評分與計分）——返回**公式卡＋變數表**，例如：

```
公式 1：ELO 期望胜率
E_A = 1 / (1 + 10^((R_B − R_A) / 400))
R_A = 1800, R_B = 1400 → E_A = 0.909, E_B = 0.091
变量表：R_A 玩家A评分（分，100~3000，默认 1500）……
```

同時返回適用邊界：「這是**賽前**預測，非 runtime formula」「不適用：無平局的團隊玩法」等，原樣交出。

**第 3 步 `ga_decide`（補全事實）**——複驗：首次補事實曾返回 `unsupported/out_of_scope`，歸因為事實形狀給錯（`legal_trajectory` 給了文字，該 recipe 要求布爾值）；修正形狀後同一調用返回完整決策卡：

```json
{"ok": true, "status": "complete", "recipe": "score_reachability",
 "calculation": {"status": "computed",
   "substitution": "target_score=1000；current_score=560；turns=8；gap=440；completion_ratio=0.56；current_average=70.0；required_average=125.0；average_gap=55.0"},
 "options": {"alternatives": [
   {"id": "A", "title": "先找合法路线或提高单发有效分，不改目标"},
   {"id": "B", "title": "下调目标分或增加发数（必须真人复测并补齐合法轨迹证据）"},
   {"id": "C", "title": "保持现状继续采集（不用平均分外推必达）"}]}}
```

## 使用者得到什麼

可復算的公式卡：符號、單位、定義域、預設值、適用／不適用場景全在表裡，數值能自己按公式重算一遍——這是「可復算的方案」的實際形狀。

## 邊界（如實說明）

- **域匹配不保證精確**：本題是自定義計分規則，工具返回的是「評分與計分」域內最接近的公式卡（ELO／Glicko 匹配評分），並非直接給出「8 發×單發上限」的可達性結論。自定義規則應走 `ga_decide` 補全 `missing_facts` 後再算。
- **前版「待複核」項已複驗銷案**：首次補事實返回 `unsupported/out_of_scope` 是事實形狀給錯（`legal_trajectory` 應為布爾值），非工具缺陷；修正後返回 `status=complete`（見第 3 步）。工具行為一致：缺事實如實列缺口，事實齊則給選項、計算、證據與邊界。
- 工具的價值在「把表和公式原封不動交出來＋誠實標缺口」，不在替人拍板；目標分是否合理仍由設計者定。