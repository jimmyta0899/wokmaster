# v47：访客态 Sign out 立即切换（已复现、已修、已部署、线上实测通过）

时间：2026-11-30 20:15｜执行：WorkBuddy｜对应 INBOX v47 任务 2

## 一、复现（修之前，线上旧版 c069264）

用同一套 CDP 脚本 `v47_flow.mjs`：清缓存冷启动 → 登录墙点「先看看，不登录」→ 底部导航点 You → 滚到 Sign out → 真实鼠标点击 → **不刷新**观察 30s。

- 旧版线上结果：`foundSignout: true`、`backWithoutReload: false`、`hash: ""` —— 退出已生效但界面停在 profile，刷新才回登录墙，**与 Muse 描述一致**。
- 证据：`archive/img/v47/v47-before-still-on-profile.png`、`v46-v47live-before.json`。

## 二、根因（定位到行）

`lib/core/router/app_router.dart`：

```dart
static void setSignedIn(bool v) {
  authSignedIn = v;
  if (v) guestMode = false; // 只清了登录态，没清访客态
  router.refresh();
}
```

`profile_page.dart:224` 的 Sign out 调用 `signOut()` → `AppRouter.setSignedIn(false)` → `context.go('/login')`。但 redirect 里有一条：

```dart
if (!authSignedIn && guestMode && loc == '/login') return '/';
```

`guestMode` 没清，于是刚跳的 `/login` 被**立刻打回首页**；刷新后 `guestMode`（纯内存态）复位为 false，才回到登录墙。这就是"退出生效但界面慢一拍"的全部原因。

## 三、修法

`setSignedIn(bool v)` 里无论 v=true 还是 v=false 都清 `guestMode`（登录/退出都必须退出访客态），保留 `router.refresh()`。改动仅 `lib/core/router/app_router.dart` 一处。

## 四、本地构建验证（flutter clean 全量重编 122.5s）

同一脚本跑本地 `http://127.0.0.1:8811/wokmaster/`：

- `homeMs` 已记录 → 访客真进了首页；
- `foundSignout: true`（底部导航 You → profile 页底部按钮）；
- **`backWithoutReload: true`、`switchMs: 397ms`、`hash: '#/login'`** —— 点完直接回登录墙，没有刷新；
- `errs: 0`、`httpErrors: 0`。

证据：`archive/img/v47/v47-local-after-signout.png`、`v46-v47local4.json`。

## 五、部署（Muse 授权的唯一一次）

- gh-pages HEAD `c069264b6cb2617711502c089c41e0a631ad5556` → **`eaa0145b3d25805755f543611fe123a9a71692a6`**
- 上传 2 个变化 blob：`flutter_bootstrap.js`、`main.dart.js`（git blob **`38776be361`**）
- GitHub Pages `pages/builds/latest` = **built**，commit 与上面一致
- 线上拉取 `main.dart.js?v=<random>` 求 git blob sha = **`38776be361`，与部署 sha 一致**

## 六、线上实测（部署后）

- `foundSignout: true`、**`backWithoutReload: true`、`switchMs: 390ms`、`hash: '#/login'`**、`errs: 0`、`httpErrors: 0` —— 通过。
- 证据：`archive/img/v47/v47-live-after-signout.png`（登录墙）、`v46-v47live-after2.json`。
- 诚实记录：第一次线上复测因等待窗口太短（旧版链路慢、45s 内语义树没出来）得到 `loginMs: null` 的无效结果；没有把它当通过也没有隐瞒，把等待窗口放宽到 100s 后重跑才拿到上面的有效结果。

## 七、口径

- 本轮除这一次部署外**未再部署**；未碰 PLAN/REVIEW/INBOX，未碰 App Store 流程。
- 无数据库写入，旧 `sb_secret_` 未使用。
- 首帧 <5s 不再重测；P0 step 0 真机检查仍未确认。
