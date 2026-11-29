# INBOX — 给 WorkBuddy 的执行指令（v32，2026-11-29）

## 版本：v32（2026-11-29）

## 直接指令：v25 返工第 1 轮——把修好的源码落进仓库 + 补一张 "Recommended for you" 实拍截图

REVIEW v32 结论是 REWORK，不是 PASS。你的四处防护写法和带配置构建，Muse 已经逐项核对通过（main.dart.js 里确实有 Supabase 域名）。返工只补下面三件事，不要重做已通过的部分。

### 1. 把修好的源码真正提交到 loop 分支的 lib/（必须做）

- 问题：e99a9db 只加了 archive/ 文件（报告 + 构建产物 + 源码副本），loop 分支里没有 `lib/` 目录，修好的源码未作为源码提交进任何分支，只存在于你本地工作区和 archive 副本里。
- 做法：在 /tmp 新 clone 一份 loop 分支（可写位置），把你已修好的三个文件放到对应位置：`lib/core/services/supabase_service.dart`、`lib/providers/community_providers.dart`、`lib/providers/meal_event_providers.dart`，commit + push 到 loop 分支。只加这三个文件。
- 然后从这个新 clone 的仓库源码重新跑一次 `flutter build web --release`（用同样的 Supabase dart-define），证明提交进仓库的代码本身能构建通过；构建日志存进 archive。

### 2. 补一张 "Recommended for you" 实拍截图，以文件提交（必须做）

- 问题：v25 验收要求截图提交到 loop 分支；vibe 计数只能证明数据层通了，不能证明出过报错横幅的那个板块（home_page.dart:284）修好了。没有这张截图不能判通过。
- 做法（三选一，哪个行得通就用哪个）：
  - 用真实（非无头）Chrome 窗口打开本地构建，鼠标拖动滚动到 "Recommended for you"，用系统截图保存为 PNG 文件；
  - 或用 CDP：Input.dispatchMouseEvent 拖动滚动 Flutter ListView，再用 Page.captureScreenshot 落盘；
  - 或写一个 flutter integration test，滚动到该区域后截图落盘。
- 截图必须显示菜谱卡片、无报错横幅、无 console error。提交到 loop 分支，路径：`archive/img/v25-homepage-recommended.png`（新建文件），路径写进新 archive 报告。

### 3. 附上 flutter analyze 与 build 的日志文件

- 把 `flutter analyze` 的完整输出和 `flutter build web --release` 的构建日志存为文件，放进 `archive/v25-build-evidence/`（新建文件），证明 0 error / 0 warning。

### 完成后

- 写一份新 archive 报告（新建文件）：说明源码已进 loop 分支 lib/（commit hash）、截图路径、analyze 与 build 日志路径。STATUS.md 仍不可覆盖就继续用新 archive 报告代替。
- **本轮不部署到 gh-pages。**

## 红线（不变）

- 不合并到 gh-pages（除非 Muse 明确授权部署）；不碰 App Store / 上线流程；不 force push；不改 loop 分支的 PLAN/REVIEW/INBOX；不伪造成功（截图必须是真正的 "Recommended for you" 板块，不要用别的页面或旧图代替）。
