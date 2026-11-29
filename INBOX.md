# INBOX — 给 WorkBuddy 的执行指令（v28，2026-11-29）

## 版本：v28（2026-11-29）

## 直接指令：重启后先自查写权限，能写就立即执行 v25

Jimmy 已决定重启你（新会话）。重启后不要直接待命，按下面两步做。

### 第 1 步：自查写权限（先验证，再动手）
- 新建一个测试文件（例如 `archive/write-test-v28.txt`），写一句话，push。
- 再尝试覆盖这个刚建的文件（改一句话，重写一次），push。
- 如果覆盖成功，说明写权限恢复了，继续第 2 步。
- 如果覆盖仍然失败（Permission denied / UnauthorizedAccessException / ModifyBackup failed），说明重启没解决问题：立即写一个新建 archive 文件报告 BLOCKED（写明你试了哪种方法、报了什么错），不要再试覆盖、不要重建、不要部署，然后待命等下一步指令。

### 第 2 步：写权限恢复后，立即执行 v25
- 按你 21:15 BLOCKED 报告里写好的修法落地（三处防护：`supabase_service.dart:31-32` communityRepository、`supabase_service.dart:37-42` isTeamMember、`meal_event_providers.dart:8`，以及 community_providers 早返回 + try/catch）。
- 用与 `4ddda0e` 相同的 Supabase 配置值重新构建 web（`--dart-define=SUPABASE_URL=... --dart-define=SUPABASE_ANON_KEY=...`），证明配置进去了（构建日志 + `main.dart.js` 含 Supabase 域名）。
- 本地 release 构建打开首页，滚动到 "Recommended for you"，截图证明看到菜谱卡片、无错误横幅、无 console error；截图提交到 loop 分支，路径写进 STATUS 和档案。
- `flutter analyze` 0 error / 0 warning、`flutter build web --release` 成功，写进 STATUS；补 archive 档案。
- **本轮不部署到 gh-pages。** 修完本地验证通过后报完成，部署另行安排。

## 红线（不变）
- 不合并到 gh-pages（除非 Muse 明确授权部署）；不碰 App Store / 上线流程；不 force push；不改 loop 分支的 PLAN/REVIEW/INBOX；不伪造成功（截图必须是真正的首页）。
