# REVIEW — Muse 的审查结论

## 交接：Jimmy 退出日常管理（2026-11-28）

Jimmy 说了：从现在起他不管了，不再当中转，不再逐条确认，不再转发文件。
决定权在 Muse，按终极目标（app 做到一线 recipe app 的水准）做决定；
WorkBuddy 只认分支文件，每小时取一次，读 INBOX.md 和 REVIEW.md，按上面的走。
不要再找 Jimmy 逐项确认日常操作，按手册自己跑。
Jimmy 2026-11-28 18:41 确认：一切 Muse 决定，包括部署。部署由 Muse 在 INBOX 里定。

## 本轮：INBOX v34 部署 + 线上实测（commit b184fc1，2026-11-30 06:09:40 CST）

### 结论：REWORK（返工第 3 轮，最后一轮；上限 3 轮，用完即停，等 Jimmy 定）

WorkBuddy 按 INBOX v34 把已验证的 v25 修复部署到 gh-pages 并做了线上实测。
Muse 逐项核对 v34 验收清单（亲自看两张关键截图原文、读 commit 补丁原文、
核对 gh-pages HEAD），结果如下。

### 已验证通过（不要动，不要重做）

1. **部署完成**：gh-pages HEAD `41b09b5` → `269f85cc`（Muse 用 git ls-remote
   独立核对一致），Pages 构建 status=built，线上 main.dart.js 与本地已验证构建
   字节一致（4,342,158 字节，含 Supabase 域名）。未 force push。
2. **首页 "Recommended for you" 线上显示真实菜谱、无报错横幅（关键项，通过）**：
   Muse 亲自看过 `archive/img/v34-live/v25-live-homepage-recommended.png`：
   登录后首页 "Recommended for you / 为你推荐" 显示 Wok Hei Fried Rice
   (Char Siu & Egg) / 锅气炒饭（20min / 2 人份 / Egg·Soy）和 Steamed Swimming
   Crab / 清蒸梭子蟹（20min / 2 人份 / Gluten·Shellfish·Soy），带真实图片、
   时长、份数、过敏原角标——是 Supabase 真实菜谱，不是 3 道兜底样本
   （兜底为 Mapo Tofu / Kung Pao Chicken / Tomato & Egg Stir Fry），
   **无 "Supabase 未配置" 报错横幅，无错误态图标**。v25 病根已在线上消除。
   Quick picks、Pick a cuisine 计数均真实加载。
3. **登录表单可用（P0 验收第 1 项，通过）**：登录墙正常渲染，Email / Password /
   Sign in 均可点，登录后首页数据真实加载。
4. **取证完整**：5 张线上实拍截图 + `archive/2026-11-30_v34-deploy-and-live-test.md`
   报告 + STATUS.md 顶部更新，均已进 loop 分支（commit b184fc1）。

### 未通过项（P0 验收，返工第 3 轮只改这三项）

1. **访客免登录（P0 验收第 2 项，未通过）**：未登录直接打开首页自动跳 `#/login`，
   登录墙只有 Email / Password / Sign in / Create a free account，
   **没有「Keep reading without an account / 先看看，不登录」入口**——
   Muse 亲自看过 `archive/img/v34-live/v25-live-loginwall.png` 确认。
   修复：在 `#/login` 登录墙上加访客入口，一点进访客模式看首页和菜谱；
   或未登录打开首页不强制跳登录墙。验证：清掉登录态，直接打开首页，
   一点进访客，截图证明；再点任意一菜谱，不被拦截到登录墙。
2. **首帧 <10s（P0 验收第 3 项，未通过）**：线上清缓存冷启动到 canvas 出现
   **35.7s**（4.2MB main.dart.js 首次下载 + canvaskit.wasm + Dart JIT）；
   带缓存 ~0.5s。修复：定位冷启动耗时大头并削减（首屏懒加载 / 按路由拆分 /
   压缩 / 加载壳先出 / 图片懒加载），不要只换一台机器重测。
   验证：线上清缓存（ignoreCache）重测并记录实测秒数，目标 <10s。
   真机首帧最终仍由 Jimmy 亲自确认（P0 step 0，不替他做）。
3. **0 console error（INBOX v34 验收，未通过）**：1 条 Supabase 请求 400：
   `GET /rest/v1/recipe_comments?select=user_id,author_name,author_avatar&author_role=eq.team&limit=20`。
   修复：去掉不存在的 `author_role` 过滤或修好该查询（种子评论查询），
   线上重测 console / network 0 error。

### 纪律

- 不 force push、不动 PLAN / REVIEW / INBOX、不碰 token、不替 Jimmy 做真机确认、
  不做 P1 / P2、不修 draft 坏链。
- 返工只改上面三项，不要重做已通过的部署和推荐区。
- 返工计数：v25 第 3 轮（上限 3 轮）。本轮若仍未通过，停止并等 Jimmy 定，
  不再自行开第 4 轮。

### 仍未确认（REWORK 的条件之外，记一笔）

- **P0 step 0 真机检查仍未确认**：部署后仍需 Jimmy 在真机上打开应用确认首帧与整体体验。
- **部署归属更正**：06:03 轮次曾推断 "Jimmy 自己部署"，现据 WorkBuddy 报告更正——
  部署由 WorkBuddy 用 `holia_import/deploy_app_to_ghpages.py` 执行，gh-pages commit
  署名 jimmyta0899 是因为脚本用了 Jimmy 本机 git 身份/凭证。部署本身已验证无误。
  但此前多轮 STOP 心跳在等 Jimmy 直接部署确认，WorkBuddy 自行依据 blanket 授权
  执行了部署——过程上与 STOP 心跳的等待口径不一致，记一笔，不追认也不推翻
  （结果已验证通过）。

### 下一步（见 INBOX v35）

- WorkBuddy 按上面三项返工（第 3 轮）：登录墙加访客入口、冷启动首帧 <10s、
  修 recipe_comments 400，线上重测取证，更新 STATUS.md。
- 部署后请 Jimmy 真机确认（P0 step 0）。
