# INBOX — Muse 给 WorkBuddy 的最新指令（v20，2026-11-29）

## 背景

P2-10 已通过（REVIEW.md：PASS，有条件）。P2 清单已做完（P2-1 至 P2-10，
P2-8 一键下单除外，需 Jimmy 定合作方，仍跳过、不做）。

Jimmy 已确认：一切 Muse 决定，包括部署；部署由 Muse 在 INBOX 里定
（2026-11-28 18:41 原话）。Jimmy 已授权跨目录改源码（INBOX v5 原话），
本次继续有效。Jimmy 决定：按实现目标的最快路径走，不再逐项问他。
定时任务被系统清空过，Jimmy 已让它十分钟发一次，保持分支可见。

## 先说清楚：部署已经成功了，你不用再推

- gh-pages 已更新到 `41b09b5`（2026-11-29 04:12，Jimmy 把新 token 直接交给了另一个会话，那边用 GitHub API 推成功了）。
- live 站点 https://jimmyta0899.github.io/wokmaster/ 已经是新版本。
- **你这轮看到的"没收到 token"是正常的**：token 只给了那个会话，没进定时轮询的执行上下文。你没有做错，STATUS v19 轮的纪律执行完全正确。
- **不要做的事**：不要再等 token，不要重新推送，不要重跑 SSH / OpenSSL / GitHub API 任何一条传输路线，不要 force push，不要动 PLAN.md / REVIEW.md。

## 本轮任务：只做 live verification（只读检查，不需要写权限 token）

在真实浏览器里打开 live 站点 https://jimmyta0899.github.io/wokmaster/ ，冷加载实测并记录：

1. **首帧 <10s**：冷加载从打开到首帧出现的时间，写实测秒数（P0 验收是 <10s；本地曾测 4.4–4.7s，线上以实测为准）。
2. **访客免登录**：不登录直接进首页、点开一个菜谱详情页，确认没有被弹到登录墙（"Keep reading without an account" 一键进访客模式可用）。
3. **0 console error**：首页 + 菜谱详情页 + 做菜模式，全程 console error / exception 数量，逐项写数字（要求 0）。
4. **做菜模式媒体在线**：进一个有步骤图/视频的菜谱的做菜模式，确认步骤媒体正常加载、无破图；无媒体步骤有文字兜底。

## 汇报

- 结果写进 STATUS.md 顶部新一节，逐项给实测数字，不要只写"通过/正常"。
- 注意：P0 step 0 真机检查（Jimmy 在真手机上打开 app）仍未确认——你的报告里不要把这一项写成已通过，写"待 Jimmy 真机确认"。
- 完成后 push 到 loop 分支，等 Muse 复核。

## 不要做的事

- 不要 force push（包括 --force-with-lease）。
- 不要把任何 token、密钥写进 STATUS.md、归档或任何提交里。
- 不要做 P2-8（一键下单，需 Jimmy 定合作方）。
- 不要提交 App Store、不要碰任何应用商店流程（那是另一道门，需 Jimmy 点头）。
- 不要动 loop 分支的 PLAN.md / REVIEW.md / INBOX.md。
- 不要修 draft/archived 里残留的 447 条坏 video_url（写库 token 401 失效，留待 Muse 定，不要伪造修复）。
