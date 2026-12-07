# S2 逐册复核 · 逆向执行表（v102 任务1 · 只交清单，不执行）

> 依据 v58 裁定1/3、REVIEW v101/v104、remediation_fullfix_plan v1.1。本文件只登记处置判定，
> **不复制、不删改任何图片**。执行须另经 Muse 批准；有成本的修法（重生成/补拍）先报 Muse。

## 0. 口径与可复现条数

- 主口径 = batch11–61 + 判定集{不符,存疑,mismatch,unsure} + parse(第N/sN/裸数字，A/B取首位) + K≠step，
  **严格对齐仓库权威脚本 `verify_scale_v99.py` 的 broad=983**（可在分册清单上直接数出，可复现）。
- REVIEW v101 独立保守口径=956，与脚本宽口径差27行（已知口径抖动，不强行凑数）。两口径并列，不互相覆盖。
- 主表候选 **983** 条；1–10批(pass-b)补入 **195** 条（round4 无分册、未纳入956，本次并入）；
  合计可执行候选 **1178** 条。
- 文本变体（判定 broad 但无可解析步号，需人工补扫）：batch11–61 计 2081 行、batch1–10 计 96 行，共 **2177** 行；
  其中 batch26=54、batch27=52、batch56=61，三册合计 **167 行**，与方案「26/27/56 约167行」精确吻合（口径已交叉验证）。
  这类行实为列是文字描述（如「游戏截图」「未打汁」），无法从文字定位正确步号，须看图人工判定，
  **补入执行表数=0（不可解析），无法解析数=2177**。此项按任务要求单列，不混入可执行候选。
- A/B 多义单元格（第A/B步，按 v101 取首位）**26** 处，见 §3 消歧与 §碰撞清单。

## 1. 逐册逆向执行表（batch11–61，主表 983 条）

### batch11（14 条：唯一源复制6 / 无正确图待来源8 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 201 | s4 | 砂锅豆腐煲 | 不符 | s2 | 唯一源复制 | s5 |
| 201 | s5 | 砂锅豆腐煲 | 不符 | s4 | 唯一源复制 | s6 |
| 201 | s6 | 砂锅豆腐煲 | 不符 | s5 | 无正确图待来源 | — |
| 203 | s2 | 砂锅白肉 | 不符 | s3 | 无正确图待来源 | — |
| 203 | s4 | 砂锅白肉 | 不符 | s5 | 无正确图待来源 | — |
| 204 | s1 | 清炖牛肋条 | 不符 | s2 | 无正确图待来源 | — |
| 204 | s2 | 清炖牛肋条 | 不符 | s3 | 唯一源复制 | s1 |
| 204 | s3 | 清炖牛肋条 | 不符 | s4 | 唯一源复制 | s2 |
| 205 | s2 | 清炖狮子头 | 不符 | s1 | 无正确图待来源 | — |
| 210 | s2 | 椰汁西米露 | 不符 | s4 | 无正确图待来源 | — |
| 210 | s4 | 椰汁西米露 | 不符 | s3 | 唯一源复制 | s2 |
| 214 | s4 | 凉拌毛肚 | 不符 | s2 | 无正确图待来源 | — |
| 215 | s2 | 凉拌土豆丝 | 不符 | s1 | 唯一源复制 | s3 |
| 215 | s3 | 凉拌土豆丝 | 不符 | s2 | 无正确图待来源 | — |

### batch12（13 条：唯一源复制4 / 无正确图待来源9 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 221 | s4 | 蟹壳黄 | 不符 | s1 | 唯一源复制 | s5 |
| 221 | s5 | 蟹壳黄 | 不符 | s4 | 无正确图待来源 | — |
| 222 | s1 | 脆皮炸子鸡 | 存疑 | s3（疑） | 唯一源复制 | s2 |
| 222 | s2 | 脆皮炸子鸡 | 不符 | s1 | 无正确图待来源 | — |
| 222 | s3 | 脆皮炸子鸡 | 不符 | s4 | 唯一源复制 | s1 |
| 223 | s3 | 榴莲酥 | 不符 | s2 | 唯一源复制 | s4 |
| 223 | s4 | 榴莲酥 | 不符 | s3 | 无正确图待来源 | — |
| 224 | s3 | 鱼香脆皮鱼 | 不符 | s4（前置备料） | 无正确图待来源 | — |
| 225 | s4 | 溜肉段 | 不符 | s2 | 无正确图待来源 | — |
| 238 | s5 | 水晶肘子 | 不符 | s3 | 无正确图待来源 | — |
| 238 | s6 | 水晶肘子 | 不符 | s4 | 无正确图待来源 | — |
| 239 | s3 | 孜然牛肉 | 不符 | s4 | 无正确图待来源 | — |
| 240 | s2 | 孜然羊肉 | 不符 | s4 | 无正确图待来源 | — |

### batch13（37 条：唯一源复制11 / 无正确图待来源23 / 多源待判3）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 241 | s3 | 孜然羊肉串 | 不符 | 第1步 | 无正确图待来源 | — |
| 242 | s2 | 孜然土豆片 | 不符 | 第1步 | 无正确图待来源 | — |
| 243 | s2 | 咖喱牛肉 | 不符 | 第1步 | 多源待判 | s3,s4 |
| 243 | s3 | 咖喱牛肉 | 不符 | 第2步 | 无正确图待来源 | — |
| 243 | s4 | 咖喱牛肉 | 不符 | 第2步 | 唯一源复制 | s5 |
| 243 | s5 | 咖喱牛肉 | 不符 | 第4步 | 无正确图待来源 | — |
| 244 | s3 | 咖喱牛腩 | 不符 | 第2步 | 无正确图待来源 | — |
| 244 | s4 | 咖喱牛腩 | 不符 | 第6步 | 无正确图待来源 | — |
| 245 | s1 | 樟茶鸭子 | 不符 | 第5步 | 无正确图待来源 | — |
| 246 | s3 | 老爸红烧带鱼 | 不符 | 2 | 多源待判 | s4,s5 |
| 246 | s4 | 老爸红烧带鱼 | 不符 | 3 | 唯一源复制 | s6 |
| 246 | s5 | 老爸红烧带鱼 | 不符 | 3 | 无正确图待来源 | — |
| 246 | s6 | 老爸红烧带鱼 | 不符 | 4 | 唯一源复制 | s7 |
| 246 | s7 | 老爸红烧带鱼 | 不符 | 6 | 无正确图待来源 | — |
| 247 | s2 | 大理乳扇沙琪玛 | 不符 | 1 | 唯一源复制 | s3 |
| 247 | s3 | 大理乳扇沙琪玛 | 不符 | 2 | 唯一源复制 | s4 |
| 247 | s4 | 大理乳扇沙琪玛 | 不符 | 3 | 无正确图待来源 | — |
| 249 | s2 | 担担面 | 不符 | 1 | 唯一源复制 | s4 |
| 249 | s4 | 担担面 | 不符 | 2 | 无正确图待来源 | — |
| 250 | s1 | 蛋烘糕 | 不符 | 3 | 无正确图待来源 | — |
| 250 | s2 | 蛋烘糕 | 不符 | 3 | 无正确图待来源 | — |
| 251 | s1 | 单县羊肉汤 | 不符 | 2 | 无正确图待来源 | — |
| 251 | s6 | 单县羊肉汤 | 不符 | 4（炖煮） | 无正确图待来源 | — |
| 252 | s2 | 拆烩鲢鱼头 | 不符 | 4（配料切片） | 唯一源复制 | s7 |
| 252 | s3 | 拆烩鲢鱼头 | 不符 | 4（配料切片） | 无正确图待来源 | — |
| 252 | s4 | 拆烩鲢鱼头 | 不符 | 7（下青菜） | 多源待判 | s2,s3,s5 |
| 252 | s5 | 拆烩鲢鱼头 | 不符 | 4（火腿切片） | 无正确图待来源 | — |
| 252 | s6 | 拆烩鲢鱼头 | 不符 | 1（腌制） | 无正确图待来源 | — |
| 252 | s7 | 拆烩鲢鱼头 | 不符 | 2（蒸鱼头） | 唯一源复制 | s4 |
| 253 | s5 | 得莫利炖鲫鱼 | 不符 | 4（加粉条炖煮） | 无正确图待来源 | — |
| 254 | s2 | 地三鲜 | 不符 | 1（拍生粉） | 无正确图待来源 | — |
| 254 | s4 | 地三鲜 | 不符 | 5（调碗汁） | 无正确图待来源 | — |
| 254 | s5 | 地三鲜 | 不符 | 4（炒蒜末，兼第6步） | 唯一源复制 | s4 |
| 258 | s2 | 东安子鸡 | 不符 | 1 | 无正确图待来源 | — |
| 258 | s3 | 东安子鸡 | 不符 | 4 | 唯一源复制 | s4 |
| 258 | s4 | 东安子鸡 | 不符 | 3 | 唯一源复制 | s3 |
| 260 | s6 | 东坡肉 | 不符 | 8 | 无正确图待来源 | — |

### batch14（19 条：唯一源复制7 / 无正确图待来源12 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 262 | s2 | 干烧鲤鱼 | 不符 | 3 | 无正确图待来源 | — |
| 263 | s2 | 干烧黄花鱼 | 不符 | 1 | 唯一源复制 | s3 |
| 263 | s3 | 干烧黄花鱼 | 不符 | 2 | 无正确图待来源 | — |
| 263 | s5 | 干烧黄花鱼 | 不符 | 4 | 无正确图待来源 | — |
| 264 | s4 | 干炒牛河 | 不符 | 5 | 无正确图待来源 | — |
| 265 | s2 | 干煸杏鲍菇 | 不符 | 3 | 无正确图待来源 | — |
| 269 | s3 | 干锅花菜 | 不符 | 第4步 | 无正确图待来源 | — |
| 270 | s2 | 干锅干页豆腐 | 不符 | 第3步 | 无正确图待来源 | — |
| 270 | s3 | 干锅干页豆腐 | 不符 | 第4步 | 唯一源复制 | s2 |
| 271 | s2 | 干锅肥肠 | 不符 | 1 | 无正确图待来源 | — |
| 272 | s2 | 干锅土豆片 | 不符 | 1 | 唯一源复制 | s4 |
| 272 | s4 | 干锅土豆片 | 不符 | 2 | 无正确图待来源 | — |
| 273 | s3 | 鸭血 | 不符 | 4 | 无正确图待来源 | — |
| 273 | s4 | 鸭血 | 不符 | 5 | 唯一源复制 | s3 |
| 275 | s2 | 鸡蛋灌饼 | 不符 | 1 | 唯一源复制 | s4 |
| 275 | s3 | 鸡蛋灌饼 | 不符 | 1 | 无正确图待来源 | — |
| 275 | s4 | 鸡蛋灌饼 | 不符 | 2 | 无正确图待来源 | — |
| 279 | s1 | 八宝红鲟饭 | 不符 | 2 | 唯一源复制 | s2 |
| 279 | s2 | 八宝红鲟饭 | 不符 | 1 | 唯一源复制 | s1 |

### batch15（26 条：唯一源复制6 / 无正确图待来源20 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 281 | s2 | 耳朵眼炸糕 | 不符 | 实为第3步（测油温/温油下锅前） | 无正确图待来源 | — |
| 283 | s2 | 家传卤味拼盘 | 不符 | 他菜第3步（起香辣卤水） | 无正确图待来源 | — |
| 284 | s4 | 家传老鸭汤 | 不符 | 实为第3步 | 无正确图待来源 | — |
| 284 | s6 | 家传老鸭汤 | 不符 | 实为第5步 | 无正确图待来源 | — |
| 286 | s1 | 家传糖醋里脊 | 不符 | 疑似他菜配料（本菜第4步用蒜末但不用葱花） | 无正确图待来源 | — |
| 286 | s3 | 家传糖醋里脊 | 不符 | 实为第2步（裹糊） | 唯一源复制 | s5 |
| 286 | s5 | 家传糖醋里脊 | 不符 | 实为第3步（油炸捞出） | 无正确图待来源 | — |
| 287 | s2 | 农家小炒肉 | 不符 | 实为第1步（切薄片） | 无正确图待来源 | — |
| 287 | s3 | 农家小炒肉 | 不符 | 实为第1步（腌制） | 无正确图待来源 | — |
| 288 | s2 | 腐乳肉 | 不符 | 实为第1步（焯水） | 唯一源复制 | s4 |
| 288 | s4 | 腐乳肉 | 不符 | 实为第2步（调腐乳汁） | 无正确图待来源 | — |
| 288 | s5 | 腐乳肉 | 不符 | 实为第1步（焯煮后的肉块） | 无正确图待来源 | — |
| 289 | s2 | 糟毛豆 | 不符 | 实为第4步 | 无正确图待来源 | — |
| 294 | s2 | 鱼头豆腐汤 | 存疑 | 含第3步内容 | 无正确图待来源 | — |
| 295 | s2 | 鱼豆腐 | 不符 | 实为第3步（蒜片爆香部分） | 唯一源复制 | s3 |
| 295 | s3 | 鱼豆腐 | 存疑 | —（兼有第2步煎鱼豆腐状态） | 唯一源复制 | s2 |
| 297 | s4 | 锡纸烤金针菇（Foil-Grilled Enoki Mushrooms） | 不符 | 3 | 无正确图待来源 | — |
| 297 | s5 | 锡纸烤金针菇（Foil-Grilled Enoki Mushrooms） | 不符 | 3 | 无正确图待来源 | — |
| 298 | s2 | 避风塘皮皮虾（Fortress Style Salted Egg Mantis Shrimp） | 不符 | 1 | 无正确图待来源 | — |
| 298 | s4 | 避风塘皮皮虾（Fortress Style Salted Egg Mantis Shrimp） | 不符 | 5 | 无正确图待来源 | — |
| 299 | s1 | 四喜丸子（Four Joy Meatballs） | 不符 | 2 | 无正确图待来源 | — |
| 299 | s4 | 四喜丸子（Four Joy Meatballs） | 不符 | 6 | 无正确图待来源 | — |
| 299 | s5 | 四喜丸子（Four Joy Meatballs） | 不符 | 6 | 无正确图待来源 | — |
| 300 | s2 | 四喜烤麸（Four Joy Roasted Gluten） | 不符 | 1 | 唯一源复制 | s3 |
| 300 | s3 | 四喜烤麸（Four Joy Roasted Gluten） | 不符 | 2 | 唯一源复制 | s5 |
| 300 | s5 | 四喜烤麸（Four Joy Roasted Gluten） | 不符 | 3 | 无正确图待来源 | — |

### batch16（33 条：唯一源复制8 / 无正确图待来源24 / 多源待判1）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 301 | s3 | 鲜榨橙汁 | 不符 | 2 | 无正确图待来源 | — |
| 302 | s2 | 干炸响铃 | 不符 | 1 | 唯一源复制 | s3 |
| 302 | s3 | 干炸响铃 | 不符 | 2 | 无正确图待来源 | — |
| 303 | s2 | 韭菜盒子 | 不符 | 1 | 唯一源复制 | s3 |
| 303 | s3 | 韭菜盒子 | 不符 | 2 | 无正确图待来源 | — |
| 303 | s5 | 韭菜盒子 | 不符 | 6 | 无正确图待来源 | — |
| 303 | s6 | 韭菜盒子 | 不符 | 7 | 唯一源复制 | s5 |
| 304 | s3 | 荷包蛋 | 不符 | 水煮荷包蛋约第2步 | 唯一源复制 | s5 |
| 304 | s5 | 荷包蛋 | 不符 | 水煮荷包蛋约第3步 | 无正确图待来源 | — |
| 305 | s2 | 炸鲜奶 | 不符 | 3 | 无正确图待来源 | — |
| 305 | s3 | 炸鲜奶 | 不符 | 4 | 唯一源复制 | s2 |
| 306 | s3 | 麻球 | 不符 | 4 | 无正确图待来源 | — |
| 308 | s1 | 炸糍粑 | 不符 | 4 | 无正确图待来源 | — |
| 308 | s3 | 炸糍粑 | 不符 | 6 | 无正确图待来源 | — |
| 310 | s2 | 冻柠茶 | 不符 | 1 | 无正确图待来源 | — |
| 310 | s3 | 冻柠茶 | 不符 | 1 | 无正确图待来源 | — |
| 311 | s2 | 冻豆腐 | 不符 | 1（重复图） | 无正确图待来源 | — |
| 311 | s3 | 冻豆腐 | 不符 | 1（成品/切块） | 无正确图待来源 | — |
| 312 | s2 | 光饼 | 不符 | 1（盖膜醒发） | 唯一源复制 | s3 |
| 312 | s3 | 光饼 | 不符 | 2（沾芝麻待烤） | 无正确图待来源 | — |
| 314 | s2 | 伏岭玫瑰酥 | 不符 | 4（按扁包馅） | 无正确图待来源 | — |
| 315 | s3 | 福州鱼丸 | 不符 | 1（搅打鱼糜，另一做法） | 无正确图待来源 | — |
| 315 | s4 | 福州鱼丸 | 不符 | 1（搅打鱼糜） | 无正确图待来源 | — |
| 316 | s2 | 锅边糊 | 不符 | 实为第1步（磨好的米浆特写） | 无正确图待来源 | — |
| 316 | s5 | 锅边糊 | 不符 | 实为第3步（沿锅边浇入米浆） | 无正确图待来源 | — |
| 317 | s1 | 肉燕 | 不符 | 实为第4步（调馅阶段，现成皮做法） | 无正确图待来源 | — |
| 317 | s2 | 肉燕 | 不符 | 实为第4步（拌馅） | 无正确图待来源 | — |
| 317 | s3 | 肉燕 | 不符 | 实为第4步（现成燕皮包馅准备） | 唯一源复制 | s4 |
| 317 | s4 | 肉燕 | 不符 | 实为第3步（方形燕皮） | 多源待判 | s1,s2,s3,s5,s6 |
| 317 | s5 | 肉燕 | 不符 | 实为第4步（包装上的包馅说明） | 无正确图待来源 | — |
| 317 | s6 | 肉燕 | 不符 | 实为第4步（燕皮包馅） | 无正确图待来源 | — |
| 320 | s2 | 蒜蓉苋菜 | 不符 | 实为第1步（蒜切末/捣蓉完成态） | 唯一源复制 | s3 |
| 320 | s3 | 蒜蓉苋菜 | 不符 | 实为第2步（热锅下油下蒜蓉） | 无正确图待来源 | — |

### batch17（29 条：唯一源复制11 / 无正确图待来源16 / 多源待判2）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 321 | s2 | 蒜蓉烤生蚝 | 不符 | 实为第6步（切葱花备料） | 唯一源复制 | s3 |
| 321 | s3 | 蒜蓉烤生蚝 | 不符 | 实为第2步 | 唯一源复制 | s4 |
| 321 | s4 | 蒜蓉烤生蚝 | 不符 | 实为第3步 | 唯一源复制 | s5 |
| 321 | s5 | 蒜蓉烤生蚝 | 不符 | 实为第4步 | 无正确图待来源 | — |
| 322 | s2 | 蒜香鸡翅 | 不符 | 实为第1步（腌制） | 唯一源复制 | s5 |
| 322 | s3 | 蒜香鸡翅 | 不符 | 实为第1步（腌制） | 无正确图待来源 | — |
| 322 | s4 | 蒜香鸡翅 | 不符 | 实为第1步（抓匀腌制） | 无正确图待来源 | — |
| 322 | s5 | 蒜香鸡翅 | 不符 | 实为第2步 | 无正确图待来源 | — |
| 328 | s2 | 嘎牙子炖茄子 | 不符 | 第3步（实为煎鱼，非炒酱） | 唯一源复制 | s3 |
| 328 | s3 | 嘎牙子炖茄子 | 不符 | 第2步（炒酱后下鱼，非加水放鱼） | 多源待判 | s2,s4 |
| 328 | s4 | 嘎牙子炖茄子 | 不符 | 第3步（另一做法：加番茄炖鱼） | 唯一源复制 | s5 |
| 328 | s5 | 嘎牙子炖茄子 | 不符 | 第4步（下茄子，白色液体非粉条） | 无正确图待来源 | — |
| 330 | s1 | 姜撞奶 | 不符 | 第2步 | 无正确图待来源 | — |
| 330 | s2 | 姜撞奶 | 不符 | 第4步 | 多源待判 | s1,s6 |
| 330 | s3 | 姜撞奶 | 不符 | 第5步 | 无正确图待来源 | — |
| 330 | s4 | 姜撞奶 | 不符 | 第6步（仅红豆，缺杏仁片/桂花蜜） | 唯一源复制 | s2 |
| 330 | s6 | 姜撞奶 | 不符 | 第2步（仅生姜原料） | 唯一源复制 | s4 |
| 332 | s2 | 金汤肥牛 | 不符 | 3 | 无正确图待来源 | — |
| 332 | s6 | 金汤肥牛 | 不符 | 5 | 无正确图待来源 | — |
| 333 | s2 | 黄金糕 | 不符 | 3 | 无正确图待来源 | — |
| 334 | s1 | 公安牛肉 | 不符 | 4 | 无正确图待来源 | — |
| 335 | s2 | 宫保鸡丁 | 不符 | 1 | 唯一源复制 | s3 |
| 335 | s3 | 宫保鸡丁 | 不符 | 2 | 无正确图待来源 | — |
| 336 | s2 | 大丰收 | 不符 | 实为第3步 | 无正确图待来源 | — |
| 337 | s2 | 外婆红烧肉 | 不符 | 实为第4步 | 无正确图待来源 | — |
| 337 | s3 | 外婆红烧肉 | 不符 | 实为第5步 | 唯一源复制 | s6 |
| 337 | s5 | 外婆红烧肉 | 不符 | 实为第1步（切块） | 唯一源复制 | s3 |
| 337 | s6 | 外婆红烧肉 | 不符 | 实为第3步 | 无正确图待来源 | — |
| 338 | s3 | 西柚汁 | 不符 | 实为第1步备料 | 无正确图待来源 | — |

