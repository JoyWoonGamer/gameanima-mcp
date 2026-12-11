# 演示 3 · 系統規則權衡：付費貨幣免費獲取還是隻賣

> **演示題**（原創公開題面，非真實使用者案例）。真實生產調用記錄，複驗於 2026-12-10。

## 使用者問

> 模擬經營遊戲裡，付費貨幣應該允許 gameplay 免費獲取還是隻賣？兩種獲取政策的權衡怎麼定？

## 實際調用與返回（原樣摘錄）

**`ga_decide`**（recipe=resource_policy_tradeoff）——工具不編造，如實列出做這個決策**缺哪些觀測**：

```json
{"ok": true, "status": "insufficient", "reason": "missing_facts",
 "missing_facts": ["food", "survivors", "minutes", "heat", "stress",
                   "hope", "discontent", "policy", "route_verified"],
 "recipe": "resource_policy_tradeoff", "role": "system_designer"}
```

## 使用者得到什麼

一張**決策前的觀測清單**：這個權衡 recipe 需要哪些事實（資源存量、人口、時間尺度、情緒指標、政策選項、路線核驗）才能給出結構化選項與計算。使用者照著補資料，而不是得到一個拍腦袋的「建議雙軌制」。

## 邊界（如實說明）

- `missing_facts` 是**該 recipe 的輸入要求**，不是最終答案；補齊後工具才產出選項、計算、證據與限制四件套。
- 工具聲明「never invent missing observations」——缺什麼就列什麼，這是本演示要展示的核心行為：**誠實的缺口提示比廉價的結論更有用**。
- 政策選擇本身（免費獲取的比例、付費點設計）仍由人拍板；工具給的是結構與依據，不是立場。