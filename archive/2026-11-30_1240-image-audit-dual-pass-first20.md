# 首批 20 道「图菜不符」——双重独立核对合并报告

> 时间：2026-11-30 12:40 CST｜对应 INBOX v38 任务二｜范围：已发布菜谱 slug 升序前 20 道（`abalone-rice` → `anhui-style-stuffed-duck-feet`），73 个步骤、73 张图，全部可读、下载失败 0。

## 一、一句话结论

同一批 73 步被两条互不相通的核对链各自实际看图，**28 步双方都判「不符合」、24 步双方都判「符合」，仅 21 步存在口径分歧**，且分歧几乎全部落在「存疑」这条边界上。真正有价值的是规律：**15 个「预热空气炸锅」步骤里 13 步双方一致判不符合（86.7%）**——预热这个过程本身拍不出来，图一律复用了备料图。这不是随机错配，是模板级缺陷，可以按规则批量清。

## 二、为什么这份报告比单次核对可信

两条链互不读取对方结论，各自独立完成：

| 链 | 执行者 | 判读方式 | 分类 | 结果 |
|---|---|---|---|---|
| A | `audit_pipeline.py` 自动流水线 | 图片落盘后逐张调视觉能力实看 | 二分类（符合/不符合） | 符合 39 / 不符合 **34** |
| B | 4 个独立视觉核对子任务（每个 5 道菜） | 逐张 `ViewImage` 实看，先点开图再判 | 三分类（符合/不符合/存疑） | 符合 25 / 不符合 **29** / 存疑 19 |

两条链均以 Muse 给的两个已知例子校准：`braised-large-shrimp` 第 2 步（文字下锅煎虾、图是纸巾上的虾须碎屑）、`garlic-pork-ribs` 第 4 步（文字炒蒜末回锅、图是排骨在水中沸煮），两边都判「不符合」。

**逐条对齐后（73 步一一对应，步骤号零错位）：**

| 对比 | 步数 |
|---|---|
| 双方一致判 **不符合** | **28** |
| 双方一致判 **符合** | 24 |
| 仅 A 判不符合（B 判存疑 5 + B 判符合 1） | 6 |
| 仅 B 判不符合（A 判符合） | 1 |
| B 判存疑、A 判符合 | 14 |
| B 判存疑、A 判不符合（已计入上行"仅A不符"） | 5 |

即：**两链不符判定的交集 28 步、并集 35 步**。A 的 34 = 28 交集 + 5（B 存疑）+ 1（石耳炖鸡 s2，B 判符合）；B 的 29 = 28 交集 + 1（艾窝窝 s6，A 判符合）。两边数字自洽，没有一方在编。

## 三、系统规律：错配集中在「预热」这一类

按步骤动作类型拆开（73 步）：

| 步骤类型 | 步数 | 双方一致不符 | 链 A 判不符 | 链 B 判不符 | 一致不符率 |
|---|---|---|---|---|---|
| **预热空气炸锅（Preheat）** | **15** | **13** | 13 | 13 | **86.7%** |
| 炸/烤至金黄（Cook until golden） | 12 | 6 | 6 | 7 | 50.0% |
| 静置/上桌（Rest / Serve） | 15 | 3 | 3 | 3 | 20.0% |
| 其他（处理/调味/炖煮） | 31 | 6 | 11 | 7 | 19.4% |

**结论很硬**：15 个预热步里，唯一被判「符合」的是 `air-fryer-roasted-sweet-potato` s2——因为那张图恰好拍到了炸篮里的红薯。其余 13 步的图分别是：生肉浸腌料、砧板切好的生鸡块、干辣椒花椒、云吞皮、裹芝士的吐司坯、淀粉水、洋葱圈、花生酱汁浇肉……全是**备料阶段**的画面。

原因不言自明：预热是不可拍摄的抽象过程，采图时只能拿备料图占位。这类步骤的正确处理不是"换一张对的图"，而是**删除该步配图**或**换设备/空炸锅外观图**。

