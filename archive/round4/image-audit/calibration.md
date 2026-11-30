# 判定标准校准（Muse 给出的两个已知例子）

## 检索与取证说明

- PostgREST 匿名只读查询，`title=ilike.*红烧大虾*` 与 `title=ilike.*蒜香排骨*` 均返回 0 条；库内标题为英文。
- 按 `title ilike` 搜 `shrimp` / `rib` 后定位到实际 slug：`braised-large-shrimp`、`garlic-pork-ribs`，再按 `slug=eq.*` 精确取步骤。
- 两张目标图均成功下载并**实际调用 ViewImage 查看**，不是根据文字猜测。
- 校准图本地路径：
  - `img/braised-large-shrimp__s2.jpg`
  - `img/garlic-pork-ribs__s4.jpg`
- 原始图片 URL：
  - `https://jimmyta0899.github.io/wokmaster-steps/steps/braised-large-shrimp/s2.jpg`
  - `https://jimmyta0899.github.io/wokmaster-steps/steps/garlic-pork-ribs/s4.jpg`

## 例 1：红烧大虾（库内 `Braised Large Shrimp`）第 2 步

- 步骤文字（原文）：`Heat a wok with oil. When the oil reaches 60% heat (approx. 350°F/175°C), place shrimp in one by one. Fry both sides until red and the shrimp oil is released.`
- 图上实际可见：白色纸巾上散落着许多黑色/褐色细长虾须和碎屑，旁边有一根竹签；没有炒锅、油、整只虾或煎虾动作。
- 判定：**不符合**。理由：文字是“下锅煎虾出红油”，图却是处理后的废弃物（虾须碎屑），食材形态和烹饪阶段都不对应。

## 例 2：蒜香排骨（库内 `Garlic Pork Ribs`）第 4 步

- 步骤文字（原文）：`Leave a small amount of oil in the pan. Stir-fry the remaining minced garlic until fragrant, return the ribs to the pan, toss to coat evenly, and serve.`
- 图上实际可见：深色锅里是清水/浅色汤汁中翻滚的排骨块，水面冒泡，还有几片绿色蔬菜和黄色姜片；没有炒蒜末、没有回锅翻炒、没有收汁装盘。
- 判定：**不符合**。理由：文字是“炒蒜末 + 排骨回锅翻匀 + 出锅”，图是“排骨在水中沸煮”，属于不同烹饪阶段。

## 由此确定的判定规则

1. 只判图片内容与步骤文字描述是否对应；不评菜谱质量、营养、时长，也不改数据库。
2. 准备/切配/混合类步骤：图中出现对应食材或对应操作即算符合，不要求画面与文字逐字一致。
3. 烹饪阶段必须对应：该煎/炸/炒却出现水煮、生料未加工、或完全是别的食材，算不符合。
4. 步骤号错位也算不符合：例如文字是第 4 步，图明显属于第 1 步或第 2 步。
5. 下载失败、无图、图片模糊到无法分辨，一律记 `image_status: "unavailable"` 并在报告中写“看不到图/看不清”，禁止根据文字倒推图片内容。
6. 对“静置 2 分钟上桌”类步骤：图中是已熟成品（可仍在炸篮内）算符合；若图里明显还在炒锅里翻炒或仍是生料，算不符合。
7. 预热类步骤：图中出现对应食材的腌制/切配/生坯，而没有设备或预热语境，算不符合；仅出现空气炸锅设备与原料包装可算符合。
