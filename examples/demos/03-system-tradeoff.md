# 演示 3 · 系统规则权衡：付费货币免费获取还是只卖

> **演示题**（原创公开题面，非真实用户案例）。真实生产调用记录，验证时点 2026-12-05，服务版本 `0.1.1916`。宿主：Hermes（个人密钥接入）。

## 用户问

> 模拟经营游戏里，付费货币应该允许 gameplay 免费获取还是只卖？两种获取政策的权衡怎么定？

## 实际调用与返回（原样摘录）

**`ga_decide`**（recipe=resource_policy_tradeoff）——工具不编造，如实列出做这个决策**缺哪些观测**：

```json
{"ok": true, "status": "insufficient", "reason": "missing_facts",
 "missing_facts": ["food", "survivors", "minutes", "heat", "stress",
                   "hope", "discontent", "policy", "route_verified"],
 "recipe": "resource_policy_tradeoff", "role": "system_designer"}
```

## 用户得到什么

一张**决策前的观测清单**：这个权衡 recipe 需要哪些事实（资源存量、人口、时间尺度、情绪指标、政策选项、路线核验）才能给出结构化选项与计算。用户照着补数据，而不是得到一个拍脑袋的「建议双轨制」。

## 边界（如实说明）

- `missing_facts` 是**该 recipe 的输入要求**，不是最终答案；补齐后工具才产出选项、计算、证据与限制四件套。
- 工具声明「never invent missing observations」——缺什么就列什么，这是本演示要展示的核心行为：**诚实的缺口提示比廉价的结论更有用**。
- 政策选择本身（免费获取的比例、付费点设计）仍由人拍板；工具给的是结构与依据，不是立场。