### batch18（14 条：唯一源复制2 / 无正确图待来源10 / 多源待判2）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 341 | s3 | 青菜粥 | 不符 | 实为第1步煮粥 | 无正确图待来源 | — |
| 348 | s3 | 糟辣鱼 | 不符 | 实为第2步煎鱼盛出 | 无正确图待来源 | — |
| 350 | s3 | 恋爱豆腐果 | 不符 | 实为第2步烤制 | 无正确图待来源 | — |
| 351 | s2 | 酸菜炒汤圆 | 不符 | 实为第3步炒酸菜 | 多源待判 | s3,s5 |
| 351 | s3 | 酸菜炒汤圆 | 不符 | 实为第2步生汤圆 | 唯一源复制 | s2 |
| 351 | s5 | 酸菜炒汤圆 | 不符 | 实为第2步炸汤圆 | 无正确图待来源 | — |
| 352 | s3 | 豆花烤鱼 | 不符 | 实为第4步煮豆芽 | 无正确图待来源 | — |
| 352 | s4 | 豆花烤鱼 | 存疑 | 实为第5步铺豆花 | 唯一源复制 | s3 |
| 355 | s4 | 锅包肉 | 不符 | 实为第3步裹糊 | 多源待判 | s5,s6,s7 |
| 355 | s5 | 锅包肉 | 不符 | 实为第4步油炸 | 无正确图待来源 | — |
| 355 | s6 | 锅包肉 | 不符 | 实为第4步复炸 | 无正确图待来源 | — |
| 355 | s7 | 锅包肉 | 不符 | 实为第4步炸好 | 无正确图待来源 | — |
| 356 | s1 | 锅烙 | 不符 | 实为第4步码放 | 无正确图待来源 | — |
| 357 | s3 | 锅巴菜 | 不符 | 实为第1步摊饼 | 无正确图待来源 | — |

### batch19（2 条：唯一源复制0 / 无正确图待来源2 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 364 | s3 | 客家卤鹅 | 不符 | 实为第2步煎鹅 | 无正确图待来源 | — |
| 375 | s3 | 老鼠粄 | 不符 | 实为第2步粄条 | 无正确图待来源 | — |

### batch20（10 条：唯一源复制2 / 无正确图待来源8 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 384 | s3 | 客家萝卜丸 | 不符 | 实为萝卜丝接近第1步 | 唯一源复制 | s5 |
| 384 | s5 | 客家萝卜丸 | 不符 | 实为炒馅接近第3步 | 无正确图待来源 | — |
| 385 | s2 | 酿苦瓜 | 存疑 | 实为切圈接近第1步 | 无正确图待来源 | — |
| 386 | s2 | 酿茄子 | 不符 | 实为切段接近第1步 | 无正确图待来源 | — |
| 387 | s2 | 客家酿蛋 | 不符 | 实为煎蛋加肉接近第3步 | 无正确图待来源 | — |
| 388 | s4 | 酿青椒 | 不符 | 实为焖煮接近第5步 | 无正确图待来源 | — |
| 390 | s2 | 客家酿豆腐 | 不符 | 实为拌馅接近第1步 | 无正确图待来源 | — |
| 393 | s3 | 薯粉饺 | 不符 | 实为擀皮接近第2步 | 无正确图待来源 | — |
| 396 | s1 | 客家黄酒鸡 | 不符 | 实为煸姜接近第2步 | 无正确图待来源 | — |
| 396 | s2 | 客家黄酒鸡 | 不符 | 实为下鸡加酒接近第3-4步 | 唯一源复制 | s1 |

### batch21（10 条：唯一源复制1 / 无正确图待来源9 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 403 | s2 | 红烧牛舌 | 不符 | 实为香料备料接近第4步 | 无正确图待来源 | — |
| 403 | s3 | 红烧牛舌 | 不符 | 实为炖煮接近第4步 | 无正确图待来源 | — |
| 404 | s3 | 清真黄焖鸡 | 不符 | 实为配料+炖煮接近第4步 | 无正确图待来源 | — |
| 406 | s1 | 酱羊肉 | 不符 | 实为焯水接近第2步 | 无正确图待来源 | — |
| 407 | s5 | 扒肉条 | 存疑 | 实为浇汁接近第6步 | 无正确图待来源 | — |
| 409 | s4 | 清真凉拌牛肉 | 存疑 | 泼油调汁接近第2步 | 无正确图待来源 | — |
| 411 | s1 | 油香 | 不符 | 实为揉面备料接近第2步 | 无正确图待来源 | — |
| 418 | s3 | 烤羊腿 | 存疑 | 成品提前属第4步 | 无正确图待来源 | — |
| 419 | s3 | 麻酱烧饼 | 不符 | 实为调酱接近第2步 | 唯一源复制 | s6 |
| 419 | s6 | 麻酱烧饼 | 不符 | 实为抹酱接近第3步 | 无正确图待来源 | — |

### batch22（1 条：唯一源复制0 / 无正确图待来源1 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 423 | s6 | 芫爆散丹 | 存疑 | 实为第7步出锅 | 无正确图待来源 | — |

### batch23（1 条：唯一源复制0 / 无正确图待来源1 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 450 | s5 | 凉拌苦瓜 | 存疑 | 接近s5/s6 | 无正确图待来源 | — |

### batch24（1 条：唯一源复制0 / 无正确图待来源1 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 464 | s1 | 黄山烧饼 Huangshan Roasted Meat Pie | 不符 | 实为第2步成馅 | 无正确图待来源 | — |

### batch25（14 条：唯一源复制2 / 无正确图待来源12 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 484 | s4 | 豆豉辣椒炒油渣 | 不符 | 下油渣，实为第5步 | 无正确图待来源 | — |
| 486 | s1 | 湖南腊肉炒笋 Hunan Smoked Bacon with Bamboo Shoots | 不符 | 煮腊肉，实为第2步 | 唯一源复制 | s4 |
| 486 | s4 | 湖南腊肉炒笋 | 不符 | 焯笋沥干，实为第1步 | 无正确图待来源 | — |
| 490 | s2 | 酱板鸭 | 不符 | 香料备料，实为第3步 | 无正确图待来源 | — |
| 491 | s2 | 口味蟹 | 不符 | 拍粉，实为第1步 | 唯一源复制 | s3 |
| 491 | s3 | 口味蟹 | 不符 | 炸蟹，实为第2步 | 无正确图待来源 | — |
| 492 | s1 | 辣椒萝卜 Hunan Spicy Pickled Radish | 不符 | 晾晒，实为第2步 | 无正确图待来源 | — |
| 492 | s3 | 辣椒萝卜 | 不符 | 拌萝卜，实为第4步 | 无正确图待来源 | — |
| 493 | s1 | 湖南蒸腊肉 Hunan Steamed Smoked Bacon | 不符 | 切片，实为第2步 | 无正确图待来源 | — |
| 494 | s1 | 酸豆角炒肉 Hunan-Style Stir-Fried Pork with Pickled Long Beans | 不符 | 炒豆角，实为第3步 | 无正确图待来源 | — |
| 495 | s1 | 攸县香干炒肉 Hunan Stir-Fried Youxian Dried Tofu with Pork | 不符 | 肉片备料，实为第2步 | 无正确图待来源 | — |
| 497 | s3 | 芙蓉鲫鱼 | 不符 | 打蛋清，实为第2步 | 无正确图待来源 | — |
| 500 | s1 | 糊汤粉 Hutang Fen (Thick Fish Noodle Soup) | 不符 | 煎鱼，实为第2步 | 无正确图待来源 | — |
| 500 | s4 | 糊汤粉 | 不符 | 捞渣，实为第3步末 | 无正确图待来源 | — |

### batch28（9 条：唯一源复制1 / 无正确图待来源8 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 546 | s1 | 老虎菜 Lao Hu Spicy Salad | 不符 | 成品，接近第4步 | 无正确图待来源 | — |
| 546 | s2 | 老虎菜 | 不符 | 第3步加生抽 | 无正确图待来源 | — |
| 547 | s4 | 老奶洋芋 | 不符 | 第2步炒酸菜 | 无正确图待来源 | — |
| 548 | s1 | 老坛酸菜炒饭 Lao Tan Pickled Veggie Fried Rice | 不符 | 第2步酸菜，前移 | 无正确图待来源 | — |
| 552 | s3 | 青菜瘦肉粥 | 不符 | 第5步下菜叶 | 无正确图待来源 | — |
| 555 | s3 | 香茅草烤鱼 | 不符 | 第2步剁香料 | 唯一源复制 | s4 |
| 555 | s4 | 香茅草烤鱼 | 不符 | 第3步拌腌料 | 无正确图待来源 | — |
| 556 | s4 | 蚝油生菜 | 不符 | 第2步焯生菜 | 无正确图待来源 | — |
| 556 | s5 | 蚝油生菜 | 不符 | 第2步摆盘 | 无正确图待来源 | — |

### batch29（27 条：唯一源复制7 / 无正确图待来源20 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 562 | s2 | 糯米鸡 | 不符 | 炖煮阶段（约第4步） | 无正确图待来源 | — |
| 564 | s3 | 深夜豪华泡面 | 不符 | 第1步下面 | 无正确图待来源 | — |
| 565 | s1 | 罗汉斋 | 不符 | 第3步起锅 | 无正确图待来源 | — |
| 565 | s2 | 罗汉斋 | 不符 | 第3步炒配菜 | 无正确图待来源 | — |
| 565 | s4 | 罗汉斋 | 不符 | 第3步调味 | 无正确图待来源 | — |
| 565 | s5 | 罗汉斋 | 不符 | 第3步补料 | 无正确图待来源 | — |
| 568 | s3 | 龙井虾仁 | 不符 | 第1步漂洗 | 无正确图待来源 | — |
| 568 | s4 | 龙井虾仁 | 不符 | 第1步漂洗 | 无正确图待来源 | — |
| 569 | s1 | 陇西腊肉 | 不符 | 他菜第2步（青椒切丁） | 无正确图待来源 | — |
| 569 | s2 | 陇西腊肉 | 不符 | 他菜第4步（拌馅） | 唯一源复制 | s1 |
| 569 | s3 | 陇西腊肉 | 不符 | 他菜第6步（包馅饼） | 无正确图待来源 | — |
| 569 | s4 | 陇西腊肉 | 不符 | 他菜第8步（烙饼） | 唯一源复制 | s2 |
| 570 | s2 | 荷叶饼 | 不符 | 第1步末（切剂） | 唯一源复制 | s3 |
| 570 | s3 | 荷叶饼 | 不符 | 第2步（刷油） | 无正确图待来源 | — |
| 573 | s1 | 莲子百合糖水 | 不符 | 第2步银耳煮制（且加陈皮） | 无正确图待来源 | — |
| 573 | s2 | 莲子百合糖水 | 不符 | 第5步（冰糖） | 唯一源复制 | s1 |
| 573 | s3 | 莲子百合糖水 | 不符 | 第4步（加百合） | 无正确图待来源 | — |
| 573 | s5 | 莲子百合糖水 | 不符 | 第4步（加莲子百合） | 唯一源复制 | s2 |
| 575 | s2 | 丝瓜炒毛豆 | 不符 | 第1步（切丝瓜） | 唯一源复制 | s3 |
| 575 | s3 | 丝瓜炒毛豆 | 不符 | 第2步（炒毛豆） | 无正确图待来源 | — |
| 576 | s2 | 丝瓜炒蛋 | 不符 | 第1步（切丝瓜） | 无正确图待来源 | — |
| 577 | s2 | 丝瓜炒肉 | 不符 | 第1步（腌肉） | 唯一源复制 | s3 |
| 577 | s3 | 丝瓜炒肉 | 不符 | 第2步（切丝瓜） | 无正确图待来源 | — |
| 578 | s1 | 丝瓜汤 | 不符 | 煎蛋（约第2步） | 无正确图待来源 | — |
| 578 | s3 | 丝瓜汤 | 不符 | 第4步（回蛋） | 无正确图待来源 | — |
| 579 | s1 | 卤煮 | 不符 | 第2步卤煮 | 无正确图待来源 | — |
| 579 | s3 | 卤煮 | 不符 | 第2步（加豆腐卤制） | 无正确图待来源 | — |

### batch30（17 条：唯一源复制2 / 无正确图待来源15 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 581 | s4 | Lychee-Rose Punch | 不符 | 糖渍罐（与 s3 同场景） | 无正确图待来源 | — |
| 583 | s1 | Malao Cake | 不符 | 第3步面粉+酵母 | 无正确图待来源 | — |
| 583 | s2 | Malao Cake | 不符 | 第4步盖盖发酵 | 无正确图待来源 | — |
| 583 | s4 | Malao Cake | 不符 | 第7步放凉切块 | 唯一源复制 | s2 |
| 584 | s3 | Mango Pudding | 不符 | 第1步泡吉利丁 | 无正确图待来源 | — |
| 585 | s3 | Mao-Style Red-Braised Pork | 不符 | 第4步加水炖煮 | 无正确图待来源 | — |
| 589 | s2 | Masterpiece Tofu Shreds Soup | 不符 | 第1步切豆腐丝 | 无正确图待来源 | — |
| 589 | s3 | Masterpiece Tofu Shreds Soup | 不符 | 第5步成品 | 无正确图待来源 | — |
| 592 | s1 | Mi Doufu (Rice Tofu Jelly) | 不符 | 第4步切块焯水 | 无正确图待来源 | — |
| 592 | s2 | Mi Doufu (Rice Tofu Jelly) | 不符 | 第5步浇头 | 无正确图待来源 | — |
| 592 | s3 | Mi Doufu (Rice Tofu Jelly) | 不符 | 第5步浇酱 | 无正确图待来源 | — |
| 592 | s4 | Mi Doufu (Rice Tofu Jelly) | 不符 | 第5步辣酱烧制 | 唯一源复制 | s1 |
| 593 | s3 | Miancha (Savory Millet Porridge) | 不符 | 第2步擀芝麻 | 无正确图待来源 | — |
| 594 | s1 | Mianxianhu (Min Nan Thin Noodle Soup) | 不符 | 第4步煮面线 | 无正确图待来源 | — |
| 595 | s2 | Mianyang Rice Noodles | 不符 | 第3步炒酱 | 无正确图待来源 | — |
| 595 | s5 | Mianyang Rice Noodles | 不符 | 第1步泡米粉 | 无正确图待来源 | — |
| 596 | s4 | Mianyang Triple Steamed Dish | 不符 | 同菜复用 s1 | 无正确图待来源 | — |

### batch31（19 条：唯一源复制5 / 无正确图待来源14 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 604 | s1 | Mount Tai Three Delicacies Soup | 不符 | 第2步备料 | 无正确图待来源 | — |
| 604 | s2 | Mount Tai Three Delicacies Soup | 不符 | 第3步下锅 | 唯一源复制 | s1 |
| 605 | s2 | Mu Shu Pork | 不符 | 第3步炒蛋 | 无正确图待来源 | — |
| 606 | s2 | Multigrain Rice | 不符 | 第3步煮好 | 无正确图待来源 | — |
| 608 | s2 | Mung Bean Paste | 不符 | 第1步淘洗 | 无正确图待来源 | — |
| 609 | s2 | Mung Bean Soup | 不符 | 第1步泡豆 | 唯一源复制 | s3 |
| 609 | s3 | Mung Bean Soup | 不符 | 第2步下锅加水 | 无正确图待来源 | — |
| 609 | s5 | Mung Bean Soup | 不符 | 第4步加冰糖 | 无正确图待来源 | — |
| 611 | s2 | Mushroom Soup | 不符 | 第1步切配 | 唯一源复制 | s3 |
| 611 | s3 | Mushroom Soup | 不符 | 第2步煸姜 | 唯一源复制 | s4 |
| 611 | s4 | Mushroom Soup | 不符 | 第3步炒菌菇 | 无正确图待来源 | — |
| 613 | s2 | Mushrooms with Rape | 不符 | 第3步炒香菇 | 无正确图待来源 | — |
| 614 | s1 | Nanjing Duck Blood and Vermicelli Soup | 不符 | 第3步煮制 | 无正确图待来源 | — |
| 614 | s3 | Nanjing Duck Blood and Vermicelli Soup | 不符 | 第2步泡粉丝 | 唯一源复制 | s1 |
| 615 | s2 | Nanjing Pan-Fried Liver | 不符 | 第3步煎炒（带水印） | 无正确图待来源 | — |
| 616 | s4 | Nanning Laoyou Rice Noodles | 不符 | 第3步下粉 | 无正确图待来源 | — |
| 618 | s4 | Ningbo Tangyuan (Sweet Rice Balls) | 不符 | 第3步搓圆 | 无正确图待来源 | — |
| 619 | s2 | Ningbo-Style Taro & Pork (Crispy Squares) | 不符 | 第1步切块 | 无正确图待来源 | — |
| 619 | s4 | Ningbo-Style Taro & Pork (Crispy Squares) | 不符 | 第5步苔菜 | 无正确图待来源 | — |

