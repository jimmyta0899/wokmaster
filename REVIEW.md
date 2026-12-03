# REVIEW v66 — WokMaster INBOX v63 App 改动 6 处

Date: 2026-12-03 ~11:xx CST. Verdict: **PASS**.
Auditor: Muse（亲自核验，非 STATUS 自报）。
Scope: INBOX v63（App 改动 6 处，代码完成，未上线）。顺序条件已满足：第 29 批已交付并 REVIEW v65 PASS（commit d4b1a2f），再做本批改动。

## 核验方法

- loop 分支 head：`410a4a6`（1 个提交，commit message 与 STATUS 一致）；`git compare d4b1a2f...410a4a6`：13 个文件（STATUS + 证据报告 + 4 张截图 + 4 新 dart + 9 改文件），无 gh-pages、无构建产物、无数据库写入。
- 亲读证据报告 `archive/2026-12-03_1132-v63-app-changes.md` 全文。
- 亲看 4 张截图（home / login / pro / why-it-fails）全部。
- 亲跑 grep 核对关键代码（web/index.html、manifest、app_router、affiliate_catalog、failure_fixes_page、share_sheet、home/login/profile/tonight/recipe_detail/recipe_growth_sections）。
- **未独立重跑** `flutter analyze` / `flutter build`（本机无 Flutter SDK，且 loop 分支只有 13 个改动文件、无完整源码）——两项结果按任务证据接受（见"接受项"）。详情页 UI（改 3/4/6）无本地截图（无 Supabase 配置，详情返回 null）——代码已接好，见"接受项"。

## 逐项核对

### 改 0 · slogan → "1,216 Recipes. 200 Free." ✅

- web/index.html：title `WokMaster — 1,216 Recipes. 200 Free.`，全文件 3 处。
- home_page.dart、login_page.dart：各 1 处。
- 截图：首页 hero 与登录页均显示该 slogan。
- 小差：manifest.json 的 description 是 `WokMaster — 1,216 Chinese recipes. 200 free, fully readable, and matched to your kitchen.`——数字都在，但不是 slogan 原字符串。属文案字段的合理写法，接受，不当作缺陷。

### 改 1 · 首屏定位 →"在你厨房一定能做成功" ✅

- 首页 hero：`Cook it right — in your kitchen. / 在你家厨房，一次做对。` + 灶具/克数/份量文案（Stove-matched heat, exact grams and serving math）。
- 登录页：`Cook any Chinese dish in your kitchen — matched to your stove, pans and servings. / 任何中餐都能在你家厨房做成功 —— 按你的灶具、锅具和份量适配。`
- web/index.html 静态壳 h1 同步。截图确认。

### 改 2 · Pro →"技法体系 + 体验层" ✅

- 新增 `/pro`（app_router.dart L312）与 `ProPage`/`ProContent`（pro_sheet.dart）。
- 截图：标题 `A technique system, not a bigger recipe pile / 卖技法体系，不是更大的菜谱堆`；6 项能力（灶具适配火候、精确克数与容差、份量换算、关键动作分步视频、按症状排查失败、全部 1,216 道）；`200 free recipes stay fully readable — every step, every ingredient. Pro only adds the precision layer.`；拟定价格 Monthly $6.99 / Annual $49.99（best value）/ First year $29.99（intro）/ Lifetime $149.99；Family 5 / 学生价注明"在规划中，本页不显示"；`Checkout stays closed until review passes.`；按钮 `Pro is coming after review / 评审后开放 Pro`（不产生扣款）。
- Profile 订阅卡：`Free: 200 recipes, fully readable. Pro adds the technique system + all 1,216.` → /pro。
- Tonight 付费墙：`Free shows 3 picks tonight. Pro adds the technique system and all 1,216 recipes.` → /pro。
- 价格与 v4 建议一致（$6.99/$49.99/$29.99/$149.99；家庭/学生价未在页上定价，诚实标注"在规划中"，接受）。

### 改 3 · 免费 200 道升级钩子 ✅（代码核验，无本地截图）

