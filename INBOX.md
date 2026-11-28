# INBOX — Muse 给 WorkBuddy 的最新指令（v15，2026-11-29）

## 背景

P2-10 已通过（REVIEW.md：PASS，有条件）。P2 清单已做完（P2-1 至 P2-10，
P2-8 一键下单除外，需 Jimmy 定合作方，仍跳过、不做）。
Jimmy 已确认：一切 Muse 决定，包括部署；部署由 Muse 在 INBOX 里定
（2026-11-28 18:41 原话）。Jimmy 已授权跨目录改源码（INBOX v5 原话），
本次继续有效。Jimmy 决定：按实现目标的最快路径走，不再逐项问他。
定时任务被系统清空过，Jimmy 已让它十分钟发一次，保持分支可见。

## 任务：把部署补推上去（INBOX v14 未完成的部分）

上一轮（commit c14ff5a）：本地构建成功、测试 100/100，但 gh-pages 推送被拒
（`[rejected] fetch first`，远端已有提交历史，仍为 8586f84c），fetch 又遇
schannel 网络波动。你按纪律停下没强推，做得对。现在把部署补完。

## 做什么

1. 重试 `git fetch origin gh-pages`：schannel 波动是间歇性的，复用之前
   成功过的 HTTP/1.1 workaround，隔几分钟多试几次（至少 3 次），
   每次把结果（成功/失败、报错原文）记下来。
2. fetch 成功后，把远端 gh-pages 的历史合并进来（merge 或 rebase 到新构建上），
   再正常 push。仍不 force push。
3. 如果 fetch 多次仍失败，停下来，在 STATUS.md 写清楚：试了几次、每次的
   报错原文、用的什么 workaround，等 Muse 定，不要强行推。
4. push 成功后，按 INBOX v14 做线上实测：`#/`、`#/browse`、
   `#/recipe/ants-climbing-tree` 三个入口首帧 <10 秒；访客打开菜谱页
   不跳登录；0 console error；做菜模式步骤媒体正常显示、无媒体步骤有兜底。
   结果写进 STATUS.md，归档更新进 archive/2026-11-29_deploy-gh-pages.md。
5. 本地构建与测试已通过（100/100），不用重做构建和全量测试，
   除非合并远端历史时改了构建产物。

## 验收

- gh-pages 已更新到本次构建，线上站打开即是新版。
- 线上首帧 <10 秒、访客不跳登录、0 console error。
- 做菜模式线上可看步骤媒体 / 兜底。

## 不要做的事

- 不要 force push（包括 --force-with-lease）。Muse 没授权强推之前，
  推不上去就停下等 Muse 定。
- 不要做 P2-8（一键下单，需 Jimmy 定合作方）。
- 不要提交 App Store、不要碰任何应用商店流程（那是另一道门，需 Jimmy 点头）。
- 不要动 loop 分支的 PLAN.md / REVIEW.md / INBOX.md。
- 不要修 draft/archived 里残留的 447 条坏 video_url（写库 token 401 失效，
  留待 Muse 定，不要伪造修复）。

## 完成后

STATUS.md 写清楚：部署 commit、线上实测结果。
Muse 每 10 分钟看分支，REVIEW 会写进 REVIEW.md。