### batch32（34 条：唯一源复制3 / 无正确图待来源29 / 多源待判2）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 621 | s4 | Northeast Braised Beef with Potatoes | 存疑 | 第3步末/第4步初 | 无正确图待来源 | — |
| 622 | s1 | Northeastern Braised Beef with Radish | 不符 | 第3步香料备料 | 无正确图待来源 | — |
| 622 | s2 | Northeastern Braised Beef with Radish | 不符 | 第3步炒香料 | 无正确图待来源 | — |
| 623 | s3 | Northeast Braised Eggplant with Potatoes | 不符 | 第1步切茄子 | 无正确图待来源 | — |
| 623 | s5 | Northeast Braised Eggplant with Potatoes | 不符 | 第4步炖至软烂 | 无正确图待来源 | — |
| 624 | s4 | Northeast Braised Green Beans in Soy Sauce | 不符 | 第2步下黄豆酱 | 无正确图待来源 | — |
| 625 | s3 | Northeast Braised Assorted Medley | 不符 | 第4步合炖/第6步成品 | 无正确图待来源 | — |
| 626 | s4 | Northeast Braised Pork Bones | 不符 | 第3步炒酱（产品包装入镜） | 唯一源复制 | s5 |
| 626 | s5 | Northeast Braised Pork Bones | 不符 | 第4步炖煮 | 无正确图待来源 | — |
| 627 | s1 | Northeast Cabbage and Vermicelli Stew | 不符 | 第2步白菜下锅/备菜 | 无正确图待来源 | — |
| 627 | s3 | Northeast Cabbage and Vermicelli Stew | 不符 | 第2步炒白菜帮 | 无正确图待来源 | — |
| 628 | s5 | Northeast Cabbage Rice Wraps | 不符 | 第6步包饭 | 无正确图待来源 | — |
| 629 | s2 | Northeast Cold Tofu Skin Salad | 不符 | 第1步泡粉 | 无正确图待来源 | — |
| 629 | s3 | Northeast Cold Tofu Skin Salad | 不符 | 第5步码盘 | 无正确图待来源 | — |
| 629 | s4 | Northeast Cold Tofu Skin Salad | 不符 | 第6步淋汁 | 无正确图待来源 | — |
| 629 | s5 | Northeast Cold Tofu Skin Salad | 不符 | 第6步调味 | 唯一源复制 | s3 |
| 630 | s2 | Northeast Crudités with Soy Bean Paste | 不符 | 第3步调蘸汁 | 无正确图待来源 | — |
| 631 | s3 | Northeast Dough Drop Soup | 不符 | 第2步加汤后 | 无正确图待来源 | — |
| 632 | s1 | Northeast One-Pot Stew with Cornbread | 不符 | 第2步和面醒发 | 无正确图待来源 | — |
| 632 | s2 | Northeast One-Pot Stew with Cornbread | 不符 | 第5步加配菜 | 多源待判 | s1,s3 |
| 632 | s3 | Northeast One-Pot Stew with Cornbread | 不符 | 第2/6步擀面 | 无正确图待来源 | — |
| 632 | s4 | Northeast One-Pot Stew with Cornbread | 不符 | 第6步做面坯 | 无正确图待来源 | — |
| 632 | s5 | Northeast One-Pot Stew with Cornbread | 不符 | 第6步做面坯 | 唯一源复制 | s2 |
| 634 | s2 | Northeast Pickled Cabbage and Pork Bone Stew | 不符 | 第1步酸菜攥干 | 多源待判 | s4,s5 |
| 634 | s3 | Northeast Pickled Cabbage and Pork Bone Stew | 不符 | 第1步泡骨 | 无正确图待来源 | — |
| 634 | s4 | Northeast Pickled Cabbage and Pork Bone Stew | 不符 | 第2步冷水下锅 | 无正确图待来源 | — |
| 634 | s5 | Northeast Pickled Cabbage and Pork Bone Stew | 不符 | 第2步焯后 | 无正确图待来源 | — |
| 635 | s1 | Northeast Pickled Cabbage and Pork Belly | 不符 | 第2步煮肉 | 无正确图待来源 | — |
| 635 | s4 | Northeast Pickled Cabbage and Pork Belly | 不符 | 第3步炖煮中 | 无正确图待来源 | — |
| 636 | s4 | Northeast Pickled Cabbage, Pork Belly and Blood Sausage | 不符 | 第5步煮血肠 | 无正确图待来源 | — |
| 637 | s4 | Northeast Pickled Cabbage and Pork Hot Pot | 不符 | 第3步下肉片 | 无正确图待来源 | — |
| 638 | s5 | Northeast Shredded Potato and Pork Stir-Fry | 不符 | 第6步回锅合炒 | 无正确图待来源 | — |
| 639 | s2 | Northeast Rustic Stew | 不符 | 第4步土豆下锅 | 无正确图待来源 | — |
| 639 | s3 | Northeast Rustic Stew | 不符 | 第4步合炖 | 无正确图待来源 | — |

### batch33（21 条：唯一源复制4 / 无正确图待来源17 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 641 | s1 | Northeast Steamed Pork Belly | 不符 | 第3步切片（已切好） | 无正确图待来源 | — |
| 641 | s4 | Northeast Steamed Pork Belly | 不符 | 第3步/成品肉片（无酸菜） | 无正确图待来源 | — |
| 642 | s3 | Northeast-Style Scrambled Tofu | 不符 | 第1步捣碎豆腐 | 唯一源复制 | s4 |
| 642 | s4 | Northeast-Style Scrambled Tofu | 存疑 | 第3/4步炒豆腐（蛋液不明显） | 无正确图待来源 | — |
| 644 | s1 | Northeastern Braised Pork Ribs with Green Beans | 不符 | 第2步/炒豆角 | 无正确图待来源 | — |
| 644 | s2 | Northeastern Braised Pork Ribs with Green Beans | 不符 | 第3步煎排骨 | 唯一源复制 | s1 |
| 644 | s3 | Northeastern Braised Pork Ribs with Green Beans | 不符 | 第4步炖煮（另有胡萝卜） | 唯一源复制 | s2 |
| 647 | s1 | Northern Vegetable Corn Dumplings | 不符 | 第2步拌馅（素馅，非酸菜肉馅） | 无正确图待来源 | — |
| 647 | s3 | Northern Vegetable Corn Dumplings | 不符 | 第4步滚圆裹粉 | 无正确图待来源 | — |
| 648 | s2 | Northwest Braised Lamb with Potatoes | 不符 | 第4步加水炖煮 | 无正确图待来源 | — |
| 648 | s4 | Northwest Braised Lamb with Potatoes | 不符 | 第3步炒香料/酱 | 唯一源复制 | s2 |
| 649 | s3 | Northwest Buckwheat Hele Noodles | 不符 | 第1/2步煮面 | 无正确图待来源 | — |
| 651 | s2 | Northwestern Beef Noodle Flakes Soup | 不符 | 第1步切牛肉（非第2步备菜） | 无正确图待来源 | — |
| 652 | s3 | Northwestern Lamb and Carrot Stew | 不符 | 第4步成品装盘 | 无正确图待来源 | — |
| 653 | s3 | Oil-Splashed Noodles | 存疑 | 第2/3步装碗备料（未泼油） | 无正确图待来源 | — |
| 654 | s1 | Okra and Tofu Salad | 不符 | 第2步豆腐倒扣装盘 | 无正确图待来源 | — |
| 654 | s3 | Okra and Tofu Salad | 不符 | 第2步切秋葵 | 无正确图待来源 | — |
| 655 | s3 | Okra with Garlic Sauce | 不符 | 第4步浇汁成品（非第3步调酱） | 无正确图待来源 | — |
| 656 | s3 | Old Beijing Sugar-Flatbread | 不符 | 第4步抹酱（画面模糊） | 无正确图待来源 | — |
| 656 | s6 | Old Beijing Sugar-Flatbread | 不符 | 第7步烤熟成品（无芝麻） | 无正确图待来源 | — |
| 658 | s3 | Old Jinan Braised Pork Strips | 不符 | 第4步炒糖色 | 无正确图待来源 | — |

### batch34（25 条：唯一源复制4 / 无正确图待来源21 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 661 | s3 | Osmanthus Cake | 不符 | 第4步切块 | 无正确图待来源 | — |
| 663 | s3 | Oven-Baked Spicy Fish | 不符 | 第1步擦干鱼 | 无正确图待来源 | — |
| 663 | s6 | Oven-Baked Spicy Fish | 不符 | 第7步浇汁 | 无正确图待来源 | — |
| 664 | s3 | Oven-Roasted Chicken Legs | 不符 | 第4步烘烤（220°C/30 分） | 无正确图待来源 | — |
| 665 | s3 | Oyster Cake | 不符 | 第2步备料拼图 | 无正确图待来源 | — |
| 666 | s2 | Oyster Omelet | 不符 | 第1步清洗 | 无正确图待来源 | — |
| 667 | s2 | King Oyster Mushrooms in Oyster Sauce | 不符 | 第3步炒菇 | 无正确图待来源 | — |
| 667 | s3 | King Oyster Mushrooms in Oyster Sauce | 不符 | 第4步淋酱汁 | 唯一源复制 | s2 |
| 672 | s1 | Pan-Fried Pork Loin | 不符 | 第2步调味 | 无正确图待来源 | — |
| 673 | s2 | Pan-Fried Pork Meatballs | 不符 | 第1步拌馅 | 无正确图待来源 | — |
| 673 | s3 | Pan-Fried Pork Meatballs | 不符 | 第1步拌馅 | 无正确图待来源 | — |
| 673 | s4 | Pan-Fried Pork Meatballs | 不符 | 第1步拌馅 | 无正确图待来源 | — |
| 673 | s5 | Pan-Fried Pork Meatballs | 不符 | 第1步拌馅 | 无正确图待来源 | — |
| 673 | s6 | Pan-Fried Pork Meatballs | 不符 | 第1步拌馅 | 无正确图待来源 | — |
| 673 | s7 | Pan-Fried Pork Meatballs | 不符 | 第1步拌馅 | 无正确图待来源 | — |
| 675 | s3 | Pan-Seared Hairtail | 不符 | 第2步腌制 | 无正确图待来源 | — |
| 675 | s4 | Pan-Seared Hairtail | 不符 | 第2步加料酒腌制 | 无正确图待来源 | — |
| 676 | s3 | Pan-Seared Yellow Croaker | 不符 | 第2步拍干 | 无正确图待来源 | — |
| 676 | s4 | Pan-Seared Yellow Croaker | 不符 | 第2步扑淀粉 | 无正确图待来源 | — |
| 677 | s1 | Pao Huang Bao (Milk Custard Bun) | 不符 | 第2步调奶黄糊 | 唯一源复制 | s3 |
| 677 | s2 | Pao Huang Bao (Milk Custard Bun) | 不符 | 第4步分奶黄馅 | 唯一源复制 | s1 |
| 677 | s3 | Pao Huang Bao (Milk Custard Bun) | 不符 | 第1步和面 | 无正确图待来源 | — |
| 678 | s1 | Papaya Crucian Carp Soup | 不符 | 第2步煎鱼 | 无正确图待来源 | — |
| 680 | s2 | Paper-Thin Sweet Potato Chips | 不符 | 第1步切片 | 唯一源复制 | s3 |
| 680 | s3 | Paper-Thin Sweet Potato Chips | 不符 | 第2步油炸 | 无正确图待来源 | — |

### batch35（21 条：唯一源复制4 / 无正确图待来源17 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 681 | s3 | Peanut & Pork Trotter Soup | 不符 | 实为成品盛碗（近似第4步），无花生 | 无正确图待来源 | — |
| 684 | s2 | Peking Braised Pork Trotter | 不符 | 实为第3步（卤水加冰糖） | 无正确图待来源 | — |
| 684 | s5 | Peking Braised Pork Trotter | 不符 | 实为第6步（卤好装盘，未切片） | 无正确图待来源 | — |
| 685 | s3 | Peking Roast Duck | 不符 | 实为第2步（调糖色） | 无正确图待来源 | — |
| 685 | s4 | Peking Roast Duck | 不符 | 实为第2步（刷糖色） | 无正确图待来源 | — |
| 686 | s4 | Peking-Style Shredded Pork in Sweet Bean Sauce | 不符 | 实为第3步（调甜面酱汁） | 唯一源复制 | s5 |
| 686 | s5 | Peking-Style Shredded Pork in Sweet Bean Sauce | 不符 | 实为第4步（滑炒肉丝） | 无正确图待来源 | — |
| 687 | s1 | Peking-Style Boiled Pork | 不符 | 实为第5步（白肉切片配蘸碟） | 无正确图待来源 | — |
| 689 | s2 | Pepper Meat Flatbread | 不符 | 实为第1步（下剂） | 唯一源复制 | s3 |
| 689 | s3 | Pepper Meat Flatbread | 不符 | 实为第2步（裹芝麻） | 无正确图待来源 | — |
| 690 | s3 | Shanghai Pickled Vegetable & Yellow Croaker Soup | 不符 | 实为第2步（煎鱼） | 无正确图待来源 | — |
| 693 | s2 | Pine Nut Fish Roe Stir-fry | 不符 | 实为第6步（成品装盘） | 无正确图待来源 | — |
| 696 | s2 | Pingqiao Tofu | 不符 | 实为第1步（切豆腐片） | 无正确图待来源 | — |
| 696 | s3 | Pingqiao Tofu | 不符 | 实为第1步（豆腐切片） | 无正确图待来源 | — |
| 696 | s4 | Pingqiao Tofu | 不符 | 实为第1步（切豆腐条） | 无正确图待来源 | — |
| 697 | s4 | Sweet and Sour Pork Ribs with Plum | 不符 | 实为第3步（排骨煸炒上色） | 唯一源复制 | s5 |
| 697 | s5 | Sweet and Sour Pork Ribs with Plum | 不符 | 实为第4步（加水炖煮） | 无正确图待来源 | — |
| 698 | s3 | Plum Wine Spritzer | 不符 | 实为第2步（倒梅酒） | 无正确图待来源 | — |
| 700 | s2 | Poached Duck | 不符 | 实为第1步（抹盐酒） | 唯一源复制 | s5 |
| 700 | s3 | Poached Duck | 不符 | 实为第4步（浸煮并试腿） | 无正确图待来源 | — |
| 700 | s5 | Poached Duck | 不符 | 实为第2步（烧煮水） | 无正确图待来源 | — |

### batch36（27 条：唯一源复制5 / 无正确图待来源21 / 多源待判1）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 701 | s3 | Poached Shrimp | 不符 | 实为第4步（下虾煮制） | 无正确图待来源 | — |
| 703 | s3 | Pork and Celery Dumplings | 不符 | 实为第2步 | 唯一源复制 | s4 |
| 703 | s4 | Pork and Celery Dumplings | 不符 | 实为第3步（包前擀皮） | 无正确图待来源 | — |
| 705 | s2 | Pork Aorta Slices | 不符 | 实为第1步 | 多源待判 | s4,s5,s6 |
| 705 | s3 | Pork Aorta Slices | 不符 | 实为第1步 | 无正确图待来源 | — |
| 705 | s4 | Pork Aorta Slices | 不符 | 实为第2步 | 无正确图待来源 | — |
| 705 | s5 | Pork Aorta Slices | 不符 | 实为第2步 | 无正确图待来源 | — |
| 705 | s6 | Pork Aorta Slices | 不符 | 实为第2步（备料） | 无正确图待来源 | — |
| 706 | s2 | Pork Rib and Lotus Root Soup | 不符 | 实为第3步 | 无正确图待来源 | — |
| 707 | s2 | Pork Steamed Buns with Preserved Vegetables | 不符 | 实为第4步（和面发酵） | 无正确图待来源 | — |
| 707 | s3 | Pork Steamed Buns with Preserved Vegetables | 不符 | 实为第4步（擀皮） | 无正确图待来源 | — |
| 708 | s5 | Portuguese Egg Tart | 不符 | 实为第6步 | 无正确图待来源 | — |
| 710 | s2 | Dish Grandma Preserved Vegetable Scramble | 不符 | 实为第1步（切配） | 无正确图待来源 | — |
| 710 | s3 | Dish Grandma Preserved Vegetable Scramble | 不符 | 实为第4步 | 无正确图待来源 | — |
| 711 | s2 | Private House Style Braised Beef Brisket | 不符 | 实为第3步 | 无正确图待来源 | — |
| 712 | s2 | Private House Style Braised Jumbo Shrimp | 不符 | 实为第1步 | 唯一源复制 | s3 |
| 712 | s3 | Private House Style Braised Jumbo Shrimp | 不符 | 实为第2步（刚下锅） | 唯一源复制 | s4 |
| 712 | s4 | Private House Style Braised Jumbo Shrimp | 不符 | 实为第3步 | 无正确图待来源 | — |
| 713 | s2 | Private House Style Clay Pot Rice | 不符 | 实为第1步 | 无正确图待来源 | — |
| 714 | s3 | Private House Style Pickled Cabbage Fish | 不符 | 实为第4步 | 无正确图待来源 | — |
| 716 | s3 | Private House Style Steamed Chicken | 不符 | 实为第5–6步 | 无正确图待来源 | — |
| 717 | s2 | Private House Style Tofu | 不符 | 实为第1步 | 无正确图待来源 | — |
| 717 | s3 | Private House Style Tofu | 不符 | 实为第4步 | 无正确图待来源 | — |
| 717 | s4 | Private House Style Tofu | 不符 | 实为第5步 | 唯一源复制 | s3 |
| 719 | s3 | Pumpkin Congee | 不符 | 实为第4步 | 无正确图待来源 | — |
| 720 | s1 | Putian Braised Noodles | 不符 | 实为第2步 | 无正确图待来源 | — |
| 720 | s2 | Putian Braised Noodles | 不符 | 实为第3步 | 唯一源复制 | s1 |

### batch37（30 条：唯一源复制6 / 无正确图待来源23 / 多源待判1）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 721 | s2 | Putian Stir-Fried Meat | 不符 | 实为第4步（香菇洋葱下锅） | 唯一源复制 | s3 |
| 721 | s3 | Putian Stir-Fried Meat | 不符 | 实为第2步 | 无正确图待来源 | — |
| 721 | s4 | Putian Stir-Fried Meat | 不符 | 实为第5步 | 唯一源复制 | s2 |
| 722 | s3 | Qianjiang Crayfish | 不符 | 实为第4步（加酒） | 无正确图待来源 | — |
| 722 | s5 | Qianjiang Crayfish | 不符 | 实为第4步（下糖） | 无正确图待来源 | — |
| 723 | s3 | Qianlong Cabbage with Sesame Paste | 不符 | 实为第2步 | 唯一源复制 | s4 |
| 723 | s4 | Qianlong Cabbage with Sesame Paste | 不符 | 实为第3步 | 无正确图待来源 | — |
| 724 | s1 | Qiaojiao Beef Soup | 不符 | 实为第2步（底汤） | 唯一源复制 | s2 |
| 724 | s2 | Qiaojiao Beef Soup | 不符 | 实为第1步（焯水） | 唯一源复制 | s1 |
| 725 | s1 | Green Pepper Egg Stir-Fry | 不符 | 实为第2步 | 无正确图待来源 | — |
| 725 | s3 | Green Pepper Egg Stir-Fry | 不符 | 实为第5步 | 无正确图待来源 | — |
| 725 | s4 | Green Pepper Egg Stir-Fry | 不符 | 实为第6步 | 无正确图待来源 | — |
| 725 | s5 | Green Pepper Egg Stir-Fry | 不符 | 实为第6步 | 唯一源复制 | s3 |
| 726 | s3 | Qinghai Clay Pot Lamb | 不符 | 实为第1步 | 无正确图待来源 | — |
| 727 | s1 | Qingyan Braised Pork Trotters | 不符 | 实为第3步（备香料） | 无正确图待来源 | — |
| 727 | s5 | Qingyan Braised Pork Trotters | 不符 | 实为第4步（收汁） | 无正确图待来源 | — |
| 729 | s1 | Qixing Fish Balls | 不符 | 实为第3步 | 无正确图待来源 | — |
| 729 | s2 | Qixing Fish Balls | 不符 | 实为第4步 | 无正确图待来源 | — |
| 730 | s1 | Quanzhou Braised Noodle Soup | 不符 | 实为第6步（备虾） | 多源待判 | s2,s3 |
| 730 | s2 | Quanzhou Braised Noodle Soup | 不符 | 实为第1步（备菜不全） | 无正确图待来源 | — |
| 730 | s3 | Quanzhou Braised Noodle Soup | 不符 | 实为第1步 | 无正确图待来源 | — |
| 730 | s5 | Quanzhou Braised Noodle Soup | 不符 | 实为第6步 | 无正确图待来源 | — |
| 731 | s1 | Quanzhou Spring Rolls | 不符 | 实为第2步 | 无正确图待来源 | — |
| 731 | s4 | Quanzhou Spring Rolls | 不符 | 实为第3–4步（备料） | 无正确图待来源 | — |
| 733 | s5 | Red Bean Double-Layer Steamed Milk | 不符 | 实为第4步 | 无正确图待来源 | — |
| 734 | s4 | Red Bean Paste Bun | 不符 | 实为第3步 | 无正确图待来源 | — |
| 736 | s2 | Red Braised Pork Belly | 不符 | 实为第3步（下肉） | 无正确图待来源 | — |
| 739 | s3 | Min-Style Eel with Red Fermented Rice | 不符 | 实为第2步 | 无正确图待来源 | — |
| 740 | s2 | Min-Style Pork with Red Fermented Rice | 不符 | 实为第4步（煎肉） | 无正确图待来源 | — |
| 740 | s3 | Min-Style Pork with Red Fermented Rice | 不符 | 实为第5步 | 无正确图待来源 | — |

