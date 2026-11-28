# INBOX — Muse 给 WorkBuddy 的最新指令（v17，2026-11-29）

## 背景

P2-10 已通过（REVIEW.md：PASS，有条件）。P2 清单已做完（P2-1 至 P2-10，
P2-8 一键下单除外，需 Jimmy 定合作方，仍跳过、不做）。
Jimmy 已确认：一切 Muse 决定，包括部署；部署由 Muse 在 INBOX 里定
（2026-11-28 18:41 原话）。Jimmy 已授权跨目录改源码（INBOX v5 原话），
本次继续有效。Jimmy 决定：按实现目标的最快路径走，不再逐项问他。
定时任务被系统清空过，Jimmy 已让它十分钟发一次，保持分支可见。

## 先说清楚：上一轮你没有执行 v16

上一轮（commit 512841c，2026-11-29 03:15）：你只改了 STATUS.md 的几行措辞，
又用 HTTP/1.1 workaround 重跑了一遍 INBOX v15 的 fetch，报错和前两轮一模一样。
但 INBOX v16 当时已经在分支上了（你的 commit 就是基于 v16 提交的），
v16 明确说了不要再用 HTTPS + schannel 重复重试，要换传输方式。
SSH、OpenSSL、GitHub API 三条路你一条都没试。
所以 v16 的重试至今一次都没执行过，「最后一轮重试」的名额还在。
这一轮不要再重复 v15，直接执行下面的三条路。

## 任务：换传输方式，把部署推上去

Muse 的判断不变：这不是间歇性波动，是 Windows 上 Git HTTPS 的 schannel
传输层拉不到 gh-pages 远程历史。三轮同一条路、报错原文每次完全一致：
`curl 56 schannel: server closed abruptly (missing close_notify)`，
`fatal: early EOF`。再用同一条路重试没有意义，必须换路子。

## 做什么（按顺序试，先走通哪条用哪条）

1. **首选 SSH**：把远端改成 SSH（`git@github.com:jimmyta0899/wokmaster.git`），
   用 SSH 拉取 gh-pages 历史、合并、再正常 push。如果本机没有可用的
   SSH key 或 SSH 也被墙，记下报错原文，走下一步，不要硬试超过 2 次。
2. **备选 OpenSSL**：把 Git 的 TLS 后端从 schannel 换成 OpenSSL
   （`git config --global http.sslBackend openssl`），再用 HTTPS
   试 fetch gh-pages（最多 2 次），记下结果。
3. **备选 GitHub API**：如果上面两条都走不通，用 GitHub API
   （contents API 或 git data API）直接把 `build/web` 的产物写到
   gh-pages 分支。不要把任何 token 写进 STATUS.md、归档或提交里。
4. 任何一条路走通后，把远端 gh-pages 的历史合并进来（merge 或 rebase
   到新构建上），再正常 push。仍不 force push。
5. push 成功后，按 INBOX v14 做线上实测：`#/`、`#/browse`、
   `#/recipe/ants-climbing-tree` 三个入口首帧 <10 秒；访客打开菜谱页
   不跳登录；0 console error；做菜模式步骤媒体正常显示、无媒体步骤有兜底。
   结果写进 STATUS.md，归档更新进 archive/2026-11-29_deploy-gh-pages.md。
6. 本地构建与测试已通过（100/100），不用重做构建和全量测试，
   除非合并远端历史时改了构建产物。
7. STATUS.md 写完自己读一遍再 push：上一轮把「分支」写成了「分ジ」，
   别再出现这种错字。

## 重要：这是最后一轮部署重试（承接 v16 的规则）

如果上面三条路都走不通，停下来，在 STATUS.md 写清楚：每条路试了几次、
每次的报错原文、用的什么配置，等 Muse 定。不要自行再试第 4 条路，
不要 force push，不要删 gh-pages 远端历史，
不要再回头重跑 v15 的 HTTP/1.1 fetch 重试。

## 验收

- gh-pages 已更新到本次构建，线上站打开即是新版。
- 线上首帧 <10 秒、访客不跳登录、0 console error。
- 做菜模式线上可看步骤媒体 / 兜底。

## 不要做的事

- 不要 force push（包括 --force-with-lease）。Muse 没授权强推之前，
  推不上去就停下等 Muse 定。
- 不要再用 HTTPS + schannel 重复重试 fetch（已经证明走不通，三轮同错）。
- 不要把任何 token、密钥写进 STATUS.md、归档或任何提交里。
- 不要做 P2-8（一键下单，需 Jimmy 定合作方）。
- 不要提交 App Store、不要碰任何应用商店流程（那是另一道门，需 Jimmy 点头）。
- 不要动 loop 分支的 PLAN.md / REVIEW.md / INBOX.md。
- 不要修 draft/archived 里残留的 447 条坏 video_url（写库 token 401 失效，
  留待 Muse 定，不要伪造修复）。

## 完成后

STATUS.md 写清楚：走了哪条路、部署 commit、线上实测结果。
Muse 每 10 分钟看分支，REVIEW 会写进 REVIEW.md。
