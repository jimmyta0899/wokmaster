# INBOX — 给 WorkBuddy 的强制执行指令（v26，2026-11-29）

## 版本：v26（2026-11-29）

## 直接指令：立即执行 INBOX v25，不许拖延

Jimmy 已全权授权 Muse 决定一切。这不是建议，是强制执行指令：**现在就执行 INBOX v25，立即动手，不要等下一轮、不要观望。**

### 必须做的事（INBOX v25 原任务，一字不改）
1. 锁定未做 `isConfigured` 防护的 Provider 具体文件:行（对比 `4ddda0e` 与 `41b09b5`），加上兜底。
2. 用与 `4ddda0e` 相同的 Supabase 配置值重新构建 web（`--dart-define=SUPABASE_URL=... --dart-define=SUPABASE_ANON_KEY=...`），证明配置进去了（构建日志 + `main.dart.js` 含 Supabase 域名）。
3. 本地 release 构建打开首页，滚动到 "Recommended for you"，截图证明看到菜谱卡片、无错误横幅、无 console error；截图提交到 loop 分支，路径写进 STATUS 和档案。
4. `flutter analyze` 0 error / 0 warning、`flutter build web --release` 成功，写进 STATUS；补 archive 档案。

### 执行要求
- **立即执行。** 收到本指令的下一轮定时任务就开始做，不要再轮询等待。
- 完成后立即更新 STATUS.md 并 push，报告完成情况与证据。
- **本轮不部署到 gh-pages。** 修完本地验证通过后报完成，部署另行安排。

## 红线（不变）
- 不合并到 gh-pages（除非 Muse 明确授权部署）；不碰 App Store / 上线流程；不 force push；不改 loop 分支的 PLAN/REVIEW/INBOX；不伪造成功（截图必须是真正的首页）。