### batch38（24 条：唯一源复制8 / 无正确图待来源16 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 742 | s1 | Rice Cooker Braised Rice with Cured Sausage | 不符 | 实为第3步（下料） | 无正确图待来源 | — |
| 742 | s3 | Rice Cooker Braised Rice with Cured Sausage | 不符 | 实为第5步（拌饭） | 唯一源复制 | s1 |
| 745 | s2 | Electric Rice Cooker Curry Beef Brisket Rice | 不符 | 实为第1步（焯水） | 无正确图待来源 | — |
| 745 | s4 | Electric Rice Cooker Curry Beef Brisket Rice | 不符 | 实为第5步（下咖喱） | 唯一源复制 | s5 |
| 745 | s5 | Electric Rice Cooker Curry Beef Brisket Rice | 不符 | 实为第4步（炖煮） | 唯一源复制 | s4 |
| 746 | s2 | Rice Cooker Eight-Treasure Rice | 不符 | 实为第1步（米水） | 无正确图待来源 | — |
| 746 | s3 | Rice Cooker Eight-Treasure Rice | 不符 | 实为第4步（备红枣） | 无正确图待来源 | — |
| 746 | s5 | Rice Cooker Eight-Treasure Rice | 不符 | 实为第6步（脱模） | 无正确图待来源 | — |
| 747 | s2 | Rice Cooker Pork Rib Rice | 不符 | 实为第4步（煎排骨） | 唯一源复制 | s5 |
| 747 | s5 | Rice Cooker Pork Rib Rice | 不符 | 实为第2步 | 无正确图待来源 | — |
| 748 | s2 | Rice Cooker Tomato Rice | 不符 | 实为第1步（焯水） | 无正确图待来源 | — |
| 748 | s3 | Rice Cooker Tomato Rice | 不符 | 实为第1步（备菜） | 无正确图待来源 | — |
| 751 | s3 | Rock Sugar Poached Pear | 不符 | 实为第4步 | 唯一源复制 | s4 |
| 751 | s4 | Rock Sugar Poached Pear | 不符 | 实为第3步（备红枣） | 唯一源复制 | s3 |
| 752 | s2 | Rolled Thin Tofu Skin With Scallions | 不符 | 实为第3步（卷制） | 无正确图待来源 | — |
| 752 | s3 | Rolled Thin Tofu Skin With Scallions | 不符 | 实为第4步（切段装盘） | 唯一源复制 | s2 |
| 753 | s2 | Rou Jia Mo (Chinese Hamburger) | 不符 | 实为第4步（焯肉） | 无正确图待来源 | — |
| 754 | s4 | Sago Dessert with Coconut Milk | 不符 | 实为第1步（煮西米） | 无正确图待来源 | — |
| 755 | s4 | Salmon Congee | 不符 | 实为第6步（下胡萝卜） | 无正确图待来源 | — |
| 755 | s5 | Salmon Congee | 不符 | 实为第6步（撒葱花） | 无正确图待来源 | — |
| 756 | s2 | Salt and Pepper Mantis Shrimp | 不符 | 实为第4步（备小料；洋葱非配方） | 无正确图待来源 | — |
| 756 | s4 | Salt and Pepper Mantis Shrimp | 不符 | 实为第5步 | 唯一源复制 | s2 |
| 758 | s1 | Salt and Pepper Sesame Twists | 不符 | 实为第3步（成品） | 无正确图待来源 | — |
| 760 | s3 | Salt and Pepper Soft Fish Fritters | 不符 | 实为第2步 | 无正确图待来源 | — |

### batch39（32 条：唯一源复制4 / 无正确图待来源27 / 多源待判1）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 762 | s2 | Salted Egg Custard Bun (Liu Sha Bao) | 不符 | 实为第1步面团 | 无正确图待来源 | — |
| 762 | s3 | Salted Egg Custard Bun (Liu Sha Bao) | 不符 | 实为第4步包馅 | 无正确图待来源 | — |
| 763 | s2 | Salted Fish and Chicken Fried Rice | 不符 | 实为第3步炒蛋 | 无正确图待来源 | — |
| 764 | s1 | Salty Soy Milk | 不符 | 实为第3步碗底配料 | 无正确图待来源 | — |
| 765 | s3 | Sampan Seafood Congee | 不符 | 实为第1步熬粥底 | 无正确图待来源 | — |
| 765 | s4 | Sampan Seafood Congee | 不符 | 实为第2步腌鱼备料 | 无正确图待来源 | — |
| 765 | s5 | Sampan Seafood Congee | 不符 | 实为第6步配料 | 无正确图待来源 | — |
| 766 | s2 | San Bu Zhan (Non-Sticking Egg Dessert) | 不符 | 实为第1步调糊 | 无正确图待来源 | — |
| 767 | s3 | San Ji Di Pork & Liver Soup | 不符 | 实为第2步腌制 | 无正确图待来源 | — |
| 767 | s5 | San Ji Di Pork & Liver Soup | 不符 | 实为第6步下枸杞叶 | 无正确图待来源 | — |
| 768 | s2 | Satay Fillet | 不符 | 实为第1步腌制 | 无正确图待来源 | — |
| 768 | s3 | Satay Fillet | 不符 | 实为第1步腌制 | 无正确图待来源 | — |
| 769 | s1 | Satay Noodles | 不符 | 实为第2步备料 | 无正确图待来源 | — |
| 769 | s3 | Satay Noodles | 不符 | 实为第4步煮配料 | 无正确图待来源 | — |
| 770 | s3 | Sautéed Indian Lettuce with Garlic | 不符 | 实为第2步炒菜 | 无正确图待来源 | — |
| 771 | s3 | Savory Nut Oil Porridge | 不符 | 实为第2步 | 无正确图待来源 | — |
| 772 | s1 | Savory Water Jiaozi | 不符 | 实为第3步和面 | 无正确图待来源 | — |
| 772 | s2 | Savory Water Jiaozi | 不符 | 实为第3步和面 | 唯一源复制 | s5 |
| 772 | s5 | Savory Water Jiaozi | 不符 | 实为第2步炒馅 | 无正确图待来源 | — |
| 773 | s2 | Scallion Flower Roll | 不符 | 实为第1步揉面 | 无正确图待来源 | — |
| 773 | s3 | Scallion Flower Roll | 不符 | 实为第4步抹葱油 | 无正确图待来源 | — |
| 773 | s4 | Scallion Flower Roll | 不符 | 实为第5步切段 | 唯一源复制 | s3 |
| 773 | s5 | Scallion Flower Roll | 不符 | 实为第6步压花 | 唯一源复制 | s4 |
| 773 | s6 | Scallion Flower Roll | 不符 | 实为第7步蒸制 | 唯一源复制 | s5 |
| 774 | s1 | Scallion Oil Noodles | 不符 | 实为第3步面条 | 无正确图待来源 | — |
| 774 | s3 | Scallion Oil Noodles | 不符 | 实为第2步熬葱油 | 多源待判 | s1,s4 |
| 774 | s4 | Scallion Oil Noodles | 不符 | 实为第3步煮面 | 无正确图待来源 | — |
| 775 | s5 | Scallion Pancake | 不符 | 实为第6步起手 | 无正确图待来源 | — |
| 777 | s1 | Scrambled Eggs with Sichuan Chili | 不符 | 实为第2步煎蛋起手 | 无正确图待来源 | — |
| 778 | s2 | Scrambled Eggs with Onions | 不符 | 实为第3/4步起手 | 无正确图待来源 | — |
| 779 | s2 | Seafood Congee | 不符 | 实为第1步备蟹 | 无正确图待来源 | — |
| 779 | s4 | Seafood Congee | 不符 | 实为第6步配料 | 无正确图待来源 | — |

### batch40（26 条：唯一源复制6 / 无正确图待来源20 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 781 | s1 | Seasonal Fruit Platter | 不符 | 第3步摆盘（成品） | 无正确图待来源 | — |
| 781 | s2 | Seasonal Fruit Platter | 不符 | 第3步摆盘（成品） | 无正确图待来源 | — |
| 781 | s4 | Seasonal Fruit Platter | 不符 | 第3步摆盘（成品） | 无正确图待来源 | — |
| 783 | s3 | Seasoned Wood Ear Mushrooms | 不符 | 第4步调汁 | 无正确图待来源 | — |
| 784 | s2 | Seaweed and Egg Drop Soup | 不符 | 第1步海带入水 | 无正确图待来源 | — |
| 784 | s4 | Seaweed and Egg Drop Soup | 不符 | 第1步打蛋（生蛋） | 无正确图待来源 | — |
| 785 | s3 | Seaweed and Pork Rib Soup | 不符 | 第2步炖煮 | 无正确图待来源 | — |
| 786 | s2 | Seaweed and Tofu Soup | 不符 | 第1步海带备料 | 无正确图待来源 | — |
| 789 | s2 | Sesame Paste Tossed Spinach | 不符 | 第1步焯水菠菜 | 唯一源复制 | s4 |
| 789 | s3 | Sesame Paste Tossed Spinach | 不符 | 第4步装盘 | 无正确图待来源 | — |
| 789 | s4 | Sesame Paste Tossed Spinach | 不符 | 第2步调酱 | 唯一源复制 | s3 |
| 791 | s4 | Sesame Sauce Cold Noodles | 不符 | 第5/6步装碗拌面 | 无正确图待来源 | — |
| 791 | s5 | Sesame Sauce Cold Noodles | 不符 | 第6步拌面 | 唯一源复制 | s4 |
| 794 | s3 | Shaanxi Coarse Grain Polenta (Jiao Tuan) | 不符 | 第1步调面糊 | 无正确图待来源 | — |
| 796 | s2 | Shaanxi Hand-Pulled Noodles with Hot Oil | 不符 | 第1步面团松弛抹油 | 唯一源复制 | s3 |
| 796 | s3 | Shaanxi Hand-Pulled Noodles with Hot Oil | 不符 | 第2步扯面下锅 | 唯一源复制 | s4 |
| 796 | s4 | Shaanxi Hand-Pulled Noodles with Hot Oil | 不符 | 第3步铺料 | 无正确图待来源 | — |
| 797 | s4 | Shaanxi Minced Meat Noodles | 不符 | 第2步备料 | 无正确图待来源 | — |
| 797 | s5 | Shaanxi Minced Meat Noodles | 不符 | 第6/7步炖煮 | 无正确图待来源 | — |
| 797 | s6 | Shaanxi Minced Meat Noodles | 不符 | 第7步煮面 | 唯一源复制 | s5 |
| 798 | s1 | Shaanxi Spicy Sour Soup Dumplings | 不符 | 第4步调汤底 | 无正确图待来源 | — |
| 798 | s2 | Shaanxi Spicy Sour Soup Dumplings | 不符 | 第4步调汤底 | 无正确图待来源 | — |
| 798 | s3 | Shaanxi Spicy Sour Soup Dumplings | 不符 | 第4步调汤底 | 无正确图待来源 | — |
| 799 | s2 | Shandong Braised Lamb with Scallion Sauce | 不符 | 第3步煎葱段 | 无正确图待来源 | — |
| 799 | s4 | Shandong Braised Lamb with Scallion Sauce | 不符 | 第5步下肉炖煮 | 无正确图待来源 | — |
| 800 | s2 | Shandong Braised Pork Belly | 不符 | 第1步焯水后捞出 | 无正确图待来源 | — |

### batch41（22 条：唯一源复制3 / 无正确图待来源19 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 801 | s2 | Shandong Braised Pork Tendon with Scallion | 不符 | 第1步切蹄筋 | 无正确图待来源 | — |
| 801 | s4 | Shandong Braised Pork Tendon with Scallion | 不符 | 第1步焯水 | 无正确图待来源 | — |
| 801 | s5 | Shandong Braised Pork Tendon with Scallion | 不符 | 第3步煎葱段 | 唯一源复制 | s6 |
| 801 | s6 | Shandong Braised Pork Tendon with Scallion | 不符 | 第5步蹄筋炖煮 | 无正确图待来源 | — |
| 802 | s3 | Shandong Braised Sea Cucumber with Scallion | 不符 | 第1步焯海参 | 无正确图待来源 | — |
| 802 | s4 | Shandong Braised Sea Cucumber with Scallion | 不符 | 第2步煎葱段 | 无正确图待来源 | — |
| 804 | s3 | Shandong-Style Chilled Crown Daisy | 不符 | 第4步装盘撒料 | 无正确图待来源 | — |
| 805 | s6 | Shandong Crispy Stew Pot | 不符 | 第4步铺白菜叶 | 无正确图待来源 | — |
| 806 | s2 | Shandong Fermented Fish Slices | 不符 | 第4步汆鱼片 | 无正确图待来源 | — |
| 806 | s5 | Shandong Fermented Fish Slices | 不符 | 第3步调糟卤汁 | 无正确图待来源 | — |
| 806 | s6 | Shandong Fermented Fish Slices | 不符 | 第7步鱼片裹汁 | 无正确图待来源 | — |
| 808 | s2 | Shandong Diced Pork in Fermented Bean Sauce | 不符 | 第3步炒肉丁 | 无正确图待来源 | — |
| 808 | s3 | Shandong Diced Pork in Fermented Bean Sauce | 不符 | 第4步裹酱 | 唯一源复制 | s2 |
| 811 | s2 | Shandong Sweet and Sour Carp | 不符 | 第1步腌制 | 无正确图待来源 | — |
| 812 | s3 | Shandong-Style Tomato Egg Drop Soup | 不符 | 第4步淋蛋 | 无正确图待来源 | — |
| 814 | s1 | Shandong-Style Vinegar-Glazed Bean Sprouts | 不符 | 第2步爆香 | 无正确图待来源 | — |
| 814 | s2 | Shandong-Style Vinegar-Glazed Bean Sprouts | 不符 | 第3步下豆芽 | 唯一源复制 | s1 |
| 816 | s2 | Shanghai Braised Pork Belly | 不符 | 第1步焯煮 | 无正确图待来源 | — |
| 816 | s3 | Shanghai Braised Pork Belly | 不符 | 第4步加盖炸 | 无正确图待来源 | — |
| 816 | s5 | Shanghai Braised Pork Belly | 不符 | 第4步炸后浸水 | 无正确图待来源 | — |
| 818 | s3 | Shanghai Braised Pork with Tofu Knots | 不符 | 第4步加酱油水炖 | 无正确图待来源 | — |
| 820 | s3 | Shanghai Crispy Fried Noodles | 不符 | 第2步煎面饼 | 无正确图待来源 | — |

### batch42（34 条：唯一源复制8 / 无正确图待来源25 / 多源待判1）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 821 | s2 | Shanghai-Style Crucian Carp with Shredded Radish Soup | 不符 | 第1步备料 | 唯一源复制 | s3 |
| 821 | s3 | Shanghai-Style Crucian Carp with Shredded Radish Soup | 不符 | 第2步煎鱼 | 无正确图待来源 | — |
| 821 | s4 | Shanghai-Style Crucian Carp with Shredded Radish Soup | 不符 | 第5步调味 | 无正确图待来源 | — |
| 824 | s1 | Shanghai Meat Mooncake | 不符 | 第4步面团静置 | 唯一源复制 | s3 |
| 824 | s2 | Shanghai Meat Mooncake | 不符 | 第5步下剂 | 无正确图待来源 | — |
| 824 | s3 | Shanghai Meat Mooncake | 不符 | 第1–2步拌馅 | 无正确图待来源 | — |
| 824 | s6 | Shanghai Meat Mooncake | 不符 | 第5步包馅 | 无正确图待来源 | — |
| 825 | s4 | Shanghai-Style Poached Mutton | 不符 | 第2步焯水撇沫 | 无正确图待来源 | — |
| 825 | s5 | Shanghai-Style Poached Mutton | 不符 | 第6步蘸汁装盘 | 无正确图待来源 | — |
| 826 | s2 | Shanghai Pork Intestines with Clover Sprouts | 不符 | 第1步切圈 | 无正确图待来源 | — |
| 826 | s3 | Shanghai Pork Intestines with Clover Sprouts | 不符 | 第4步调味焖煮 | 无正确图待来源 | — |
| 826 | s6 | Shanghai Pork Intestines with Clover Sprouts | 不符 | 第5步炒草头 | 无正确图待来源 | — |
| 827 | s1 | Shanghai Potstickers | 不符 | 第2步面团 | 唯一源复制 | s4 |
| 827 | s3 | Shanghai Potstickers | 不符 | 第2步下剂 | 唯一源复制 | s5 |
| 827 | s4 | Shanghai Potstickers | 不符 | 第1步拌馅 | 无正确图待来源 | — |
| 827 | s5 | Shanghai Potstickers | 不符 | 第3步包制 | 无正确图待来源 | — |
| 829 | s4 | Shanghai Smoked Fish | 不符 | 第3步熬卤 | 无正确图待来源 | — |
| 829 | s6 | Shanghai Smoked Fish | 不符 | 第5步炸后沥油 | 无正确图待来源 | — |
| 831 | s2 | Shanghai Soy Sauce Duck | 不符 | 第3步煸香料 | 唯一源复制 | s3 |
| 831 | s3 | Shanghai Soy Sauce Duck | 不符 | 第2步煎鸭 | 多源待判 | s2,s4 |
| 831 | s4 | Shanghai Soy Sauce Duck | 不符 | 第3步下香料 | 唯一源复制 | s5 |
| 831 | s5 | Shanghai Soy Sauce Duck | 不符 | 第4步下冰糖 | 无正确图待来源 | — |
| 832 | s3 | Shanghai Spicy Minced Pork Noodles | 不符 | 第1步腌制 | 无正确图待来源 | — |
| 832 | s4 | Shanghai Spicy Minced Pork Noodles | 不符 | 第2–3步炒肉 | 无正确图待来源 | — |
| 832 | s6 | Shanghai Spicy Minced Pork Noodles | 不符 | 第5步收汁 | 无正确图待来源 | — |
| 833 | s5 | Shanghai-Style Stuffed Eight-Treasure Duck | 不符 | 第2步切配料 | 唯一源复制 | s8 |
| 833 | s7 | Shanghai-Style Stuffed Eight-Treasure Duck | 不符 | 第4步拌馅 | 无正确图待来源 | — |
| 833 | s8 | Shanghai-Style Stuffed Eight-Treasure Duck | 不符 | 第5步填馅 | 无正确图待来源 | — |
| 834 | s2 | Shanghai-Style Pork Chop Noodles | 不符 | 第3步拍粉蘸蛋 | 无正确图待来源 | — |
| 835 | s6 | Shanghai Sweet and Sour Pork Ribs | 不符 | 第5步收汁 | 无正确图待来源 | — |
| 836 | s6 | Shanghai Vegetable Rice | 不符 | 第4步加水煮饭 | 无正确图待来源 | — |
| 837 | s4 | Shanghai Xiaolongbao | 不符 | 第3步包制 | 无正确图待来源 | — |
| 838 | s5 | Shanghai Yellow Croaker Noodles | 不符 | 第2–3步 | 唯一源复制 | s6 |
| 838 | s6 | Shanghai Yellow Croaker Noodles | 不符 | 第5步煮汤 | 无正确图待来源 | — |

### batch43（13 条：唯一源复制1 / 无正确图待来源12 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 841 | s2 | Shaoxing Three Fresh Delicacies | 不符 | 第3步下丸子 | 无正确图待来源 | — |
| 841 | s4 | Shaoxing Three Fresh Delicacies | 不符 | 第3步煮鱼丸 | 无正确图待来源 | — |
| 842 | s2 | Shaoxing Wine Poached Chicken | 不符 | 第1步煮鸡 | 无正确图待来源 | — |
| 842 | s3 | Shaoxing Wine Poached Chicken | 不符 | 第4步放鸡入碗（未见卤汁） | 无正确图待来源 | — |
| 842 | s4 | Shaoxing Wine Poached Chicken | 不符 | 第6步装盘 | 唯一源复制 | s3 |
| 842 | s5 | Shaoxing Wine Poached Chicken | 不符 | 第6步装盘 | 无正确图待来源 | — |
| 847 | s3 | Shredded Pork With Green Pepper | 不符 | 第4步炒青椒丝 | 无正确图待来源 | — |
| 849 | s4 | Shredded Potato With Green Pepper | 不符 | 第3步加青椒丝 | 无正确图待来源 | — |
| 850 | s2 | Shredded Potato Wraps | 不符 | 第1步烙饼 | 无正确图待来源 | — |
| 851 | s2 | Shrimp and Crab Roe Soup Dumplings | 不符 | 第4步面团 | 无正确图待来源 | — |
| 853 | s2 | Shrimp Paste | 不符 | 第1步剁虾 | 无正确图待来源 | — |
| 856 | s3 | Shrimp Siu Mai | 不符 | 第2步包烧卖 | 无正确图待来源 | — |
| 860 | s2 | Sichuan Boiled Pork Kidneys | 不符 | 第1步腰片处理腌制 | 无正确图待来源 | — |

