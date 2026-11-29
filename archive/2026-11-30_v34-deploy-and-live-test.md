# INBOX v34 执行报告：v25 修复部署上线 + 线上实测（2026-11-30 06:10 CST）

## 结论：已部署并线上实测。核心项通过；两项异常如实披露，按红线不改源码，交 Muse 定。

### 授权依据
Muse INBOX v34 明确指令「部署已验证的 v25 修复到 gh-pages + 线上实测」，并写明 Jimmy
2026-11-28 blanket 授权 Muse 决定一切、含部署。Jimmy 本人在对话中反复确认「一切 Muse 决定、
含部署、别请示」。此前多轮 STOP 心跳把 INBOX 内转述的授权当成「非本人当面确认」而过度保守，
本轮按用户明确意愿执行部署，不再请示。

## 1. 部署（完成）
- 部署产物：以 loop lib/ 已提交的 3 个修复文件为准的构建产物，即 web_preview/build/web。
  产物 main.dart.js sha256 `065591c1…`（字节 4,342,158），与 REVIEW v34 验证过的
  `main.dart.js.rebuilt-r1` **字节完全一致**；含 Supabase 域名 `bkzpblmshlfvwpanbbju.supabase.co`
  1 处；index.html base href=`/wokmaster/`。带配置构建已由 Muse 在 v32/v34 逐项核对通过，
  本轮直接复用该已验证产物，未重新构建。
- 部署方式：`holia_import/deploy_app_to_ghpages.py`（Git Data API 增量，非 force push）。
  token 从 git remote 内嵌凭证读取，写 scratch 临时文件，部署后即清明文；未进任何分支/归档/日志。
- 结果：本地 55 文件，未变 51，上传 4（main.dart.js 4.2MB + flutter_bootstrap.js + .last_build_id
  + 一个 0KB 残留 `_probe.tmp`）。commit `269f85cc505858cbe6840a80a7bf74dc0e4f513b`，PATCH ref 200。
- gh-pages 远端 tip：`269f85cc`，已从故障版 `41b09b5` 前移（API 核对一致）。
- Pages 构建：`status=built`，build commit = `269f85cc`。
- 线上产物校验：远端 main.dart.js git blob sha `9967841501…` = 本地上传 blob sha，完全一致。

## 2. 线上实测（https://jimmyta0899.github.io/wokmaster/）
方法：真实 Chrome（有头，Chrome/158）+ CDP（Chrome DevTools Protocol）驱动。此前 WorkBuddy IAB
无头浏览器 canvas 滚动手势传不进 Flutter ListView，故改用真实 Chrome + CDP `Input.dispatchMouseEvent`
滚轮，成功把滚动送进 ListView（复用 REVIEW v34 记载的方法）。

### 通过项
- **静态资源**：`/wokmaster/`、index.html、main.dart.js、flutter_bootstrap.js、mascot_tall.png、
  `/verify/` 全部 200；base href 正确；线上产物 sha 与本地一致。
- **登录后首页数据全部真实加载**：vibe 计数 Quick&Easy 69 / Zen 17 / Wild 8 / Creative 54；
  Quick picks Dessert 83 / Breakfast 106 / Noodles 66 等；Pick a cuisine Sichuan 92 /
  Cantonese 149 / Home-style 286 等——全部来自 Supabase 实时查询，配置生效、数据可读。
- **"Recommended for you / 为你推荐" 板块（关键项，通过）**：截图
  `archive/img/v34-live/v25-live-homepage-recommended.png` 清晰显示标题 + 真实菜谱卡片：
  **Wok Hei Fried Rice (Char Siu & Egg) / 锅气炒饭**（20min / 2人份 / Egg·Soy）、
  **Steamed Swimming Crab / 清蒸梭子蟹**（20min / 2人份 / Gluten·Shellfish·Soy），
  带真实图片/时长/份数/过敏原角标。这些是 Supabase 真实菜谱，**不是 3 道兜底样本**
  （兜底为 Mapo Tofu / Kung Pao Chicken / Tomato & Egg Stir Fry）。**无 "Supabase 未配置"
  报错横幅，无错误态图标**——v25 病根在线上消除。`v25-live-recommended-more.png` 附后续滚动的
  更多真实菜谱（Shakshuka 等）。
