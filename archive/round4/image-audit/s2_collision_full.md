# S2 碰撞清单（v102 任务1 · 与执行表分开交）

> 碰撞定义（沿用 s1_collision.md / REVIEW 口径）：**同一源图被≥2个目标槽位需要** = 碰撞；
> 反向「一个目标槽位有≥2个候选源」= 多源待判，不算碰撞。本文件只登记，不执行复制。

## 1. 机械碰撞（当前 v101 A/B取首位口径）

按 A/B 取首位口径，机械碰撞 **0 例**：每道菜的源图唯一映射到其取首位后的步号，
未出现同一源被两槽位同时需要。


## 2. A/B 多义单元格（潜在碰撞源，需双K复核）

下列 **26** 处实为列为「第A/B步」。v101 取首位后碰撞消失，但若展开双K，
A、B 两位都可能是源，可能产生真碰撞（S1 已见 625 类：s3→s4放行、s6不放行）。
**本次按取首位口径登记；展开双K的碰撞复核属有成本工序，先报 Muse 再做。**

| 批次 | 菜名 | 槽位 | 判定 | 实为列(A/B) |
|---|---|---|---|---|
| 20 | hakka-yellow-wine-braised-chicken | s2 | 不符 | 实为下鸡加酒接近第3-4步 |
| 32 | northeast-one-pot-stew | s3 | 不符 | 第2/6步擀面 |
| 33 | northeast-style-scrambled-tofu | s4 | 存疑 | 第3/4步炒豆腐（蛋液不明显） |
| 33 | northwest-buckwheat-hele-noodles | s3 | 不符 | 第1/2步煮面 |
| 33 | northwestern-lamb-carrot-stew | s2 | 存疑 | 第2/3步炒香料（羊肉未下） |
| 33 | oil-splashed-noodles | s3 | 存疑 | 第2/3步装碗备料（未泼油） |
| 36 | private-house-style-steamed-chicken | s3 | 不符 | 实为第5–6步 |
| 37 | quanzhou-spring-rolls | s4 | 不符 | 实为第3–4步（备料） |
| 39 | scrambled-eggs-with-onions | s2 | 不符 | 实为第3/4步起手 |
| 40 | sesame-sauce-cold-noodles | s4 | 不符 | 第5/6步装碗拌面 |
| 40 | shaanxi-minced-meat-noodles | s5 | 不符 | 第6/7步炖煮 |
| 40 | shaanxi-spicy-sour-soup-dumplings | s4 | 存疑 | 第4-5步调汤（混步） |
| 42 | shanghai-meat-mooncake | s3 | 不符 | 第1–2步拌馅 |
| 42 | shanghai-spicy-minced-pork-noodles | s4 | 不符 | 第2–3步炒肉 |
| 42 | shanghai-yellow-croaker-noodles | s5 | 不符 | 第2–3步 |
| 48 | steamed-fish-head-sichuan-chili | s5 | 不符 | 第3–4步蒸鱼头，非泼油淋豉油 |
| 51 | stir-fried-river-shrimp-chives | s2 | 不符 | 实为第3/4步虾与韭菜合炒 |
| 51 | stir-fried-river-shrimp-chives | s3 | 不符 | 实为第3/4步虾与韭菜合炒 |
| 54 | tea-scented-shrimp | s3 | 不符 | 实为第4–6步炒制；本步为腌虾 |
| 60 | yunnan-dipping-sauce-tilapia | s6 | mismatch | 4/5 |
| 60 | yunnan-rose-petal-pastry | s4 | mismatch | 1/2 |
| 61 | yuxiang-eggplant-patties | s2 | mismatch | 3/4 |
| 61 | yuxiang-eggplant-patties | s5 | mismatch | 3/4 |
| 5 | braised-chicken-with-chestnuts | s4 | 不符合 | 错位：该图实为第2–3步（加酱料上色、下板栗同炖），偏移 −1 |
| 5 | braised-crucian-carp | s5 | 存疑 | 内容处于第4–5步之间（炖煮浇汁→收汁），汤汁未收浓、无完整葱花 |
| 5 | braised-fish-tail | s3 | 符合 | 该图实为第3–4步（煎好并已下酱汁） |

## 3. 多源待判（非碰撞，单列备查）

主表 22 条 + 1–10批 8 条，
均为「一个目标槽位有≥2候选源」，见执行表对应行的「来源槽位」列，需人工择一，不计入碰撞数。