### batch44（23 条：唯一源复制6 / 无正确图待来源17 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 861 | s2 | Sichuan Boiled Pork Slices | 不符 | 第3步炒豆瓣酱 | 无正确图待来源 | — |
| 861 | s3 | Sichuan Boiled Pork Slices | 不符 | 第4步下肉片煮制 | 唯一源复制 | s2 |
| 862 | s3 | Sichuan Broad Bean Paste Fish | 不符 | 第2步煎鱼 | 唯一源复制 | s4 |
| 862 | s4 | Sichuan Broad Bean Paste Fish | 不符 | 第3步炒豆瓣酱 | 无正确图待来源 | — |
| 865 | s2 | Sichuan Chili-Shredded Taro | 不符 | 第5步铺剁椒酱 | 无正确图待来源 | — |
| 865 | s3 | Sichuan Chili-Shredded Taro | 不符 | 第6步撒葱花淋油 | 无正确图待来源 | — |
| 865 | s4 | Sichuan Chili-Shredded Taro | 不符 | 第6步成品近景 | 无正确图待来源 | — |
| 867 | s1 | Sichuan-Style Cold Pork Ears | 不符 | 第5步拌菜备料 | 无正确图待来源 | — |
| 868 | s2 | Sichuan-Style Cold Pork Kidney | 不符 | 第1步改刀 | 唯一源复制 | s3 |
| 868 | s3 | Sichuan-Style Cold Pork Kidney | 不符 | 第2步浸泡去腥 | 无正确图待来源 | — |
| 869 | s2 | Sichuan Couples' Sliced Beef and Ox Offal | 不符 | 第1步煮制 | 无正确图待来源 | — |
| 869 | s4 | Sichuan Couples' Sliced Beef and Ox Offal | 不符 | 第3步调红油汁 | 无正确图待来源 | — |
| 870 | s1 | Sichuan Garlic Pork Rolls | 不符 | 第2步焯水 | 无正确图待来源 | — |
| 871 | s1 | Sichuan Mapo Tofu | 不符 | 第2步炒豆瓣酱 | 无正确图待来源 | — |
| 872 | s2 | Sichuan-Style Minced Pork Eggplant | 不符 | 第1步切茄条 | 唯一源复制 | s6 |
| 872 | s3 | Sichuan-Style Minced Pork Eggplant | 不符 | 第1步盐腌 | 无正确图待来源 | — |
| 872 | s4 | Sichuan-Style Minced Pork Eggplant | 不符 | 第1步盐腌 | 无正确图待来源 | — |
| 872 | s5 | Sichuan-Style Minced Pork Eggplant | 不符 | 第6步勾芡 | 无正确图待来源 | — |
| 872 | s6 | Sichuan-Style Minced Pork Eggplant | 不符 | 第2步煎炒茄条 | 唯一源复制 | s5 |
| 876 | s4 | Sichuan Pepper Chicken | 不符 | 第1步腌鸡 | 无正确图待来源 | — |
| 879 | s2 | Sichuan Skewers Hot Pot (Chuan Chuan Xiang) | 不符 | 第3步煮串 | 无正确图待来源 | — |
| 880 | s2 | Sichuan Sliced Pork with Garlic Sauce | 不符 | 第4步蒜泥红油汁 | 无正确图待来源 | — |
| 880 | s4 | Sichuan Sliced Pork with Garlic Sauce | 不符 | 第5步浇汁成品 | 唯一源复制 | s2 |

### batch45（14 条：唯一源复制2 / 无正确图待来源12 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 882 | s2 | Sichuan-Style Sour and Spicy Lotus Root Cubes | 不符 | 第3步炒藕丁/加青红椒 | 无正确图待来源 | — |
| 883 | s3 | Sichuan Spiced Pork Intestines | 不符 | 第4步炒香料 | 无正确图待来源 | — |
| 884 | s1 | Sichuan Spicy Dry Pot | 不符 | 第2步处理虾 | 唯一源复制 | s3 |
| 884 | s3 | Sichuan Spicy Dry Pot | 不符 | 第1步藕片焯水 | 唯一源复制 | s4 |
| 884 | s4 | Sichuan Spicy Dry Pot | 不符 | 第3步炒香料 | 无正确图待来源 | — |
| 885 | s3 | Sichuan Spicy Numb Jelly Noodles | 不符 | 第1步切/刮凉粉条 | 无正确图待来源 | — |
| 886 | s1 | Sichuan Spicy Sweet Potato Noodles | 不符 | 第3步调料底 | 无正确图待来源 | — |
| 886 | s2 | Sichuan Spicy Sweet Potato Noodles | 不符 | 第3步调酸辣汁 | 无正确图待来源 | — |
| 886 | s4 | Sichuan Spicy Sweet Potato Noodles | 不符 | 第5步煮好的粉条 | 无正确图待来源 | — |
| 889 | s2 | Sichuan Vine Pepper Fish | 不符 | 第1步腌鱼片上浆 | 无正确图待来源 | — |
| 889 | s4 | Sichuan Vine Pepper Fish | 不符 | 第5步装盆 | 无正确图待来源 | — |
| 893 | s3 | Signature Spicy Crab | 不符 | 第2步炸蟹 | 无正确图待来源 | — |
| 893 | s5 | Signature Spicy Crab | 不符 | 第6步加水 | 无正确图待来源 | — |
| 898 | s5 | Sizzling Double Crisp | 不符 | 第 6 步大火快炒（非第 5 步焯水） | 无正确图待来源 | — |

### batch46（25 条：唯一源复制12 / 无正确图待来源13 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 901 | s3 | Sizzling Pork Kidney | 不符 | 第2步改刀 | 唯一源复制 | s6 |
| 901 | s4 | Sizzling Pork Kidney | 不符 | 第2步改刀 | 无正确图待来源 | — |
| 901 | s6 | Sizzling Pork Kidney | 不符 | 第3步腌制 | 无正确图待来源 | — |
| 902 | s3 | Sizzling Pork Kidneys | 不符 | 第5步焯水 | 无正确图待来源 | — |
| 902 | s4 | Sizzling Pork Kidneys | 不符 | 第6步爆炒 | 无正确图待来源 | — |
| 902 | s5 | Sizzling Pork Kidneys | 不符 | 第6步爆炒 | 唯一源复制 | s3 |
| 903 | s2 | Sizzling Shrimp | 不符 | 第3步备料 | 唯一源复制 | s4 |
| 903 | s3 | Sizzling Shrimp | 不符 | 第4步调汁 | 唯一源复制 | s2 |
| 903 | s4 | Sizzling Shrimp | 不符 | 第2步油炸 | 唯一源复制 | s3 |
| 904 | s1 | Sizzling Shrimp With Vermicelli Casserole | 不符 | 第3步铺粉丝 | 无正确图待来源 | — |
| 904 | s3 | Sizzling Shrimp With Vermicelli Casserole | 不符 | 第4步浇汁 | 唯一源复制 | s1 |
| 904 | s4 | Sizzling Shrimp With Vermicelli Casserole | 不符 | 第5步收汁撒葱 | 唯一源复制 | s3 |
| 905 | s2 | Sliced Kidney in Yuxiang Sauce | 不符 | 第1步腌制腰丝 | 无正确图待来源 | — |
| 908 | s2 | Smoked Tofu with Chinese Kalimeris | 不符 | 第1步切碎香干 | 无正确图待来源 | — |
| 910 | s2 | Smooth Scrambled Eggs with Shrimp | 不符 | 第3步炒虾仁 | 无正确图待来源 | — |
| 911 | s2 | Soft-Boiled Egg | 不符 | 第3步敲蛋 | 唯一源复制 | s3 |
| 911 | s3 | Soft-Boiled Egg | 不符 | 第2步煮蛋 | 唯一源复制 | s2 |
| 913 | s4 | Soup Dumplings | 不符 | 第1步和面 | 无正确图待来源 | — |
| 913 | s5 | Soup Dumplings | 不符 | 第1步醒面 | 无正确图待来源 | — |
| 915 | s2 | Southern Shandong Jianbing | 不符 | 第3步卷饼 | 唯一源复制 | s3 |
| 915 | s3 | Southern Shandong Jianbing | 不符 | 第2步摊饼 | 唯一源复制 | s2 |
| 916 | s2 | Soy-Braised Eggplant | 不符 | 第3步煎炒 | 无正确图待来源 | — |
| 917 | s1 | Soy Sauce Fried Rice | 不符 | 第2步炒蛋 | 无正确图待来源 | — |
| 917 | s2 | Soy Sauce Fried Rice | 不符 | 第3步炒饭 | 唯一源复制 | s1 |
| 920 | s4 | Spicy Baby Fish | 不符 | 第2步煎鱼 | 无正确图待来源 | — |

### batch47（11 条：唯一源复制1 / 无正确图待来源10 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 921 | s3 | Spicy Blood Curd & Beef Stew | 不符 | 第6步炸辣椒 | 无正确图待来源 | — |
| 923 | s3 | Spicy Crayfish | 不符 | 第2步爆炒 | 无正确图待来源 | — |
| 925 | s1 | Spicy Mantis Shrimp | 不符 | 第2步备料 | 无正确图待来源 | — |
| 925 | s2 | Spicy Mantis Shrimp | 不符 | 第4步爆炒 | 唯一源复制 | s1 |
| 925 | s3 | Spicy Mantis Shrimp | 不符 | 第4步翻炒 | 无正确图待来源 | — |
| 926 | s2 | Spicy Minced Pork Noodles (Zhazha Mian) | 不符 | 第3步成品面 | 无正确图待来源 | — |
| 933 | s2 | Spicy Young Chicken With Green Pepper | 不符 | 第4步下青椒 | 无正确图待来源 | — |
| 933 | s3 | Spicy Young Chicken With Green Pepper | 不符 | 第4步下青椒 | 无正确图待来源 | — |
| 936 | s2 | Steamed Baby Chinese Cabbage with Vermicelli and Garlic | 不符 | 第1步炒蒜蓉 | 无正确图待来源 | — |
| 939 | s2 | Steamed Chicken Breast | 不符 | 第1步腌制 | 无正确图待来源 | — |
| 940 | s3 | Steamed Chicken with Mushrooms Rice | 不符 | 第1步香菇 | 无正确图待来源 | — |

### batch48（20 条：唯一源复制6 / 无正确图待来源14 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 944 | s4 | Steamed Egg Custard | 不符 | 实为第3步撇浮沫，非覆保鲜膜 | 唯一源复制 | s5 |
| 944 | s5 | Steamed Egg Custard | 不符 | 实为第4步覆保鲜膜，非蒸好蛋羹 | 无正确图待来源 | — |
| 945 | s3 | Steamed Egg Custard with Shrimp | 不符 | 第5步放虾 | 无正确图待来源 | — |
| 948 | s4 | Steamed Fish Head with Sichuan Chili | 不符 | 第2步炒剁椒酱，非蒸鱼头 | 无正确图待来源 | — |
| 948 | s5 | Steamed Fish Head with Sichuan Chili | 不符 | 第3–4步蒸鱼头，非泼油淋豉油 | 无正确图待来源 | — |
| 949 | s1 | Steamed Grouper | 不符 | 姜葱备料，非处理鱼；切鱼帧为 s2 | 唯一源复制 | s2 |
| 949 | s2 | Steamed Grouper | 不符 | 实为第1步开背改刀，非抹盐酒腌鱼 | 唯一源复制 | s1 |
| 949 | s5 | Steamed Grouper | 不符 | 实为第6步调蒸鱼豉油，非铺新葱姜红椒丝 | 无正确图待来源 | — |
| 950 | s2 | Steamed Hilsa Shad | 不符 | 第3步垫葱放鱼 | 无正确图待来源 | — |
| 950 | s3 | Steamed Hilsa Shad | 不符 | 第5步铺葱姜，非铺火腿笋片香菇 | 唯一源复制 | s2 |
| 950 | s4 | Steamed Hilsa Shad | 不符 | 第5步淋豉油 | 无正确图待来源 | — |
| 951 | s3 | Steamed Lamb with Rice Flour | 不符 | 第2步裹粉，非土豆垫底 | 无正确图待来源 | — |
| 951 | s4 | Steamed Lamb with Rice Flour | 不符 | 第2步裹粉，非蒸制 | 无正确图待来源 | — |
| 952 | s3 | Steamed Layered Oil Cake | 不符 | 第2步抹油撒糖，非入笼铺红枣 | 唯一源复制 | s4 |
| 952 | s4 | Steamed Layered Oil Cake | 不符 | 第3步铺红枣，非蒸熟切块 | 无正确图待来源 | — |
| 953 | s3 | Steamed Leavened Cake | 不符 | 第2步同一图（成品蛋糕） | 无正确图待来源 | — |
| 954 | s3 | Steamed Lotus Root with Rice Flour | 不符 | 同第2步，非撒葱花成品 | 无正确图待来源 | — |
| 956 | s3 | Steamed Mantis Shrimp | 不符 | 第2步蒸熟装盘，非铺姜葱淋豉油 | 无正确图待来源 | — |
| 960 | s3 | Steamed Pork Ribs with Rice Flour | 不符 | 第1步腌排骨，非裹粉 | 唯一源复制 | s4 |
| 960 | s4 | Steamed Pork Ribs with Rice Flour | 不符 | 第3步裹粉，非红薯垫底蒸 | 无正确图待来源 | — |

### batch49（20 条：唯一源复制6 / 无正确图待来源14 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 961 | s4 | Steamed Pork Ribs with Sichuan Chili | 不符 | 已装碗待蒸，非上锅蒸18分钟；实为第3步装碗 | 唯一源复制 | s5 |
| 961 | s5 | Steamed Pork Ribs with Sichuan Chili | 不符 | 成品（第4步蒸制结果），非撒葱花淋热油 | 无正确图待来源 | — |
| 962 | s2 | Steamed Pork with Rice Flour | 不符 | 实为第3步裹蒸肉粉 | 无正确图待来源 | — |
| 962 | s3 | Steamed Pork with Rice Flour | 不符 | 实为第1步加酱腌拌 | 唯一源复制 | s2 |
| 962 | s5 | Steamed Pork with Rice Flour | 不符 | 成品（第6步结果），非上锅蒸65分钟 | 无正确图待来源 | — |
| 965 | s3 | Steamed Scallops with Garlic | 不符 | 实为第2步铺蒜蓉待蒸，非葱花泼油 | 无正确图待来源 | — |
| 966 | s2 | Steamed Scallops with Garlic and Vermicelli | 不符 | 蒜末，非泡粉丝铺壳；实为第3步蒜蓉 | 唯一源复制 | s4 |
| 966 | s4 | Steamed Scallops with Garlic and Vermicelli | 不符 | 粉丝，非扇贝肉回壳淋蒜蓉；实为第2步粉丝 | 无正确图待来源 | — |
| 967 | s2 | Steamed Shrimp with Garlic and Vermicelli | 不符 | 实为第1步摆盘，非蒜蓉酱 | 唯一源复制 | s3 |
| 967 | s3 | Steamed Shrimp with Garlic and Vermicelli | 不符 | 实为第2步调蒜蓉酱，非蒸6分钟+葱花泼油 | 无正确图待来源 | — |
| 968 | s2 | Steamed Swimming Crab | 不符 | 实为第3步蘸料料头，第2步蒸蟹一点未出现 | 唯一源复制 | s3 |
| 968 | s3 | Steamed Swimming Crab | 不符 | 实为第2步蒸蟹成品，非切姜调蘸汁 | 唯一源复制 | s2 |
| 970 | s6 | Steamed Turbot | 不符 | 实为第5步加葱花淋豉油，非泼热油 | 无正确图待来源 | — |
| 973 | s2 | Steamed Wuchang Fish | 不符 | 实为第1步改刀 | 无正确图待来源 | — |
| 973 | s3 | Steamed Wuchang Fish | 不符 | 实为第1步腌鱼，非上锅蒸8分钟 | 无正确图待来源 | — |
| 974 | s3 | Sticky Rice Lotus Root in Honey Syrup | 不符 | 实为第2步牙签固定藕盖，非高压锅加糖水 | 无正确图待来源 | — |
| 974 | s6 | Sticky Rice Lotus Root in Honey Syrup | 不符 | 实为第5步切片，非熬糖汁淋蜜撒桂花 | 无正确图待来源 | — |
| 975 | s3 | Stinky Tofu | 不符 | 实为第4步油炸，非调芝麻酱 | 无正确图待来源 | — |
| 977 | s2 | Stir-Fried Broccoli | 不符 | 实为第3步爆香蒜末，非焯水 | 无正确图待来源 | — |
| 979 | s2 | Stir-Fried Celery & Shredded Pork | 不符 | 实为第1步上浆腌肉，非切芹菜焯水 | 无正确图待来源 | — |

### batch50（19 条：唯一源复制5 / 无正确图待来源14 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 981 | s2 | Stir-Fried Chicken Gizzards and Heart | 不符 | 实为第1步切鸡杂，未见腌拌 | 唯一源复制 | s3 |
| 981 | s3 | Stir-Fried Chicken Gizzards and Heart | 不符 | 实为第2步腌拌，非焯水 | 无正确图待来源 | — |
| 981 | s4 | Stir-Fried Chicken Gizzards and Heart | 不符 | 实为第5步下鸡杂快炒（非焯水） | 无正确图待来源 | — |
| 981 | s5 | Stir-Fried Chicken Gizzards and Heart | 不符 | 实为第6步加青椒同炒 | 唯一源复制 | s4 |
| 982 | s2 | Stir-Fried Baby Chinese Cabbage | 不符 | 实为第1步洗菜分叶 | 无正确图待来源 | — |
| 984 | s2 | Stir-Fried Chinese Sausage with Garlic Chives | 不符 | 实为第3步煸炒腊肉 | 无正确图待来源 | — |
| 984 | s3 | Stir-Fried Chinese Sausage with Garlic Chives | 不符 | 实为第4步加姜蒜辣椒 | 唯一源复制 | s2 |
| 985 | s3 | Stir-Fried Chinese Yam | 不符 | 实为第4步山药下锅 | 无正确图待来源 | — |
| 985 | s5 | Stir-Fried Chinese Yam | 不符 | 实为第6步装盘撒葱花 | 无正确图待来源 | — |
| 990 | s2 | Stir-Fried Cucumber With Scrambled Eggs | 不符 | 实为第4步单炒黄瓜 | 无正确图待来源 | — |
| 990 | s3 | Stir-Fried Cucumber With Scrambled Eggs | 不符 | 实为第5步蛋回锅加盐 | 无正确图待来源 | — |
| 990 | s5 | Stir-Fried Cucumber With Scrambled Eggs | 不符 | 实为第1步切黄瓜 | 唯一源复制 | s3 |
| 992 | s4 | Stir-Fried Eel Fillets | 不符 | 实为第3步鳝节入锅翻炒 | 无正确图待来源 | — |
| 993 | s4 | Stir-Fried Eggs with Chinese Chives | 不符 | 实为第5步蛋回锅与韭菜同炒 | 无正确图待来源 | — |
| 994 | s3 | Stir-Fried Fresh Razor Clams | 不符 | 实为第2步清理蛏肉 | 无正确图待来源 | — |
| 995 | s2 | Stir-Fried Hongshan Cabbage with Cured Pork | 不符 | 实为第1步切腊肉 | 唯一源复制 | s3 |
| 995 | s3 | Stir-Fried Hongshan Cabbage with Cured Pork | 不符 | 实为第2步加生抽续炒 | 无正确图待来源 | — |
| 996 | s5 | Stir-Fried Instant Noodles | 不符 | 实为第4步煎香肠，非回锅蛋 | 无正确图待来源 | — |
| 998 | s3 | Stir-Fried Lotus Root Slices | 不符 | 成品装盘，实为第4步结果 | 无正确图待来源 | — |

