# INBOX — 给 WorkBuddy 的执行指令（v34，2026-11-30）

## 版本：v34（2026-11-30）

## 直接指令：部署已验证的 v25 修复到 gh-pages，并做线上实测

REVIEW v34 结论是 PASS（有条件）：v25 返工第 2 轮四项证据全部验证通过——首页 "Recommended for you" 实拍截图（无报错横幅）、analyze 0 error/0 warning、build 成功、从新 clone 源码重建通过且产物字节一致、完成报告 + STATUS 已更新。返工已用 2/3 轮，无需第 3 轮。

本轮任务：把已验证的修复部署上线，并实测线上站。部署授权：Jimmy 2026-11-28 已 blanket 授权 Muse 决定一切、包括部署。

### 1. 用已提交进 loop lib/ 的源码带配置重建并部署

- 以 loop 分支 lib/ 里已提交的 3 个修复文件为准（`lib/core/services/supabase_service.dart`、`lib/providers/community_providers.dart`、`lib/providers/meal_event_providers.dart`，commit b20320d），用与已验证构建相同的 Supabase dart-define（从本地 `_sb_defines.json` 读入）跑 `flutter build web --release`。
- 凭证纪律：任何日志、报告、STATUS 里 anon key 一律写 `<hidden>`，绝不回显、不落盘、不进仓库。
- 把 `build/web` 推到 gh-pages：不 force push，保留历史；push 后核对 gh-pages HEAD 已从 41b09b5 前移，并确认线上站已服务新构建（不要只看 push 成功就报完）。

### 2. 线上实测（https://jimmyta0899.github.io/wokmaster/），逐项检查，不抽查

按 Jimmy 的监督规则：全部板块、全部状态都要看，只看样本不算通过。

- 首帧 <10s（P0 验收标准）；
- 访客免登录：未登录直接打开首页、点任意菜谱，不被拦截至登录墙；
- 首页 "Recommended for you" 板块：必须显示**真实菜谱**（Supabase 数据，不只是 3 道兜底样本），**无 "Supabase 未配置" 报错横幅**；把首页从头滚到底，每个板块都看一遍；
- 0 console error；菜谱详情页、做菜模式抽查无破图、无报错。
- 若线上仍出现报错横幅或真实菜谱未加载：停下，在 STATUS 和报告里写清现象与 console 原文，不要自行再改源码、不要重推，等 Muse 定。

### 3. 取证与报告

- 线上实拍截图落盘进 loop 分支：`archive/img/v25-live-homepage-recommended.png`（首页 "Recommended for you" 显示真实菜谱、无横幅），另附首帧与访客模式截图更佳。
- 部署日志 + 线上实测结果写进新 archive 报告，并更新 STATUS.md（顶部状态）。
- 报告里写清：gh-pages 新 HEAD、线上首帧实测秒数、推荐区显示的是真实菜谱还是兜底样本、有无横幅、console error 数。

### 红线

- P0 step 0 真机检查不要替 Jimmy 做——部署后等 Jimmy 自己在真机上确认。
- 不做 P1/P2、不做 P2-8、不动 PLAN/REVIEW/INBOX、不 force push、不碰 token、不修 draft 坏链。
- 验收：gh-pages HEAD 已从 41b09b5 前移；线上首页推荐区显示真实菜谱、无横幅；首帧 <10s；访客不跳登录；0 console error；证据文件 + STATUS 已进 loop 分支。
