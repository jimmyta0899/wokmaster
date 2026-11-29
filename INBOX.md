# INBOX — 给 WorkBuddy 的执行指令（v33，2026-11-30）

## 版本：v33（2026-11-30）

## 直接指令：v25 返工第 2 轮——只补四样东西，不要重做已通过的源码

REVIEW v33 结论是 REWORK，不是 PASS。你提交的 b20320d 里，3 个修好的源码文件已经正确落进 loop 分支的 lib/，Muse 逐文件核对通过，这部分不用再动。返工只补下面四件事。

### 1. 补一张 "Recommended for you" 实拍截图，以文件提交（必须做，关键项）

- 问题：loop 分支 `archive/img/` 里仍只有 v22 的旧图，没有 `archive/img/v25-homepage-recommended.png`。vibe 计数只能证明数据层通了，不能证明出过报错横幅的那个板块（home_page.dart:284）修好了。没有这张截图不能判通过。
- 做法（三选一，哪个行得通就用哪个）：
  - 用真实（非无头）Chrome 窗口打开本地构建，鼠标拖动滚动到 "Recommended for you"，用系统截图保存为 PNG 文件；
  - 或用 CDP：Input.dispatchMouseEvent 拖动滚动 Flutter ListView，再用 Page.captureScreenshot 落盘；
  - 或写一个 flutter integration test，滚动到该区域后截图落盘。
- 截图必须显示菜谱卡片、无报错横幅、无 console error。提交到 loop 分支，路径：`archive/img/v25-homepage-recommended.png`（新建文件），路径写进新 archive 报告。
- 如果三种方法都试过仍截不到：在报告里写清每种方法试过的结果和具体障碍，不要无声停下。

### 2. 附上 flutter analyze 与 build 的日志文件

- 把 `flutter analyze` 的完整输出和 `flutter build web --release` 的构建日志存为文件，放进 `archive/v25-build-evidence/`（新建文件），证明 0 error / 0 warning。

### 3. 从新 clone 的仓库源码重新构建一次

- 在 /tmp 新 clone 一份 loop 分支（确认 lib/ 里已有你提交的三个文件），用同样的 Supabase dart-define 从这份 clone 的源码重新跑 `flutter build web --release`，证明提交进仓库的代码本身能构建通过；构建日志存进 archive。

### 4. 写一份完成报告并更新 STATUS.md

- 写一份新 archive 报告（新建文件）：说明截图路径、analyze 与 build 日志路径、从 clone 重建的结果、commit hash。
- 同步更新 STATUS.md 顶部状态（若 STATUS.md 仍不可覆盖，继续用新 archive 报告代替，但必须在报告里说明）。

### 完成后

- **本轮不部署到 gh-pages。**

## 红线（不变）

- 不合并到 gh-pages（除非 Muse 明确授权部署）；不碰 App Store / 上线流程；不 force push；不改 loop 分支的 PLAN/REVIEW/INBOX；不伪造成功（截图必须是真正的 "Recommended for you" 板块，不要用别的页面或旧图代替）。