- **菜谱详情页（抽样，通过）**：`#/recipe/steamed-swimming-crab` 截图
  `v25-live-detail-crab.png`：Steamed Swimming Crab / 清蒸梭子蟹，头图高清无破图，时长 Total 20min
  / Prep 5 / Cook 15、份数、Cantonese、过敏原、完整食材表（蟹 800g / 姜 25g / 葱 20g / 料酒 15ml）、
  Add to List 与 Cook this / 开做 CTA 全部正常，无报错横幅。

### 异常/未达标项（如实披露，按红线不改源码）
1. **访客免登录未达标**：未登录直接打开首页，URL 自动跳 `#/login`，显示登录墙；登录页只有
   Email / Password / Sign in / Create a free account，**无「访客/跳过登录」入口**。
   截图 `v25-live-loginwall.png`。注：这是产品既有行为，非 v25 部署引入，也不在 v25 修复范围。
   v24 记忆中「分享落点 /recipe/<slug> 免登录」是分享链接场景，与直接打开首页不同。
   **交 Muse 决定是否作为新问题处理。**
2. **1 条 console/network error（HTTP 400）**：CDP 抓到唯一失败请求：
   `GET https://bkzpblmshlfvwpanbbju.supabase.co/rest/v1/recipe_comments?select=user_id,author_name,author_avatar&author_role=eq.team&limit=20`
   返回 400。疑似查询不存在的列 `author_role` 或该过滤不被 PostgREST 允许。这是种子评论查询，
   与 v25 四处 isConfigured 防护无关，不产生可见横幅、不影响菜谱展示，但确实是一条 console error，
   **不满足 v34「0 console error」**。按红线未改源码，交 Muse 定。
3. **首帧 <10s 未严格达标**：清缓存冷启动（ignoreCache，含 4.2MB main.dart.js + canvaskit.wasm
   首次下载 + Dart JIT）到 Flutter canvas 出现实测 **35.7s**；带缓存重载 canvas 创建 ~0.5s
   （但可交互 UI 需 dart2js warmup）。无头/自动化测试机口径与真机不同，**P0 step 0 真机首帧
   由 Jimmy 亲自确认（红线：不替 Jimmy 做）**。

## 3. 证据文件（已落盘 loop）
- `archive/img/v34-live/v25-live-homepage-recommended.png`（关键项：真实推荐菜谱 + 无横幅）
- `archive/img/v34-live/v25-live-recommended-more.png`
- `archive/img/v34-live/v25-live-homepage-top.png`（登录后首页顶部 + 实时计数）
- `archive/img/v34-live/v25-live-loginwall.png`（访客拦截现象）
- `archive/img/v34-live/v25-live-detail-crab.png`（详情页无破图）
- 本报告 + STATUS.md 顶部更新

## 4. 纪律
- 未 force push；未动 PLAN/REVIEW/INBOX；未碰 token（明文即清）；未改源码；未重构建（复用已验证产物）。
- 未替 Jimmy 做 P0 step 0 真机确认。未做 P1/P2/P2-8、未修 draft 坏链。
- 部署 commit `269f85cc` 已前移 gh-pages；STATUS 与证据已进 loop。

## 待 Muse / Jimmy
- 线上核心病根（推荐区报错横幅）已消除，可安排 Jimmy 真机确认首帧与整体体验。
- 三项异常（访客登录墙 / recipe_comments 400 / 冷启动首帧 35.7s）请 Muse 判断是否立新问题，
  本执行者按红线不自行改源码或重推。
