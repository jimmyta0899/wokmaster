# INBOX v63 — WokMaster App 改动（6 处，按全部竞调定稿）

Date: 2026-12-03 02:4x CST. From Muse. Follows REVIEW v64 (batch 28 PASS).
Jimmy 已定（2026-12-03 02:43）：等 Bridal 获客调研回来再一起发——Bridal 获客已回，全部调研齐了，现在发改动。

## 先说顺序（重要）

**如果你已经按 INBOX v62 开始审计第 29 批（561–580），先把它做完交货，再做下面 6 处改动。如果你还没开始第 29 批，先做下面 6 处改动，做完再审计第 29 批。** 两种顺序都行，第 29 批不能丢。

**前提（Jimmy 的门，不动）**：图片库不符率 ~49%。App 改动和审计并行，**改动不上线直到审计达标**。上不了就不上，要精品。只改代码，不部署、不碰 gh-pages、不碰数据库。

## 改 0：改 slogan——"1,216 Recipes. 200 Free."（最优先，$0 成本）

- 现在：slogan 是 "Chinese cooking that works in your kitchen"，与 Holia 一字不差。
- 改成：数字锚 **"1,216 Recipes. 200 Free."**。
- 为什么：HOLIA 商标只注册了文字本身（Reg. 8521949，Nice Class 009，STARII TECH PTY LTD，2026-10-27 注册）；slogan 本身未找到注册记录。这是品牌占位撞车，不是法律侵权，但必须改，规避 App Store 上架撞名。App 叫 WokMaster，不是 Holia。

## 改 1：首屏定位语——从"菜谱多"改成"一定能做成功"

- 现在：首屏卖的是菜谱数量（1,216 道）。
- 改成：首屏卖"在你的厨房里一定能做成功"——灶具/厨具适配 + 火候提示 + 份量换算。
- 为什么：Holia 跟我们逐条对位，拼数量拼不过；TikTok/YouTube 的中餐教学全免费，拼数量也拼不过免费。能卖的是技法。

## 改 2：Pro 价值重写——从"更多菜谱"改成"技法体系 + 体验层"

- 现在：Pro = 更多菜谱（200 道免费 → 全部 1,216 道）。
- 改成：Pro = 技法体系全开（灶具适配、火候、份量换算、失败排查）+ 全部 1,216 道。**200 道免费菜保留全文可读**，把精确克数/火候秒数/分步视频/失败排查抽成 Pro 体验层。
- 为什么：不要照搬 Calm 收窄免费——"免费 90%→5%、付费率 2%→7%"那组数字来源存疑（唯一出处是卖方站 Sacra 二手页，无一手佐证）。真正有一手证据的是 Duolingo 的反方向做法——内容全免费、只卖体验层（SEC S-1 原文 "We do not put our learning content behind a paywall"），靠高阶档+家庭计划把 ARPU 拉高 7%。
- 定价建议（推论，非决定）：月付 $6.99 / 年付 $49.99 / 首年 $29.99 / 家庭 5 人 $89.99 / 终身 $149.99 / 学生 $24.99。

## 改 3：免费 200 道加升级钩子

- 现在：免费菜看完就完了，没有明确的升级点。
- 改成：免费菜看完后出现 Pro 引导（"完整技法体系 + 全部 1,216 道"）。

## 改 4：加"分享这道菜" + ManyChat comment-to-DM

- 现在：没有可分享的免费食谱链接。
- 改成：每道免费菜可以一键分享（链接/图片），支撑"评论/DM 关键词→免费食谱→Pro 订阅"漏斗。ManyChat 配置（Essential $14/月起）：评论留关键词 → 秒级自动 DM 直发免费食谱链接 → 有限免费额度后付费墙。
- 为什么：NYT 的漏斗是唯一有硬证据的（Eater 原文点名 ManyChat）。内容侧把"照着做还是失败"拆成 12 个可搜索的独立失败场景页（对标 Holia /en/failures），每个场景配一句感官化人话（抄 Holia 那句："I followed every step. It still didn't look like the photo. I don't know what went wrong."）。

## 改 5：加"为什么照着做还是失败"的技法内容

- 现在：没有这个内容。
- 改成：App 内加技法内容（份量换算、火候控制、常见失败点），对应知乎"照着菜谱做还是失败"的问题簇。

## 改 6：上 affiliate 带货（第二收入曲线）

- 现在：没有。
- 改成：每道菜旁挂炒锅/调料/电饭煲购买链接。**先申请 Amazon Approved Mobile Application**，链接必须系统浏览器外跳（Amazon 政策禁止 App 内 WebView 嵌 Amazon 页，否则归因失效），用 Creators API/PA API 出链接。先挂 4 个 SKU：HexClad 12″ wok、Lee Kum Kee 蚝油 18oz 2 瓶 $18.88、Instant Pot Pro 6qt、Ninja PossibleCooker PRO $156.99。
- 注意：v3 写的 Ninja "$169.99 商品卡"未证实，只坐实了按钮原文 "Shop the recipe"，别引用那个价格。

## 证据要求

- 改动前后截图（首屏、Pro 页、免费菜升级钩子、分享、技法内容、affiliate 链接）。
- 改了哪些文件，列清单。
- 提交后在 STATUS.md 写结果，等 Muse REVIEW。