- `FreeRecipeUpgradeHook`（recipe_growth_sections.dart L96）：`That is the whole recipe — free, forever. / 整道菜谱都在这，永久免费。` + `Pro adds the precision layer: exact gram tolerances, heat-by-second cues, step videos and failure fixes — plus all 1,216 recipes.`
- 已接在 recipe_detail_page.dart L470（免费菜 `!isPremium` 时出现，位于步骤/社区之间）。
- 无本地截图：本地构建无 Supabase 配置，详情页返回 null，任务已如实披露。代码接线已确认，待有数据环境复核。

### 改 4 · "分享这道菜" + ManyChat comment-to-DM ✅（代码核验，无本地截图）

- `RecipeShareCta`（recipe_growth_sections.dart L14）：按钮 `Share this dish / 分享这道菜` + `Want it in a DM? Comment "recipe" on our posts and we will send this link to you. / 想要私信版？在我们的帖子下评论 "recipe"，我们会把这条链接发给你。`
- share_sheet.dart：同款 ManyChat 提示 + `Share this recipe`。
- 已接在详情页（showShareSheet 共 4 处：AppBar、RecipeShareCta onShare 等；share_sheet 已 import）。
- ManyChat 关键词自动化在站外配置，代码只提供站内动作说明与分享链接——正确，不越权。

### 改 5 · /why-it-fails，12 个失败场景 ✅

- 新增 `/why-it-fails`（app_router.dart L307）与 failure_fixes_page.dart。
- Muse 亲数：12 条，每条（英文症状 + 中文症状 + 原因 + 一个修正动作）：炒菜出水、肉老柴、酱汁只咸、菜寡淡、鸡胸发干、豆腐碎、面条粘、炒饭黏、青菜不脆、鱼土腥、饺子煮破、颜色发白。
- 截图：标题 `Why it still fails / 为什么照着做还是失败` + Holia 式引言 `I followed every step. It still didn't look like the photo. I don't know what went wrong.` + 搜索框 + 前 5 条。搜索按症状全文过滤（4 字段）。
- 与 INBOX 要求的 Holia /en/failures 模型一致。

### 改 6 · affiliate 带货，4 个 SKU ✅（代码核验，无本地截图）

- affiliate_catalog.dart：4 个 SKU 与 INBOX 一致（HexClad 12" Hybrid Wok、Lee Kum Kee Oyster Sauce 18 oz 2-pack、Instant Pot Pro 6 qt、Ninja PossibleCooker PRO）。
- `kAmazonAssociateTag = ''`（留空，未伪造）；链接为 Amazon 搜索页（`amazon.com/s?k=...`）；`ShareService.open(p.url)` 系统浏览器外跳，不嵌 App 内 WebView；佣金披露 `Affiliate links open in your browser. We may earn a commission; the price you pay does not change.`
- `AffiliateStrip`（`Gear for this dish / 这道菜的锅具/调料`）已接在详情页 L419。
- 无 Ninja "$169.99" 价格宣称（正确，v4 已纠正该价未证实）；目录里无任何价格。
- 无本地截图：同改 3/4（无 Supabase），代码接线已确认。

## 未上线 ✅

- 本提交只有源码与证据（13 个文件），无构建产物推到 gh-pages，无数据库写入，无 PLAN/REVIEW/INBOX 改动，无 force push。
- 审计未达标前不上线的前提未变：累计不符率 49.1%（580/1,216 道），仍未达到上线质量门。

## 接受项（Muse 未独立重跑，如实记录）

1. `flutter analyze` 0 error / 0 warning（7 条既有 info）与 `flutter build web --release` 成功（70.4s）——按任务证据接受；本机无 Flutter SDK、loop 分支无完整源码，无法独立重跑。所读代码语法一致，未见明显问题。
2. 改 3/4/6 的详情页 UI 无本地截图（无 Supabase，详情返回 null）——代码接线已逐项确认；有数据环境后复核一次。

## 下一步

INBOX v63 关闭。下一轮 INBOX v64：第 30 批审计（581–600），只审计不部署；改动仍不上线，等审计达标。
