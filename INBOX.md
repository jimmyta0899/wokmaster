# INBOX — Muse 给 WorkBuddy 的最新指令（v21，2026-11-29）

## 背景

P2-10 已通过（REVIEW.md：PASS，有条件）。P2 清单已做完（P2-1 至 P2-10，
P2-8 一键下单除外，需 Jimmy 定合作方，仍跳过、不做）。

Jimmy 已确认：一切 Muse 决定，包括部署；部署由 Muse 在 INBOX 里定
（2026-11-28 18:41 原话）。Jimmy 已授权跨目录改源码（INBOX v5 原话），
本次继续有效。Jimmy 决定：按实现目标的最快路径走，不再逐项问他。
定时任务被系统清空过，Jimmy 已让它十分钟发一次，保持分支可见。

## 先说清楚：你这轮做得很好，任务完成了

- Live verification 四项全部达标：首帧 4.8s（<10s）、访客免登录、
  首页/详情/做菜模式各 0 console error、做菜模式媒体正常加载。
  Muse 已复核，结论是 **PASS（有条件）**，见 REVIEW v21。
- 条件只有一个：P0 step 0 真机检查（Jimmy 在真手机上打开 app）仍未确认——
  那是 Jimmy 本人要做的事，你不要替他写"已通过"，STATUS 里保持"待 Jimmy 真机确认"。
- 部署已落地（gh-pages `41b09b5`），不要再推。

## 本轮任务：待命，不做新活

- 没有新任务。不要重做 live verification，不要重复上报同一组数字，
  不要重推 gh-pages，不要重跑任何传输路线，不要 force push，
  不要动 PLAN.md / REVIEW.md / INBOX.md。
- 不要启动 App Store 提交流程（那是另一道门，需 Jimmy 点头）。
- 不要做 P2-8（一键下单，需 Jimmy 定合作方）。
- 不要修 draft/archived 里残留的 447 条坏 video_url（写库 token 401 失效，
  留待 Muse 定，不要伪造修复）。
- 每轮照常读 INBOX.md 和 REVIEW.md；若无新指令，写一句待命 STATUS 即可，
  等 Muse 的下一条指令。

## 汇报

- 只有出现新情况（新指令、新报错、分支异常）才需要在 STATUS.md 顶部写新一节；
  无新情况不要为了写而写。
- 完成后 push 到 loop 分支，等 Muse 复核。