### batch51（26 条：唯一源复制9 / 无正确图待来源17 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 1001 | s2 | Stir-Fried Okra with Eggs | 不符 | 实为第3步蛋回锅合炒调味 | 无正确图待来源 | — |
| 1002 | s2 | Stir-Fried Pea Shoots | 不符 | 实为第3步下豆苗 | 无正确图待来源 | — |
| 1002 | s3 | Stir-Fried Pea Shoots | 不符 | 成品装盘，实为第4步 | 唯一源复制 | s2 |
| 1003 | s2 | Stir-Fried Pork with Carrots | 不符 | 实为第3步炒肉下蒜辣 | 无正确图待来源 | — |
| 1003 | s3 | Stir-Fried Pork with Carrots | 不符 | 实为第4步加胡萝卜 | 唯一源复制 | s2 |
| 1003 | s4 | Stir-Fried Pork with Carrots | 不符 | 实为第5步加蚝油调味 | 唯一源复制 | s3 |
| 1003 | s5 | Stir-Fried Pork with Carrots | 不符 | 实为第6步加葱段出锅 | 唯一源复制 | s4 |
| 1004 | s2 | Stir-Fried Pork With Celtuce | 不符 | 实为第1步切莴笋 | 唯一源复制 | s4 |
| 1004 | s3 | Stir-Fried Pork With Celtuce | 不符 | 实为第1步撒盐腌莴笋 | 无正确图待来源 | — |
| 1004 | s4 | Stir-Fried Pork With Celtuce | 不符 | 实为第2步炒肉片 | 无正确图待来源 | — |
| 1005 | s2 | Stir-Fried Pork with Garlic Scapes | 不符 | 成品装盘，实为第3步 | 无正确图待来源 | — |
| 1006 | s2 | Stir-Fried Pork Jowl with Fish Mint (Zhe'ergen) | 不符 | 实为第3步干煸腊肉 | 无正确图待来源 | — |
| 1006 | s3 | Stir-Fried Pork Jowl with Fish Mint (Zhe'ergen) | 不符 | 实为第4步加折耳根合炒 | 唯一源复制 | s2 |
| 1007 | s3 | Stir-Fried Pork Liver | 不符 | 实为第2步腌制猪肝 | 无正确图待来源 | — |
| 1007 | s4 | Stir-Fried Pork Liver | 不符 | 实为第5步爆香姜蒜 | 无正确图待来源 | — |
| 1008 | s3 | Stir-Fried Pork With Lotus Root | 不符 | 实为第4步加青椒肉片合炒 | 无正确图待来源 | — |
| 1009 | s2 | Stir-fried Shredded Pork with Pickled Mustard | 不符 | 实为第1步备榨菜青椒 | 无正确图待来源 | — |
| 1009 | s4 | Stir-fried Shredded Pork with Pickled Mustard | 不符 | 实为第3步炒青椒 | 无正确图待来源 | — |
| 1010 | s2 | Stir-Fried Sliced Pork with Chinese Yam | 不符 | 实为第3步炒肉片 | 无正确图待来源 | — |
| 1010 | s3 | Stir-Fried Sliced Pork with Chinese Yam | 不符 | 实为第4步下山药 | 唯一源复制 | s2 |
| 1012 | s3 | Stir-Fried Pork With Green Pepper | 不符 | 实为第1步腌肉，非炒肉丝 | 唯一源复制 | s4 |
| 1012 | s4 | Stir-Fried Pork With Green Pepper | 不符 | 实为第3步炒肉丝 | 无正确图待来源 | — |
| 1013 | s2 | Stir-Fried Pork with Mushrooms | 不符 | 实为第1步腌肉 | 无正确图待来源 | — |
| 1014 | s2 | Stir-Fried Shredded Pork with Yellow Chives | 不符 | 实为第1步腌肉丝 | 唯一源复制 | s3 |
| 1014 | s3 | Stir-Fried Shredded Pork with Yellow Chives | 不符 | 实为第2步炒肉丝 | 无正确图待来源 | — |
| 1017 | s2 | Stir-Fried River Shrimp with Chinese Chives | 不符 | 实为第3/4步虾与韭菜合炒 | 无正确图待来源 | — |

### batch52（25 条：唯一源复制4 / 无正确图待来源20 / 多源待判1）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 1021 | s2 | Stir-Fried Shredded Vegetables | 不符 | 实为第1步泡土豆丝去淀粉 | 无正确图待来源 | — |
| 1022 | s3 | Stir-Fried Shrimp with Celery and Lily Bulb | 不符 | 实为第2步切芹菜段 | 无正确图待来源 | — |
| 1022 | s4 | Stir-Fried Shrimp with Celery and Lily Bulb | 不符 | 实为第2步百合备料；胡萝卜不在菜谱内 | 无正确图待来源 | — |
| 1022 | s5 | Stir-Fried Shrimp with Celery and Lily Bulb | 不符 | 实为第6步全部合炒；虾已回锅，木耳胡萝卜不在菜谱内 | 无正确图待来源 | — |
| 1025 | s1 | Stir-Fried Snow Peas | 不符 | 备料与本步荷兰豆无关，实为第3步爆香备料 | 唯一源复制 | s2 |
| 1025 | s2 | Stir-Fried Snow Peas | 不符 | 实为第1步洗净沥干的荷兰豆 | 无正确图待来源 | — |
| 1027 | s2 | Stir-Fried Soybean Sprouts With Vermicelli | 不符 | 实为第1步泡粉丝 | 唯一源复制 | s3 |
| 1027 | s3 | Stir-Fried Soybean Sprouts With Vermicelli | 不符 | 实为第2步快炒动作；本步文字无「炒」，且无葱花、无装盘 | 无正确图待来源 | — |
| 1028 | s2 | Stir-Fried Spinach | 不符 | 实为第3步蒜末爆香 | 无正确图待来源 | — |
| 1029 | s2 | Sichuan-Style Stir-Fried Squid Rings with Cilantro | 不符 | 实为第1步洗切香菜 | 无正确图待来源 | — |
| 1029 | s3 | Sichuan-Style Stir-Fried Squid Rings with Cilantro | 不符 | 实为第4步鱿鱼下锅 | 无正确图待来源 | — |
| 1030 | s2 | Stir-Fried Sweet Potato Greens | 不符 | 成品，实为第4步 | 无正确图待来源 | — |
| 1030 | s3 | Stir-Fried Sweet Potato Greens | 不符 | 成品，实为第4步 | 无正确图待来源 | — |
| 1031 | s2 | Stir-Fried Tenderloin Shreds | 不符 | 实为第1步腌好的肉丝 | 无正确图待来源 | — |
| 1031 | s4 | Stir-Fried Tenderloin Shreds | 不符 | 实为第3步滑炒肉丝 | 无正确图待来源 | — |
| 1031 | s5 | Stir-Fried Tenderloin Shreds | 不符 | 实为第6步肉丝回锅；画面无木耳 | 无正确图待来源 | — |
| 1032 | s2 | Stir-Fried Tri-Order (Halal) | 不符 | 实为第3步配菜；黄瓜不在菜谱内 | 多源待判 | s5,s6 |
| 1032 | s3 | Stir-Fried Tri-Order (Halal) | 不符 | 实为第1步处理腰子 | 唯一源复制 | s2 |
| 1032 | s4 | Stir-Fried Tri-Order (Halal) | 不符 | 实为第1步切肝 | 无正确图待来源 | — |
| 1032 | s5 | Stir-Fried Tri-Order (Halal) | 不符 | 实为第2步腌制 | 无正确图待来源 | — |
| 1032 | s6 | Stir-Fried Tri-Order (Halal) | 不符 | 实为第2步腌制 | 无正确图待来源 | — |
| 1035 | s1 | Stir-Fried Yellow Beef | 不符 | 实为第2步加酱油腌肉 | 无正确图待来源 | — |
| 1035 | s3 | Stir-Fried Yellow Beef | 不符 | 实为第4步爆香 | 无正确图待来源 | — |
| 1035 | s4 | Stir-Fried Yellow Beef | 不符 | 实为第5步牛肉回锅 | 唯一源复制 | s3 |
| 1040 | s2 | Suzhou-Style Braised Pork Belly Noodles | 不符 | 实为炖煮后的肉（第3步），未见砂锅与调料 | 无正确图待来源 | — |

### batch53（16 条：唯一源复制2 / 无正确图待来源14 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 1042 | s4 | Suzhou Style Large Wontons | 不符 | 实为第3步拌好的馅料；本步为包完所有馄饨 | 无正确图待来源 | — |
| 1042 | s6 | Suzhou Style Large Wontons | 不符 | 实为第3步馅料近景；本步为下水煮馄饨 | 无正确图待来源 | — |
| 1046 | s3 | Sweet Fermented Rice Ball Soup | 不符 | 实为第1步搓好的圆子；本步为淋蛋液成蛋花 | 无正确图待来源 | — |
| 1048 | s4 | Sweet Fried Lotus Root Rolls | 不符 | 实为第5步上笼蒸制 | 无正确图待来源 | — |
| 1050 | s2 | Sweet Red Bean Soup | 不符 | 实为第1步泡软的陈皮 | 无正确图待来源 | — |
| 1052 | s2 | Sweet and Sour Pork with Pineapple | 不符 | 实为第5步调糖醋汁 | 无正确图待来源 | — |
| 1052 | s3 | Sweet and Sour Pork with Pineapple | 不符 | 实为第4步油炸肉块 | 无正确图待来源 | — |
| 1052 | s5 | Sweet and Sour Pork with Pineapple | 不符 | 实为第6步下青红椒 | 唯一源复制 | s2 |
| 1052 | s6 | Sweet and Sour Pork with Pineapple | 不符 | 实为第7步肉块回锅合炒 | 唯一源复制 | s5 |
| 1054 | s3 | Sweet Taro with Osmanthus | 不符 | 实为第1步煮熟的芋头 | 无正确图待来源 | — |
| 1055 | s1 | Taiwanese Egg Pancake | 不符 | 实为第3步卷起切段 | 无正确图待来源 | — |
| 1055 | s2 | Taiwanese Egg Pancake | 不符 | 实为第3步卷起；本步为倒蛋液铺蛋皮 | 无正确图待来源 | — |
| 1056 | s2 | Taiwanese Gua Bao (Pig-in-a-Bun) | 不符 | 实为第1步卤肉；本步为蒸刈包 | 无正确图待来源 | — |
| 1056 | s3 | Taiwanese Gua Bao (Pig-in-a-Bun) | 不符 | 实为第1步卤肉；本步为夹肉与酸菜 | 无正确图待来源 | — |
| 1057 | s3 | Taizhou Shredded Tofu | 不符 | 实为第1步切豆腐丝 | 无正确图待来源 | — |
| 1060 | s3 | Tanghulu | 不符 | 实为第4步蘸糖 | 无正确图待来源 | — |

### batch54（15 条：唯一源复制4 / 无正确图待来源11 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 1064 | s3 | Tea Eggs | 不符 | 实为第4步卤蛋；本步为调卤水煮开 | 无正确图待来源 | — |
| 1066 | s3 | Tea-Scented Shrimp | 不符 | 实为第4–6步炒制；本步为腌虾 | 无正确图待来源 | — |
| 1067 | s3 | Teochew Rice Noodle Soup | 不符 | 实为第2步煮粿汁；本步为装碗浇卤汤 | 无正确图待来源 | — |
| 1068 | s2 | Thirteen-Spice Crawfish | 不符 | 实为第3步炒虾；本步为爆香姜蒜辣椒豆瓣 | 无正确图待来源 | — |
| 1068 | s3 | Thirteen-Spice Crawfish | 不符 | 实为第4步加液体；本步为下虾炒至变红 | 唯一源复制 | s2 |
| 1068 | s4 | Thirteen-Spice Crawfish | 不符 | 实为第5步撒香菜；本步为加啤酒酱油糖十三香焖煮 | 唯一源复制 | s3 |
| 1072 | s5 | Three-Julienne Cold Salad | 不符 | 实为第6步浇汁；本步为三丝与粉丝装碗 | 无正确图待来源 | — |
| 1073 | s3 | Tiger Skin Green Peppers | 不符 | 实为第4步裹汁成品；本步为蒜末豆豉爆香回锅 | 无正确图待来源 | — |
| 1074 | s2 | Tofu with Crab Roe | 不符 | 实为第1步焯豆腐；本步为姜末炒蟹黄 | 无正确图待来源 | — |
| 1078 | s2 | Tomato and Egg Noodles | 不符 | 实为第3步炒蛋；本步为打蛋液 | 无正确图待来源 | — |
| 1078 | s3 | Tomato and Egg Noodles | 不符 | 实为第4步炒番茄；本步为炒蛋盛出 | 唯一源复制 | s2 |
| 1078 | s4 | Tomato and Egg Noodles | 不符 | 实为第6步蛋回锅；本步为番茄炒出沙 | 唯一源复制 | s3 |
| 1078 | s5 | Tomato and Egg Noodles | 不符 | 实为第6步煮面；本步为加热水调味 | 无正确图待来源 | — |
| 1079 | s1 | Tomato and Egg Over Rice | 不符 | 实为第3步炒蛋；本步为备米饭打蛋液 | 无正确图待来源 | — |
| 1080 | s3 | Tomato Egg Stir-Fry | 不符 | 实为第4步蛋回锅；本步为单炒番茄 | 无正确图待来源 | — |

### batch55（36 条：唯一源复制10 / 无正确图待来源25 / 多源待判1）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 1081 | s2 | Tomato Gravy Noodles | 不符 | 3 | 唯一源复制 | s3 |
| 1081 | s3 | Tomato Gravy Noodles | 不符 | 2 | 唯一源复制 | s2 |
| 1082 | s2 | Tongan Braised Pork | 不符 | 4 | 无正确图待来源 | — |
| 1082 | s5 | Tongan Braised Pork | 不符 | 6 | 无正确图待来源 | — |
| 1084 | s3 | Traditional Sweet and Sour Pork Ribs | 不符 | 4 | 无正确图待来源 | — |
| 1084 | s6 | Traditional Sweet and Sour Pork Ribs | 不符 | 5 | 无正确图待来源 | — |
| 1084 | s7 | Traditional Sweet and Sour Pork Ribs | 不符 | 1 | 无正确图待来源 | — |
| 1084 | s8 | Traditional Sweet and Sour Pork Ribs | 不符 | 1 | 无正确图待来源 | — |
| 1085 | s1 | Tujia Sesame Sauce Pancake | 不符 | 3 | 无正确图待来源 | — |
| 1086 | s2 | Amorpha Jellyfish Jelly (Tusun Dong) | 不符 | 1 | 无正确图待来源 | — |
| 1086 | s6 | Amorpha Jellyfish Jelly (Tusun Dong) | 不符 | 5 | 无正确图待来源 | — |
| 1087 | s2 | Vegetable Steamed Bun | 不符 | 5 | 唯一源复制 | s3 |
| 1087 | s3 | Vegetable Steamed Bun | 不符 | 2 | 无正确图待来源 | — |
| 1089 | s1 | Vietnamese Baguette Sandwich | 不符 | 2 | 无正确图待来源 | — |
| 1089 | s2 | Vietnamese Baguette Sandwich | 不符 | 3 | 唯一源复制 | s1 |
| 1090 | s1 | Vinegar-Glazed Peanuts | 不符 | 3 | 无正确图待来源 | — |
| 1090 | s3 | Vinegar-Glazed Peanuts | 不符 | 4 | 唯一源复制 | s1 |
| 1091 | s4 | Vinegar-Marinated Jellyfish Heads | 不符 | 5 | 无正确图待来源 | — |
| 1091 | s5 | Vinegar-Marinated Jellyfish Heads | 不符 | 6 | 唯一源复制 | s4 |
| 1092 | s2 | Vinegar and Pepper Fish Soup | 不符 | 1 | 唯一源复制 | s3 |
| 1092 | s3 | Vinegar and Pepper Fish Soup | 不符 | 2 | 无正确图待来源 | — |
| 1093 | s2 | Walnut Milk | 不符 | 3 | 无正确图待来源 | — |
| 1093 | s4 | Walnut Milk | 不符 | 3 | 无正确图待来源 | — |
| 1095 | s1 | Wasabi-Packaged Napa Cabbage | 不符 | 3 | 无正确图待来源 | — |
| 1095 | s3 | Wasabi-Packaged Napa Cabbage | 不符 | 5 | 唯一源复制 | s1 |
| 1095 | s4 | Wasabi-Packaged Napa Cabbage | 不符 | 2 | 无正确图待来源 | — |
| 1096 | s1 | Water Chestnut Cake | 不符 | 3 | 多源待判 | s2,s3 |
| 1096 | s2 | Water Chestnut Cake | 不符 | 1 | 无正确图待来源 | — |
| 1096 | s3 | Water Chestnut Cake | 不符 | 1 | 唯一源复制 | s1 |
| 1096 | s5 | Water Chestnut Cake | 不符 | 4 | 无正确图待来源 | — |
| 1097 | s2 | Water Chestnut Juice | 不符 | 1 | 无正确图待来源 | — |
| 1097 | s3 | Water Chestnut Juice | 不符 | 1 | 唯一源复制 | s6 |
| 1097 | s4 | Water Chestnut Juice | 不符 | 7 | 无正确图待来源 | — |
| 1097 | s6 | Water Chestnut Juice | 不符 | 3 | 无正确图待来源 | — |
| 1099 | s2 | Water Shield Shoots with Dried Shrimp | 不符 | 3 | 无正确图待来源 | — |
| 1100 | s2 | Watercress and Pork Rib Soup | 不符 | 3 | 无正确图待来源 | — |

### batch57（35 条：唯一源复制13 / 无正确图待来源19 / 多源待判3）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 1121 | s1 | Wood Ear Mushrooms with Sliced Pork | 不符 | 2 | 无正确图待来源 | — |
| 1121 | s2 | Wood Ear Mushrooms with Sliced Pork | 不符 | 3 | 唯一源复制 | s1 |
| 1122 | s2 | Stir-Fried Wood Ear Mushrooms and Yam | 不符 | 3 | 无正确图待来源 | — |
| 1124 | s3 | Wuhan Beef & Rice Skin Rolls | 不符 | 2 | 无正确图待来源 | — |
| 1125 | s1 | Wuhan Dry Mixed Noodles | 不符 | 2 | 多源待判 | s2,s3 |
| 1125 | s2 | Wuhan Dry Mixed Noodles | 不符 | 1 | 唯一源复制 | s1 |
| 1125 | s3 | Wuhan Dry Mixed Noodles | 不符 | 1 | 无正确图待来源 | — |
| 1126 | s3 | Wuhan Rice Pancakes | 不符 | 4 | 无正确图待来源 | — |
| 1126 | s4 | Wuhan Rice Pancakes | 不符 | 5 | 唯一源复制 | s3 |
| 1127 | s1 | Wuhan Sanxian Bean Skin | 不符 | 3 | 无正确图待来源 | — |
| 1127 | s3 | Wuhan Sanxian Bean Skin | 不符 | 4 | 唯一源复制 | s1 |
| 1127 | s5 | Wuhan Sanxian Bean Skin | 不符 | 4 | 无正确图待来源 | — |
| 1128 | s2 | Wuhu Shrimp Roe Noodles | 不符 | 3 | 唯一源复制 | s4 |
| 1128 | s3 | Wuhu Shrimp Roe Noodles | 不符 | 4 | 唯一源复制 | s2 |
| 1128 | s4 | Wuhu Shrimp Roe Noodles | 不符 | 2 | 唯一源复制 | s3 |
| 1128 | s5 | Wuhu Shrimp Roe Noodles | 不符 | 6 | 无正确图待来源 | — |
| 1128 | s6 | Wuhu Shrimp Roe Noodles | 不符 | 7 | 唯一源复制 | s5 |
| 1130 | s2 | Wuxi Soy-Braised Pork Ribs | 不符 | 1 | 多源待判 | s3,s4 |
| 1130 | s3 | Wuxi Soy-Braised Pork Ribs | 不符 | 2 | 无正确图待来源 | — |
| 1130 | s4 | Wuxi Soy-Braised Pork Ribs | 不符 | 2 | 唯一源复制 | s5 |
| 1130 | s5 | Wuxi Soy-Braised Pork Ribs | 不符 | 4 | 无正确图待来源 | — |
| 1131 | s1 | Xiamen Ginger Duck | 不符 | 2 | 多源待判 | s2,s3 |
| 1131 | s2 | Xiamen Ginger Duck | 不符 | 1 | 唯一源复制 | s1 |
| 1131 | s3 | Xiamen Ginger Duck | 不符 | 1 | 无正确图待来源 | — |
| 1131 | s5 | Xiamen Ginger Duck | 不符 | 6 | 无正确图待来源 | — |
| 1133 | s1 | Xi'an Lamb Paomo | 不符 | 2 | 无正确图待来源 | — |
| 1134 | s1 | Xi'an White Soup Mutton | 不符 | 7 | 唯一源复制 | s2 |
| 1134 | s2 | Xi'an White Soup Mutton | 不符 | 1 | 无正确图待来源 | — |
| 1134 | s6 | Xi'an White Soup Mutton | 不符 | 7 | 无正确图待来源 | — |
| 1137 | s2 | Xiangxi Bandit Duck | 不符 | 1 | 唯一源复制 | s3 |
| 1137 | s3 | Xiangxi Bandit Duck | 不符 | 2 | 无正确图待来源 | — |
| 1138 | s4 | Xiangxi Cured Beef | 不符 | 1 | 无正确图待来源 | — |
| 1140 | s1 | Xiangxi Grandma's Pickled Vegetables | 不符 | 3 | 无正确图待来源 | — |
| 1140 | s2 | Xiangxi Grandma's Pickled Vegetables | 不符 | 4 | 无正确图待来源 | — |
| 1140 | s3 | Xiangxi Grandma's Pickled Vegetables | 不符 | 4 | 唯一源复制 | s1 |

### batch58（27 条：唯一源复制3 / 无正确图待来源23 / 多源待判1）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 1141 | s1 | Xiangxi Sour Meat | 不符 | s2 | 唯一源复制 | s2 |
| 1141 | s2 | Xiangxi Sour Meat | 不符 | s1 | 多源待判 | s1,s4,s7 |
| 1141 | s4 | Xiangxi Sour Meat | 不符 | s2 | 无正确图待来源 | — |
| 1141 | s6 | Xiangxi Sour Meat | 不符 | s3 | 无正确图待来源 | — |
| 1141 | s7 | Xiangxi Sour Meat | 不符 | s2 | 无正确图待来源 | — |
| 1142 | s1 | Xiangxi Spicy Pickled Vegetables | 不符 | s4 | 无正确图待来源 | — |
| 1142 | s2 | Xiangxi Spicy Pickled Vegetables | 不符 | s4 | 无正确图待来源 | — |
| 1143 | s2 | Xiangyang Spicy Beef Rice Noodles | 不符 | s1 | 无正确图待来源 | — |
| 1143 | s5 | Xiangyang Spicy Beef Rice Noodles | 不符 | s4 | 无正确图待来源 | — |
| 1144 | s1 | Xiao Long Bao (Soup Dumplings) | 不符 | s4 | 无正确图待来源 | — |
| 1144 | s2 | Xiao Long Bao (Soup Dumplings) | 不符 | s4 | 无正确图待来源 | — |
| 1144 | s3 | Xiao Long Bao (Soup Dumplings) | 不符 | s4 | 无正确图待来源 | — |
| 1144 | s5 | Xiao Long Bao (Soup Dumplings) | 不符 | s4 | 无正确图待来源 | — |
| 1144 | s6 | Xiao Long Bao (Soup Dumplings) | 不符 | s4 | 无正确图待来源 | — |
| 1147 | s5 | Xinjiang Baked Lamb Dumplings | 不符 | s2 | 无正确图待来源 | — |
| 1152 | s2 | Xinjiang Big Plate Chicken with Noodles | 不符 | s1 | 无正确图待来源 | — |
| 1152 | s4 | Xinjiang Big Plate Chicken with Noodles | 不符 | s5 | 无正确图待来源 | — |
| 1152 | s5 | Xinjiang Big Plate Chicken with Noodles | 不符 | s6 | 唯一源复制 | s4 |
| 1154 | s2 | Xinjiang Grand Plate Roast Goose | 不符 | s3 | 无正确图待来源 | — |
| 1155 | s1 | Xinjiang Hand-Grabbed Lamb | 不符 | s2 | 无正确图待来源 | — |
| 1155 | s4 | Xinjiang Hand-Grabbed Lamb | 存疑 | s3 | 无正确图待来源 | — |
| 1156 | s2 | Xinjiang Hand-Grabbed Rice | 不符 | s4 | 无正确图待来源 | — |
| 1156 | s3 | Xinjiang Hand-Grabbed Rice | 存疑 | s4 | 无正确图待来源 | — |
| 1157 | s5 | Xinjiang Jar Lamb | 不符 | s7 | 无正确图待来源 | — |
| 1158 | s4 | Xinjiang Lamb Braised Flatbread | 不符 | s3 | 无正确图待来源 | — |
| 1159 | s2 | Xinjiang Lamb Kebabs | 不符 | s3 | 无正确图待来源 | — |
| 1159 | s3 | Xinjiang Lamb Kebabs | 不符 | s4 | 唯一源复制 | s2 |

### batch59（20 条：唯一源复制7 / 无正确图待来源13 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 1163 | s3 | Xinjiang Naan Bread | 不符 | s4 | 无正确图待来源 | — |
| 1163 | s5 | Xinjiang Naan Bread | 不符 | s6 | 无正确图待来源 | — |
| 1166 | s3 | Xinjiang Style Sizzling Tripe Platter | 不符 | s2 | 唯一源复制 | s4 |
| 1167 | s3 | Xinjiang Spiced Lamb Offal | 不符 | s2 | 无正确图待来源 | — |
| 1170 | s3 | Xinjiang Spicy Numbing Chicken | 不符 | s2 | 唯一源复制 | s4 |
| 1170 | s4 | Xinjiang Spicy Numbing Chicken | 不符 | s3 | 无正确图待来源 | — |
| 1172 | s2 | Xinjiang Thin-Crust Lamb Dumplings | 不符 | s3 | 无正确图待来源 | — |
| 1172 | s3 | Xinjiang Thin-Crust Lamb Dumplings | 不符 | s4 | 唯一源复制 | s2 |
| 1174 | s2 | Yan Du Xian (Pork & Bamboo Shoot Stew) | 不符 | s3 | 无正确图待来源 | — |
| 1174 | s3 | Yan Du Xian (Pork & Bamboo Shoot Stew) | 存疑 | s4 | 唯一源复制 | s2 |
| 1174 | s4 | Yan Du Xian (Pork & Bamboo Shoot Stew) | 存疑 | s5 | 唯一源复制 | s3 |
| 1175 | s2 | Yangcheng Lake Hairy Crabs | 不符 | s3 | 无正确图待来源 | — |
| 1176 | s3 | Yangzhi Ganlu Mango Dessert | 不符 | s1 | 无正确图待来源 | — |
| 1176 | s5 | Yangzhi Ganlu Mango Dessert | 不符 | s1 | 无正确图待来源 | — |
| 1177 | s4 | Yangzhou Dry Mixed Noodles | 不符 | s3 | 无正确图待来源 | — |
| 1178 | s2 | Yangzhou Fried Rice | 不符 | s1 | 唯一源复制 | s4 |
| 1178 | s4 | Yangzhou Fried Rice | 不符 | s2 | 无正确图待来源 | — |
| 1178 | s5 | Yangzhou Fried Rice | 存疑 | s3 | 无正确图待来源 | — |
| 1179 | s2 | Yangzhou Scalded Tofu Shreds | 不符 | s3 | 无正确图待来源 | — |
| 1179 | s3 | Yangzhou Scalded Tofu Shreds | 不符 | s1 | 唯一源复制 | s2 |

### batch60（23 条：唯一源复制7 / 无正确图待来源16 / 多源待判0）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 1186 | s2 | Yogurt Glutinous Rice Dumpling | mismatch | 3 | 无正确图待来源 | — |
| 1186 | s3 | Yogurt Glutinous Rice Dumpling | mismatch | 4 | 唯一源复制 | s2 |
| 1188 | s2 | Yongzhou Duck Blood Stir-Fry | mismatch | 1 | 唯一源复制 | s3 |
| 1188 | s3 | Yongzhou Duck Blood Stir-Fry | mismatch | 2 | 无正确图待来源 | — |
| 1189 | s4 | You Ta Zi | mismatch | 3 | 无正确图待来源 | — |
| 1189 | s5 | You Ta Zi | mismatch | 3 | 无正确图待来源 | — |
| 1191 | s1 | Yunnan Bean-Steamed Rice | mismatch | 2 | 无正确图待来源 | — |
| 1192 | s3 | Yunnan Black Three Minced Delicacy | mismatch | 4 | 无正确图待来源 | — |
| 1193 | s6 | Yunnan Dipping Sauce Tilapia | mismatch | 4/5 | 无正确图待来源 | — |
| 1194 | s1 | Yunnan Dried Beef | mismatch | 6 | 无正确图待来源 | — |
| 1194 | s3 | Yunnan Dried Beef | mismatch | 6 | 无正确图待来源 | — |
| 1194 | s4 | Yunnan Dried Beef | mismatch | 6 | 无正确图待来源 | — |
| 1194 | s5 | Yunnan Dried Beef | mismatch | 6 | 无正确图待来源 | — |
| 1198 | s3 | Yunnan Pineapple Rice | mismatch | 2 | 无正确图待来源 | — |
| 1198 | s4 | Yunnan Pineapple Rice | mismatch | 5 | 无正确图待来源 | — |
| 1198 | s5 | Yunnan Pineapple Rice | mismatch | 6 | 唯一源复制 | s4 |
| 1199 | s2 | Yunnan Rescue Bread with Sour Soup | mismatch | 1 | 唯一源复制 | s3 |
| 1199 | s3 | Yunnan Rescue Bread with Sour Soup | mismatch | 2 | 唯一源复制 | s4 |
| 1199 | s4 | Yunnan Rescue Bread with Sour Soup | mismatch | 3 | 唯一源复制 | s5 |
| 1199 | s5 | Yunnan Rescue Bread with Sour Soup | mismatch | 4 | 无正确图待来源 | — |
| 1200 | s1 | Yunnan Rose Petal Pastry | mismatch | 2 | 唯一源复制 | s4 |
| 1200 | s3 | Yunnan Rose Petal Pastry | mismatch | 2 | 无正确图待来源 | — |
| 1200 | s4 | Yunnan Rose Petal Pastry | mismatch | 1/2 | 无正确图待来源 | — |

### batch61（23 条：唯一源复制8 / 无正确图待来源13 / 多源待判2）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 1201 | s2 | Yunnan Small Pot Rice Noodles | mismatch | 1 | 唯一源复制 | s3 |
| 1201 | s3 | Yunnan Small Pot Rice Noodles | mismatch | 2 | 无正确图待来源 | — |
| 1204 | s5 | Yuxiang Eggplant | mismatch | 4 | 唯一源复制 | s6 |
| 1204 | s6 | Yuxiang Eggplant | mismatch | 5 | 无正确图待来源 | — |
| 1205 | s2 | Yuxiang Eggplant Patties | mismatch | 3/4 | 无正确图待来源 | — |
| 1205 | s3 | Yuxiang Eggplant Patties | mismatch | 5 | 多源待判 | s2,s5 |
| 1205 | s5 | Yuxiang Eggplant Patties | mismatch | 3/4 | 唯一源复制 | s3 |
| 1205 | s6 | Yuxiang Eggplant Patties | mismatch | 4 | 无正确图待来源 | — |
| 1207 | s2 | Zha Jiang Mian | mismatch | 1 | 唯一源复制 | s3 |
| 1207 | s3 | Zha Jiang Mian | mismatch | 2 | 无正确图待来源 | — |
| 1207 | s5 | Zha Jiang Mian | mismatch | 4 | 唯一源复制 | s6 |
| 1207 | s6 | Zha Jiang Mian | mismatch | 5 | 无正确图待来源 | — |
| 1211 | s1 | Zhong Dumplings | mismatch | 3 | 多源待判 | s2,s4 |
| 1211 | s2 | Zhong Dumplings | mismatch | 1 | 无正确图待来源 | — |
| 1211 | s3 | Zhong Dumplings | mismatch | 7 | 唯一源复制 | s1 |
| 1211 | s4 | Zhong Dumplings | mismatch | 1 | 无正确图待来源 | — |
| 1211 | s6 | Zhong Dumplings | mismatch | 7 | 无正确图待来源 | — |
| 1213 | s2 | Zhou Hei Ya Spiced Duck | mismatch | 4 | 无正确图待来源 | — |
| 1214 | s2 | Zhoucun Crispy Sesame Cake | mismatch | 1 | 唯一源复制 | s4 |
| 1214 | s3 | Zhoucun Crispy Sesame Cake | mismatch | 1 | 无正确图待来源 | — |
| 1214 | s4 | Zhoucun Crispy Sesame Cake | mismatch | 2 | 唯一源复制 | s5 |
| 1214 | s5 | Zhoucun Crispy Sesame Cake | mismatch | 4 | 无正确图待来源 | — |
| 1216 | s4 | Zunyi Mutton Rice Noodles | mismatch | 3 | 无正确图待来源 | — |

## 2. 1–10 批补入（pass-b，195 条，round4 无分册未纳入956）

### batch5（32 条）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 86 | s2 | 栗子烧鸡 | 不符合 | 错位：该图实为第1步（板栗煮/过油去皮阶段），偏移 −1 | 多源待判 | s3,s4 |
| 86 | s3 | 栗子烧鸡 | 不符合 | 错位：该图实为第2步（下鸡块与姜同炒上色），偏移 −1 | 无正确图待来源 | — |
| 86 | s4 | 栗子烧鸡 | 不符合 | 错位：该图实为第2–3步（加酱料上色、下板栗同炖），偏移 −1 | 无正确图待来源 | — |
| 87 | s1 | 小鸡炖蘑菇 | 不符合 | 错位：该图实为第6步（下泡软的粉条100g），偏移 +5 | 无正确图待来源 | — |
| 87 | s3 | 小鸡炖蘑菇 | 不符合 | 错位：该图实为第4步（下鸡块中火翻炒初期），偏移 +1 | 无正确图待来源 | — |
| 88 | s3 | 红烧鲫鱼 | 不符合 | 错位：该图实为第2步（煎鱼两面完成），偏移 −1 | 唯一源复制 | s4 |
| 88 | s4 | 红烧鲫鱼 | 不符合 | 错位：该图实为第3步（下姜蒜干辣椒炒香），偏移 −1 | 唯一源复制 | s5 |
| 88 | s5 | 红烧鲫鱼 | 存疑 | 内容处于第4–5步之间（炖煮浇汁→收汁），汤汁未收浓、无完整葱花 | 无正确图待来源 | — |
| 89 | s1 | 卤鸭头 | 不符合 | 错位：该图实为第2步（冷水下锅焯8分钟），偏移 +1 | 无正确图待来源 | — |
| 89 | s2 | 卤鸭头 | 不符合 | 错位：该图实为第3步（调料/冰糖称量备料），偏移 +1 | 唯一源复制 | s1 |
| 89 | s5 | 卤鸭头 | 不符合 | 错位：该图实为第4步（关火浸泡在卤汁中），偏移 −1 | 无正确图待来源 | — |
| 90 | s5 | 卤鸭翅 | 不符合 | 错位：该图实为第3步（下香料与鸭翅同卤），偏移 −2 | 无正确图待来源 | — |
| 91 | s2 | 红烧划水 | 不符合 | 错位：该图实为第3步（下锅煎至金黄），偏移 +1 | 无正确图待来源 | — |
| 91 | s4 | 红烧划水 | 不符合 | 错位：该图实为第7步（大火收汁撒葱花出锅），偏移 +3 | 无正确图待来源 | — |
| 93 | s2 | 红烧大虾 | 不符合 | 错位：该图实为第1步（剪须挑虾线），偏移 −1（典型「纸巾上的虾须碎屑」） | 唯一源复制 | s3 |
| 93 | s3 | 红烧大虾 | 不符合 | 错位：该图实为第2步（热锅倒油至六成热），偏移 −1；另属「空锅」类空镜 | 唯一源复制 | s4 |
| 93 | s4 | 红烧大虾 | 不符合 | 错位：该图实为第3步（下葱姜与虾同炒），偏移 −1 | 无正确图待来源 | — |
| 94 | s2 | 红烧狮子头 | 不符合 | 错位：该图实为第1步（肉末加马蹄碎、撒淀粉搅打），偏移 −1 | 唯一源复制 | s3 |
| 94 | s3 | 红烧狮子头 | 不符合 | 错位：该图实为第2步（炸丸定型后捞出），偏移 −1 | 唯一源复制 | s4 |
| 94 | s4 | 红烧狮子头 | 不符合 | 错位：该图实为第3步（调生抽老抽汁），偏移 −1；无任何青菜围边元素 | 无正确图待来源 | — |
| 95 | s1 | 卤藕片 | 不符合 | 错位：该图实为第3步（调卤水/酱汁），偏移 +2；字幕配方（3勺生抽2勺老抽3勺蚝油）也与步骤3的卤水配方不一致 | 无正确图待来源 | — |
| 95 | s4 | 卤藕片 | 不符合 | 错位：该图实为第3步末（卤制收汁），偏移 −1 | 无正确图待来源 | — |
| 97 | s2 | 腐竹烧肉 | 不符合 | 错位：该图实为第1步（泡腐竹/备料摆拍），偏移 −1 | 无正确图待来源 | — |
| 98 | s2 | 红烧肉炖土豆 | 不符合 | 错位：该图实为第4步（加葱姜、八角的香料备料），偏移 +2 | 无正确图待来源 | — |
| 98 | s3 | 红烧肉炖土豆 | 不符合 | 错位：该图实为第4步（加葱姜、八角等香料），偏移 +1 | 无正确图待来源 | — |
| 98 | s4 | 红烧肉炖土豆 | 不符合 | 错位：该图实为第5步（备土豆），偏移 +1 | 多源待判 | s2,s3 |
| 98 | s6 | 红烧肉炖土豆 | 不符合 | 错位：该图实为第5步（下土豆块400g），偏移 −1 | 无正确图待来源 | — |
| 99 | s2 | 梅菜扣肉 | 不符合 | 错位：该图实为第1步（筷子扎透验熟），偏移 −1 | 无正确图待来源 | — |
| 99 | s4 | 梅菜扣肉 | 不符合 | 错位：该图实为第3步（炸皮后的整块肉），偏移 −1 | 无正确图待来源 | — |
| 99 | s5 | 梅菜扣肉 | 不符合 | 错位：该图实为第1步（盖盖煮肉），偏移 −4 | 无正确图待来源 | — |
| 99 | s6 | 梅菜扣肉 | 不符合 | 错位：该图实为第3步（肉下油锅炸皮），偏移 −3 | 无正确图待来源 | — |
| 100 | s4 | 红烧肉百叶结 | 不符合 | 错位：该图实为第5步（下百叶结）的原料，偏移 +1 | 无正确图待来源 | — |

### batch6（38 条）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 103 | s2 | 卤大肠 | 不符合 | 第1步 | 无正确图待来源 | — |
| 103 | s3 | 卤大肠 | 不符合 | 第1步 | 无正确图待来源 | — |
| 103 | s4 | 卤大肠 | 不符合 | 第1步（去油后的空盆） | 无正确图待来源 | — |
| 103 | s5 | 卤大肠 | 不符合 | 第1步 | 无正确图待来源 | — |
| 103 | s6 | 卤大肠 | 不符合 | 第1步 | 无正确图待来源 | — |
| 103 | s7 | 卤大肠 | 不符合 | 第1步 | 无正确图待来源 | — |
| 104 | s2 | 九转大肠 | 不符合 | 第1步（备料，未在步骤中出现） | 唯一源复制 | s4 |
| 104 | s3 | 九转大肠 | 不符合 | 第1步 | 无正确图待来源 | — |
| 104 | s4 | 九转大肠 | 不符合 | 第2步 | 唯一源复制 | s5 |
| 104 | s5 | 九转大肠 | 不符合 | 第4步 | 唯一源复制 | s6 |
| 104 | s6 | 九转大肠 | 不符合 | 第5步 | 无正确图待来源 | — |
| 105 | s1 | 干菜焖肉 | 不符合 | 第2步 | 无正确图待来源 | — |
| 105 | s2 | 干菜焖肉 | 不符合 | 第3步 | 唯一源复制 | s1 |
| 106 | s2 | 红烧排骨 | 不符合 | 第4步（下香料） | 无正确图待来源 | — |
| 106 | s4 | 红烧排骨 | 不符合 | 第5步（炖煮中，另含配方外剥壳蛋） | 唯一源复制 | s2 |
| 106 | s5 | 红烧排骨 | 不符合 | 第6步（收汁成品装盘） | 唯一源复制 | s4 |
| 107 | s1 | 土豆烧排骨 | 不符合 | 第3步（下姜葱炒香） | 无正确图待来源 | — |
| 107 | s2 | 土豆烧排骨 | 不符合 | 第3步（排骨煸炒并上色） | 无正确图待来源 | — |
| 108 | s1 | 卤肉饭 | 不符合 | 第3步（下冰糖等调料卤制） | 无正确图待来源 | — |
| 109 | s4 | 红烧肚裆 | 不符合 | 第9步（撒葱花、出锅装盘） | 无正确图待来源 | — |
| 111 | s3 | 红烧甩水 | 不符合 | 第2步（生鱼块＋葱姜＋胡椒的腌料状态） | 多源待判 | s4,s5 |
| 111 | s4 | 红烧甩水 | 不符合 | 第3步（下锅煎鱼初期） | 唯一源复制 | s6 |
| 111 | s5 | 红烧甩水 | 不符合 | 第3步（两面煎至金黄的完成状态） | 无正确图待来源 | — |
| 111 | s6 | 红烧甩水 | 不符合 | 第4步（爆香葱姜后放入煎鱼的造型阶段） | 无正确图待来源 | — |
| 112 | s3 | 海参烩蹄筋 | 不符合 | 第4步（一碗黄色高汤/油，对应"加高汤300ml"） | 无正确图待来源 | — |
| 112 | s4 | 海参烩蹄筋 | 不符合 | 第1步（切好的水发蹄筋原料） | 唯一源复制 | s3 |
| 112 | s5 | 海参烩蹄筋 | 不符合 | 第1步（砧板上的蹄筋切配） | 无正确图待来源 | — |
| 113 | s2 | 红烧梭子蟹 | 不符合 | 第3步（爆香用的姜蒜葱配料） | 唯一源复制 | s3 |
| 113 | s3 | 红烧梭子蟹 | 不符合 | 第2步（蟹块煎至切口金黄） | 唯一源复制 | s2 |
| 114 | s5 | 红烧瓦块鱼 | 不符合 | 第6步（鱼块下锅在汤汁中炖） | 无正确图待来源 | — |
| 115 | s1 | 红烧豆腐 | 不符合 | 第4步（成品出锅图，且是麻婆/红油风格，非红烧） | 无正确图待来源 | — |
| 115 | s2 | 红烧豆腐 | 不符合 | 第4步（成品图，非煎制） | 多源待判 | s1,s3 |
| 115 | s3 | 红烧豆腐 | 不符合 | 第4步（成品图） | 唯一源复制 | s0 |
| 116 | s3 | 红烧冬瓜 | 不符合 | 第2步 | 唯一源复制 | s4 |
| 116 | s4 | 红烧冬瓜 | 不符合 | 第3步 | 无正确图待来源 | — |
| 117 | s2 | 红烧鲴鱼 | 不符合 | 非本菜（甲鱼块+配料备料，位次≈第1步） | 无正确图待来源 | — |
| 119 | s3 | 红糖糍粑 | 不符合 | 第1步 | 无正确图待来源 | — |
| 120 | s1 | 红糖馒头 | 不符合 | 第2步 | 无正确图待来源 | — |

### batch7（25 条）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 121 | s3 | 珍珠奶茶 | 不符合 | 第1步 | 无正确图待来源 | — |
| 122 | s1 | 黄油玉米拉面 | 不符合 | 第4步 | 无正确图待来源 | — |
| 123 | s3 | 白菜猪肉水饺 | 不符合 | 第2步 | 唯一源复制 | s4 |
| 123 | s4 | 白菜猪肉水饺 | 不符合 | 第3步 | 无正确图待来源 | — |
| 124 | s1 | 白菜炖豆腐 | 不符合 | 第2步 | 无正确图待来源 | — |
| 124 | s3 | 白菜炖豆腐 | 不符合 | 第2步 | 唯一源复制 | s0 |
| 128 | s3 | 牛肉丸 | 不符合 | 第5步 | 无正确图待来源 | — |
| 128 | s4 | 牛肉丸 | 不符合 | 第6步 | 无正确图待来源 | — |
| 128 | s5 | 牛肉丸 | 不符合 | 第6步 | 唯一源复制 | s3 |
| 129 | s4 | 牛肉肠粉 | 不符合 | 第6步 | 唯一源复制 | s5 |
| 129 | s5 | 牛肉肠粉 | 不符合 | 第4步 | 无正确图待来源 | — |
| 131 | s2 | 广式萝卜牛腩 | 不符合 | 第3步 | 无正确图待来源 | — |
| 132 | s3 | 广式牛杂 | 存疑 | 第4步 | 无正确图待来源 | — |
| 133 | s1 | 萝卜炖排骨 | 不符合 | 第2步 | 无正确图待来源 | — |
| 134 | s1 | 广式烧腊 | 不符合 | 第2步 | 无正确图待来源 | — |
| 135 | s4 | 广式鱼头煲 | 不符合 | 第5步 | 无正确图待来源 | — |
| 136 | s2 | 广式腊味糯米饭 | 不符合 | 第3步 | 无正确图待来源 | — |
| 136 | s3 | 广式腊味糯米饭 | 不符合 | 第5步 | 唯一源复制 | s2 |
| 137 | s5 | 广式月饼 | 不符合 | 第4步（烘烤环节） | 无正确图待来源 | — |
| 138 | s1 | 凉粉 | 不符合 | 第4步（且为切块非切条） | 无正确图待来源 | — |
| 138 | s2 | 凉粉 | 不符合 | 第5步（蒜泥等小料备制） | 无正确图待来源 | — |
| 138 | s3 | 凉粉 | 不符合 | 第5步（炒制辣油蒜蓉汁，文字未描述炒制） | 无正确图待来源 | — |
| 138 | s4 | 凉粉 | 不符合 | 第5步 | 唯一源复制 | s1 |
| 139 | s3 | 凤凰奶糊 | 不符合 | 第2步（先加热牛奶再冲入蛋黄，顺序与文字相反） | 无正确图待来源 | — |
| 140 | s1 | 排骨玉米汤 | 不符合 | 第2步（加姜片炖排骨阶段） | 无正确图待来源 | — |

### batch8（39 条）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 141 | s2 | 盐焗鸡翅 | 不符合 | 第1步（下盐焗粉腌制） | 无正确图待来源 | — |
| 141 | s3 | 盐焗鸡翅 | 不符合 | 第1步（腌好的鸡翅） | 无正确图待来源 | — |
| 142 | s2 | 广式炒鲜奶 | 不符合 | 第1步（倒浆过筛） | 唯一源复制 | s3 |
| 142 | s3 | 广式炒鲜奶 | 不符合 | 第2步（处理虾仁） | 无正确图待来源 | — |
| 143 | s3 | 广式啫啫鸡 | 不符合 | 第4步（鸡块入锅焖制） | 无正确图待来源 | — |
| 144 | s2 | 老火靓汤 | 不符合 | 第1步（焯水后的骨头） | 无正确图待来源 | — |
| 144 | s4 | 老火靓汤 | 不符合 | 第3步（下汤料，未加水） | 无正确图待来源 | — |
| 145 | s2 | 豉油皇大肠 | 不符合 | 第1步（清洗/撕油前的生肠） | 唯一源复制 | s3 |
| 145 | s3 | 豉油皇大肠 | 不符合 | 第2步（下水煮10分钟） | 无正确图待来源 | — |
| 146 | s1 | 豉油鸡 | 不符合 | 第2步 | 无正确图待来源 | — |
| 146 | s2 | 豉油鸡 | 不符合 | 第3步 | 唯一源复制 | s1 |
| 146 | s4 | 豉油鸡 | 不符合 | 第5步 | 无正确图待来源 | — |
| 147 | s3 | 豉汁蒸白鳝 | 不符合 | 第2步 | 唯一源复制 | s4 |
| 147 | s4 | 豉汁蒸白鳝 | 不符合 | 第3步 | 无正确图待来源 | — |
| 148 | s3 | 清蒸鲈鱼 | 不符合 | 第2步 | 唯一源复制 | s4 |
| 148 | s4 | 清蒸鲈鱼 | 不符合 | 第3步 | 无正确图待来源 | — |
| 149 | s1 | 豉汁蒸排骨 | 不符合 | 第2步 | 唯一源复制 | s4 |
| 149 | s2 | 豉汁蒸排骨 | 不符合 | 第4步 | 多源待判 | s1,s5 |
| 149 | s3 | 豉汁蒸排骨 | 不符合 | 第5步（成品） | 无正确图待来源 | — |
| 149 | s4 | 豉汁蒸排骨 | 不符合 | 第1步（炒豉汁） | 唯一源复制 | s2 |
| 149 | s5 | 豉汁蒸排骨 | 不符合 | 第2步 | 唯一源复制 | s3 |
| 150 | s4 | 广式萝卜糕 | 不符合 | 第3步 | 无正确图待来源 | — |
| 150 | s5 | 广式萝卜糕 | 不符合 | 第3步 | 无正确图待来源 | — |
| 150 | s6 | 广式萝卜糕 | 不符合 | 第3步 | 无正确图待来源 | — |
| 151 | s2 | 糖醋带鱼 | 不符合 | 第3步 | 无正确图待来源 | — |
| 151 | s3 | 糖醋带鱼 | 不符合 | 第4步 | 唯一源复制 | s2 |
| 151 | s6 | 糖醋带鱼 | 不符合 | 第5步（熬汁） | 无正确图待来源 | — |
| 152 | s2 | 番薯糖水 | 不符合 | 第4步 | 无正确图待来源 | — |
| 152 | s3 | 番薯糖水 | 不符合 | 第5步 | 无正确图待来源 | — |
| 152 | s4 | 番薯糖水 | 不符合 | 第5步 | 唯一源复制 | s2 |
| 155 | s3 | 豆腐青菜汤 | 不符合 | 第2步 | 无正确图待来源 | — |
| 156 | s3 | 拔丝苹果 | 不符合 | 第2步（炸好的苹果块，即第2步的成品画面） | 唯一源复制 | s4 |
| 156 | s4 | 拔丝苹果 | 不符合 | 第3步（加白糖120g的下糖瞬间） | 无正确图待来源 | — |
| 158 | s2 | 铁锅炖鱼 | 不符合 | 第3步（煸五花肉） | 无正确图待来源 | — |
| 158 | s3 | 铁锅炖鱼 | 不符合 | 第4步（炖20分钟+贴饼子+下宽粉后的收汁画面） | 唯一源复制 | s2 |
| 159 | s4 | 皮蛋瘦肉粥 | 不符合 | 第2步（往腌肉里加料酒/水抓匀的瞬间） | 无正确图待来源 | — |
| 160 | s2 | 皮蛋豆腐 | 不符合 | 第1步（脱模后切片装盘完成的样子） | 无正确图待来源 | — |
| 160 | s4 | 皮蛋豆腐 | 不符合 | 第3步（调好的酱汁碗） | 唯一源复制 | s5 |
| 160 | s5 | 皮蛋豆腐 | 不符合 | 第4步（码好皮蛋与配料、尚未浇汁） | 无正确图待来源 | — |

### batch9（36 条）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 166 | s2 | 素火腿 | 不符合 | 第1步（近似：豆腐皮备料，无刷汁） | 无正确图待来源 | — |
| 166 | s4 | 素火腿 | 不符合 | 第1步（近似：倒调味汁拌豆腐皮） | 无正确图待来源 | — |
| 167 | s3 | 潮汕牛肉丸汤 | 存疑 | 第2步 | 无正确图待来源 | — |
| 168 | s4 | 潮汕牛肉丸 | 不符合 | 第3步（绞打完的肉浆） | 无正确图待来源 | — |
| 169 | s1 | 潮汕牛肉火锅 | 不符合 | 第5步（正在涮丸/牛肚的火锅场景） | 无正确图待来源 | — |
| 169 | s2 | 潮汕牛肉火锅 | 不符合 | 第4步（近似：蘸料碟组） | 无正确图待来源 | — |
| 169 | s3 | 潮汕牛肉火锅 | 不符合 | 第5步 | 无正确图待来源 | — |
| 169 | s4 | 潮汕牛肉火锅 | 不符合 | 第5步 | 唯一源复制 | s2 |
| 170 | s4 | 潮汕砂锅粥 | 不符合 | 第3步（近似：虾原料备料） | 无正确图待来源 | — |
| 171 | s1 | 叉烧 | 不符合 | 第3步 | 无正确图待来源 | — |
| 171 | s4 | 叉烧 | 不符合 | 第5步 | 无正确图待来源 | — |
| 172 | s1 | 叉烧饭 | 不符合 | 第3步 | 多源待判 | s2,s3 |
| 172 | s2 | 叉烧饭 | 不符合 | 第1步 | 唯一源复制 | s4 |
| 172 | s3 | 叉烧饭 | 不符合 | 第1步 | 唯一源复制 | s1 |
| 172 | s4 | 叉烧饭 | 不符合 | 第2步 | 唯一源复制 | s5 |
| 172 | s5 | 叉烧饭 | 不符合 | 第4步 | 无正确图待来源 | — |
| 173 | s2 | 肠粉（叉烧） | 不符合 | 第5步 | 无正确图待来源 | — |
| 174 | s1 | 叉烧拉面 | 不符合 | 第3步 | 无正确图待来源 | — |
| 174 | s2 | 叉烧拉面 | 不符合 | 第3步 | 无正确图待来源 | — |
| 174 | s3 | 叉烧拉面 | 不符合 | 第4步 | 多源待判 | s1,s2 |
| 175 | s2 | 包公鱼 | 不符合 | 第1步 | 无正确图待来源 | — |
| 175 | s3 | 包公鱼 | 不符合 | 第4步 | 无正确图待来源 | — |
| 175 | s4 | 包公鱼 | 不符合 | 第1步 | 唯一源复制 | s3 |
| 175 | s5 | 包公鱼 | 不符合 | 第7步 | 无正确图待来源 | — |
| 175 | s6 | 包公鱼 | 不符合 | 第7步 | 无正确图待来源 | — |
| 176 | s1 | 甜水面 | 不符合 | 实为第3步 | 多源待判 | s2,s3 |
| 176 | s2 | 甜水面 | 不符合 | 实为第1步 | 唯一源复制 | s4 |
| 176 | s3 | 甜水面 | 不符合 | 实为第1步 | 唯一源复制 | s1 |
| 176 | s4 | 甜水面 | 不符合 | 实为第2步 | 无正确图待来源 | — |
| 177 | s3 | 樱桃肉 | 不符合 | 实为第2步 | 唯一源复制 | s4 |
| 177 | s4 | 樱桃肉 | 不符合 | 实为第3步 | 无正确图待来源 | — |
| 178 | s1 | 板栗粥 | 不符合 | 实为第3步 | 无正确图待来源 | — |
| 178 | s3 | 板栗粥 | 不符合 | 实为第4步 | 唯一源复制 | s1 |
| 179 | s7 | 肠粉 | 存疑 | 介于第5～7步（倒面糊动作） | 无正确图待来源 | — |
| 180 | s1 | 香菇鸡肉粥 | 不符合 | 实为第2步 | 唯一源复制 | s3 |
| 180 | s3 | 香菇鸡肉粥 | 不符合 | 实为第1步 | 无正确图待来源 | — |

### batch10（25 条）

| 序号 | 槽位 | 菜名 | 判定 | 实为列 | 处置类 | 来源槽位 |
|---|---|---|---|---|---|---|
| 182 | s2 | 咖喱鸡饭 | 不符合 | 第3步（炒蔬菜） | 无正确图待来源 | — |
| 182 | s3 | 咖喱鸡饭 | 不符合 | 第4步（下咖喱煮制） | 唯一源复制 | s2 |
| 183 | s1 | 鸡茸金丝笋 | 不符合 | 第2步（切笋丝） | 无正确图待来源 | — |
| 183 | s3 | 鸡茸金丝笋 | 不符合 | 第4步（鸡茸已淋入成型，并已备火腿末） | 无正确图待来源 | — |
| 183 | s4 | 鸡茸金丝笋 | 不符合 | 第6步（成品装盘） | 唯一源复制 | s3 |
| 184 | s5 | 香菇鸡汤 | 不符合 | 第4步（加盐调味） | 无正确图待来源 | — |
| 185 | s3 | 鸡白汤拉面 | 不符合 | 第4步（组装成品） | 无正确图待来源 | — |
| 187 | s2 | 凉拌藕片 | 不符合 | 第4步 | 无正确图待来源 | — |
| 187 | s3 | 凉拌藕片 | 不符合 | 第4步 | 无正确图待来源 | — |
| 187 | s5 | 凉拌藕片 | 不符合 | 第4步 | 唯一源复制 | s6 |
| 187 | s6 | 凉拌藕片 | 不符合 | 第5步 | 无正确图待来源 | — |
| 188 | s2 | 凉拌茄子 | 不符合 | 第3步 | 无正确图待来源 | — |
| 188 | s3 | 凉拌茄子 | 不符合 | 第4步 | 唯一源复制 | s2 |
| 188 | s4 | 凉拌茄子 | 不符合 | 第5步 | 唯一源复制 | s3 |
| 188 | s5 | 凉拌茄子 | 不符合 | 第6步 | 唯一源复制 | s4 |
| 189 | s5 | 凉拌秋葵 | 不符合 | 第4步 | 无正确图待来源 | — |
| 192 | s1 | 山药排骨汤 | 不符合 | 第3步（仅葱姜清水，排骨/山药均未出现、未烧开） | 无正确图待来源 | — |
| 192 | s4 | 山药排骨汤 | 不符合 | 第5步（已撒葱花并分碗上桌，成品呈现；无枸杞） | 无正确图待来源 | — |
| 193 | s3 | 重庆小面 | 不符合 | 第4步（成品拌面已撒花生碎与葱花） | 无正确图待来源 | — |
| 195 | s2 | 臭鳜鱼 | 不符合 | 第3步（姜蒜、干辣椒等小料备切） | 无正确图待来源 | — |
| 195 | s3 | 臭鳜鱼 | 不符合 | 第4步（鱼已回锅，配辣椒姜丝烧汁；缺五花肉与豆瓣红油） | 唯一源复制 | s2 |
| 198 | s1 | 粢饭团 | 存疑 | 约第2步（肉松已铺，非"仅米饭"状态） | 无正确图待来源 | — |
| 200 | s3 | 番茄牛腩煲 | 不符合 | 第2步（去皮完成态） | 无正确图待来源 | — |
| 200 | s5 | 番茄牛腩煲 | 不符合 | 第4步（加牛腩同炒，未加水） | 唯一源复制 | s6 |
| 200 | s6 | 番茄牛腩煲 | 不符合 | 第5步（炖煮态，未收汁） | 无正确图待来源 | — |

## 3. 消歧三处（按 v101 取首位口径给处置）

- idx642 batch33 northeast-style-scrambled-tofu s4：判定「存疑」，实为列「第3/4步炒豆腐（蛋液不明显）」。
  取首位 K=3；处置见 §1 同 idx 行。**本表只登记，不改图**；若复核认定应取第二位数，须报 Muse 改口径后重算。
- idx653 batch33 oil-splashed-noodles s3：判定「存疑」，实为列「第2/3步装碗备料（未泼油）」。
  取首位 K=2；处置见 §1 同 idx 行。**本表只登记，不改图**；若复核认定应取第二位数，须报 Muse 改口径后重算。
- idx731 batch37 quanzhou-spring-rolls s4：判定「不符」，实为列「实为第3–4步（备料）」。
  取首位 K=3；处置见 §1 同 idx 行。**本表只登记，不改图**；若复核认定应取第二位数，须报 Muse 改口径后重算。

## 4. 规模与排期重估（S3/S4）

- S1 实测速率约 **1.5 小时/批**（人工逐张看图+判定）。
- 可执行候选 1178 条分布于 batch1–61（含 pass-b 1–10）。按分册数：batch11–61 共51册、pass-b 1–10 共10册。
- S2（复核+清单定稿）：清单已产出，若含逐条看图确认，按 51+10=61 册 ×1.5h ≈ **92 小时**（单人）。
- S3/S4（真正执行复制+碰撞消解）：按唯一源复制 292 条落地，
  加多源待判 30 条人工消解；仍按 61 册 ×1.5h ≈ **91.5 小时**量级排期。
- 以上为规模估计非承诺；文本变体 2177 行未计入工时，若纳入需单独追加看图工时（先报 Muse）。
