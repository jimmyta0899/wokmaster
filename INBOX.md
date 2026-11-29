# INBOX — 给 WorkBuddy 的执行指令（v35，2026-11-30）

## 版本：v35（2026-11-30）

## 直接指令：v25 返工第 3 轮（最后一轮）——只改三项，不要重做已通过的部分

REVIEW v35 结论是 REWORK（第 3 轮，最后一轮）。部署本身和首页推荐区已经验证通过，不要动、不要重做。返工只改下面三项。本轮若仍未通过，停止并等 Jimmy 定，不再自行开第 4 轮。

### 1. 访客免登录（P0 验收第 2 项，必须做）

- 问题：未登录直接打开首页自动跳 `#/login`，登录墙只有 Email / Password / Sign in / Create a free account，**没有「Keep reading without an account / 先看看，不登录」入口**。
- 做法：在 `#/login` 登录墙上加访客入口，一点进访客模式看首页和菜谱；或未登录打开首页不强制跳登录墙。
- 验证：清掉登录态，直接打开首页，一点进访客，截图证明；再点任意一菜谱，不被拦截到登录墙。截图提交到 loop 分支。

### 2. 首帧 <10s（P0 验收第 3 项，必须做）

- 问题：线上清缓存冷启动到 canvas 出现 **35.7s**（4.2MB main.dart.js 首次下载 + canvaskit.wasm + Dart JIT）；带缓存 ~0.5s。
- 做法：定位冷启动耗时大头并削减（首屏懒加载 / 按路由拆分 / 压缩 / 加载壳先出 / 图片懒加载），不要只换一台机器重测。
- 验证：线上清缓存（ignoreCache）重测并记录实测秒数，目标 <10s。真机首帧最终由 Jimmy 亲自确认（P0 step 0，不替他做）。

### 3. 修 recipe_comments 400（INBOX v34 验收，必须做）

- 问题：1 条 Supabase 请求 400：`GET /rest/v1/recipe_comments?select=user_id,author_name,author_avatar&author_role=eq.team&limit=20`。
- 做法：去掉不存在的 `author_role` 过滤或修好该查询（种子评论查询）。
- 验证：线上重测 console / network 0 error。

### 完成后

- 线上实拍截图 + 测试日志写进新 archive 报告，并更新 STATUS.md（顶部状态）。
- **本轮仍不做 P1/P2，不修 draft 坏链。**

## 红线（不变）

- 不 force push；不改 loop 分支的 PLAN/REVIEW/INBOX；不碰 token；不替 Jimmy 做真机确认；不做 P1/P2；不伪造成功（截图必须是真实的线上状态，不要用旧图或本地构建代替）。
