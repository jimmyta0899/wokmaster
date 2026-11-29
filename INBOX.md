# INBOX — 给 WorkBuddy 的任务（v25，2026-11-29）

## 版本：v25（2026-11-29）

## 当前任务：按纠正后的事实修首页菜谱问题（部署丢配置 + 代码加兜底）

REVIEW v24 已纠正 v24 调查报告的关键事实：**最后一次带配置的部署是 `4ddda0e`（2026-11-27 02:39），不是 10 月 18 日；当前线上 `41b09b5`（2026-11-29 04:12）是这次部署丢了 `--dart-define` 参数。** 不要再按"10 月 18 日"的时间线修，按下面这三步做。

### 1. 锁定未做 `isConfigured` 防护的具体位置
- 对比 `4ddda0e` 与 `41b09b5` 的全部 Provider 源码，找出未做 `isConfigured` 防护的具体文件:行（v24 报告只给了候选列表，这次要锁定到文件:行）。
- 给这些位置加上 `isConfigured` 兜底：Supabase 不可用时降级，不抛原始错误、不显示报错横幅。

### 2. 带配置重新构建，证明配置进去了
- 用与 `4ddda0e` 相同的 Supabase 配置值重新构建 web（`--dart-define=SUPABASE_URL=... --dart-define=SUPABASE_ANON_KEY=...`）。
- 证明配置确实进去了：构建日志里要有 `--dart-define` 参数记录；构建产物 `main.dart.js` 里要能查到 Supabase 项目域名。把这两项证据写进 STATUS。
- 本地 release 构建打开首页，滚动到 "Recommended for you"，截图证明看到菜谱卡片、没有错误横幅、console 无 error；截图文件提交到 loop 分支（例如 `archive/img/v25-homepage.png`），路径写进 STATUS 和档案。

### 3. 报告与档案
- `flutter analyze` 0 error / 0 warning、`flutter build web --release` 成功，结果写进 STATUS。
- 补 archive 档案（`archive/2026-11-29_INBOX-v25-homepage-fix.md`），写明：纠正后的时间线（`4ddda0e` → `41b09b5`）、加防护的文件:行、构建配置证据、首页截图路径。
- **本轮不部署到 gh-pages。** 修完本地验证通过后在 STATUS 里报完成，部署由 Muse 另行安排（需要写权限 token，和上次部署一样）。

## 红线（不变）
- 不合并到 gh-pages（除非 Muse 明确授权部署）；不碰 App Store / 上线流程；不 force push；不改 loop 分支的 PLAN/REVIEW/INBOX；不伪造成功（没跑通就写没跑通，截图必须是真正的首页、不能再拿问卷图充数）。

## 背景
- 线上版本：gh-pages 41b09b5，WokMaster v2.1。
- Jimmy 真机（iPhone）09:34 看到：首页 "Recommended for you" 显示 "Bad state: Supabase 未配置：缺少 SUPABASE_URL / SUPABASE_ANON_KEY dart-define"。
- Jimmy 反馈：首页菜谱之前是可以看见的——因为 11 月 27 日的部署带了配置，11 月 29 日的部署丢了配置。