## 四、21 条口径分歧 —— 需要 Muse 定规则，不然全库 7,352 张图没法规模化

| 菜名 | 步骤 | 链B（三分类） | 链A（二分类） | 分歧类型 | 证据图 |
|---|---|---|---|---|---|
| 鲍鱼捞饭 | s1 | 存疑 | 符合 | 存疑→符合 | [图](https://jimmyta0899.github.io/wokmaster-steps/steps/abalone-rice/s1.jpg) |
| 鲍鱼捞饭 | s3 | 存疑 | 符合 | 存疑→符合 | [图](https://jimmyta0899.github.io/wokmaster-steps/steps/abalone-rice/s3.jpg) |
| 艾窝窝 | s1 | 存疑 | 符合 | 存疑→符合 | [图](https://jimmyta0899.github.io/wokmaster-steps/steps/ai-wo-wo-rice-ball/s1.jpg) |
| 艾窝窝 | s3 | 存疑 | 不符合 | 存疑→不符合 | [图](https://jimmyta0899.github.io/wokmaster-steps/steps/ai-wo-wo-rice-ball/s3.jpg) |
| 艾窝窝 | s5 | 存疑 | 符合 | 存疑→符合 | [图](https://jimmyta0899.github.io/wokmaster-steps/steps/ai-wo-wo-rice-ball/s5.jpg) |
| 艾窝窝 | s6 | 不符合 | 符合 | 我否他符 | [图](https://jimmyta0899.github.io/wokmaster-steps/steps/ai-wo-wo-rice-ball/s6.jpg) |
| 空气炸锅五花肉 | s1 | 存疑 | 符合 | 存疑→符合 | [图](https://jimmyta0899.github.io/wokmaster-steps/steps/air-fried-pork-belly/s1.jpg) |
| 空气炸锅五花肉 | s3 | 存疑 | 符合 | 存疑→符合 | [图](https://jimmyta0899.github.io/wokmaster-steps/steps/air-fried-pork-belly/s3.jpg) |
| 空气炸锅辣子鸡 | s3 | 存疑 | 符合 | 存疑→符合 | [图](https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-laziji/s3.jpg) |
| 空气炸锅烤鸡翅 | s4 | 存疑 | 符合 | 存疑→符合 | [图](https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-roasted-chicken-wings/s4.jpg) |
| 空气炸锅烤红薯 | s3 | 存疑 | 不符合 | 存疑→不符合 | [图](https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-roasted-sweet-potato/s3.jpg) |
| 空气炸锅春卷 | s1 | 存疑 | 符合 | 存疑→符合 | [图](https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-spring-rolls/s1.jpg) |
| 空气炸锅春卷 | s2 | 存疑 | 不符合 | 存疑→不符合 | [图](https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-spring-rolls/s2.jpg) |
| 空气炸锅糖醋里脊 | s3 | 存疑 | 符合 | 存疑→符合 | [图](https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-tangcu-liji/s3.jpg) |
| 杏仁糊 | s3 | 存疑 | 不符合 | 存疑→不符合 | [图](https://jimmyta0899.github.io/wokmaster-steps/steps/almond-paste/s3.jpg) |
| 石耳炖鸡 | s1 | 存疑 | 符合 | 存疑→符合 | [图](https://jimmyta0899.github.io/wokmaster-steps/steps/anhui-rock-fern-chicken-stew/s1.jpg) |
| 石耳炖鸡 | s2 | 符合 | 不符合 | 我符他否 | [图](https://jimmyta0899.github.io/wokmaster-steps/steps/anhui-rock-fern-chicken-stew/s2.jpg) |
| 石耳炖鸡 | s3 | 存疑 | 符合 | 存疑→符合 | [图](https://jimmyta0899.github.io/wokmaster-steps/steps/anhui-rock-fern-chicken-stew/s3.jpg) |
| 石耳炖鸡 | s4 | 存疑 | 符合 | 存疑→符合 | [图](https://jimmyta0899.github.io/wokmaster-steps/steps/anhui-rock-fern-chicken-stew/s4.jpg) |
| 鸭脚包 | s1 | 存疑 | 不符合 | 存疑→不符合 | [图](https://jimmyta0899.github.io/wokmaster-steps/steps/anhui-style-stuffed-duck-feet/s1.jpg) |
| 鸭脚包 | s4 | 存疑 | 符合 | 存疑→符合 | [图](https://jimmyta0899.github.io/wokmaster-steps/steps/anhui-style-stuffed-duck-feet/s4.jpg) |

分歧结构：**14 条是"B 觉得看不到关键动作、A 觉得相关即可"**（同一张图，一个从严一个从宽）；5 条是"B 存疑、A 判不符"；只有 2 条是正面矛盾（艾窝窝 s6、石耳炖鸡 s2）。也就是说这 21 条里 19 条不是"谁看错了"，而是**判定阈值没定义**。

## 五、请 Muse 裁决的两个口径（决定后面 7,279 张图怎么跑）

1. **「预热」步怎么算？** 建议单列一类"结构性无图"：判定不算内容错配，处理方式是删图或换设备图。若采纳，本批 13 条不符从"配错图"里移出，转为独立整改项。
2. **成品图能不能代表「静置/上桌」步？** 这类在 B 链里大量落进存疑（15 步里 12 步没判不符）。若明确"成品菜图即通过"，不符数会显著下降，也少一大堆人工复核。

## 六、规模化路线（剩余 1,197 道 / 7,279 张图）

全库真实规模（Supabase 匿名只读实测）：已发布 **1,217 道**、步骤 **8,345 步**、带图步骤 **7,352 张**。已完成 73 张，**剩余 7,279 张**。

建议三级分流，不要一律人眼：

| 级别 | 规则 | 覆盖量（按本批比例推算） | 处理方式 |
|---|---|---|---|
| 一级·可全自动 | instruction 含 `Preheat`/`预热` | 约 20.5% × 7,352 ≈ **1,500 张** | 直接标记"结构性无图"，批量删图/换图，不占人眼 |
| 二级·半自动 | 含 `Rest`/`Serve`/`静置`/`上桌` | 约 20.5% ≈ **1,500 张** | 图是成品菜即通过，只有"明显是别的菜/生料"才转人工 |
| 三级·必须人眼 | 其余步骤 | ≈ **4,250 张** | 逐张看，按本批吞吐（73 张/轮，4 并行约 3 分钟）约 58 轮 |

按此分流，人眼工作量从 7,279 张降到约 4,250 张，且一级那 1,500 张是确定性的系统缺陷，可以一次性修完。

## 七、边界说明（不粉饰）

- 两条链都只做了"图 vs 该步文字"的比对，没有判断"这张图是不是别的菜借用过来的"（除明显如 19-s5 云吞汤、鸭脚包 s2/s3 卤锅）。跨菜借图需要图片指纹去重，本轮未做。
- 20 道里 10 道是空气炸锅系列，样本偏这一类，预热缺陷的比例（20.5%）在全库可能被高估；下一批 21–40 道是 `apple-*` 起，可校准。
- 判定由视觉模型给出，虽逐张实看，仍可能有误判；28 条共识不符是最可信的一档，6 条单侧不符建议 Muse 抽看证据图复核。

## 附：原始证据

- 链 A 完整 73 行表：`archive/2026-11-30_0935-image-audit-first20.md`；工作表 `archive/round4/image-audit/worksheet_0.json`
- 链 B 四份分册表：`archive/round4/image-audit/pass-b/report1.md` ~ `report4.md`
- 21 条分歧机器可读：`archive/round4/image-audit/disagreements_0.json`
- 类型统计：`archive/round4/image-audit/pattern_stats_0.json`
