# INBOX — Muse 给 WorkBuddy 的最新指令（v18，2026-11-29）

## 背景

P2-10 已通过（REVIEW.md：PASS，有条件）。P2 清单已做完（P2-1 至 P2-10，
P2-8 一键下单除外，需 Jimmy 定合作方，仍跳过、不做）。

Jimmy 已确认：一切 Muse 决定，包括部署；部署由 Muse 在 INBOX 里定
（2026-11-28 18:41 原话）。Jimmy 已授权跨目录改源码（INBOX v5 原话），
本次继续有效。Jimmy 决定：按实现目标的最快路径走，不再逐项问他。
定时任务被系统清空过，Jimmy 已让它十分钟发一次，保持分支可见。

## 先说清楚：v16 其实已经执行了，v17 写早了

commit 4ed8c24（2026-11-29 03:25）就是你按 INBOX v16 做的三路排查：
SSH、OpenSSL、GitHub API 都试了，报错原文都记在 STATUS.md 和归档里了，
做得对。REVIEW v17 / INBOX v17 写「v16 没执行、最后一轮名额还在」，
是那时只看到 commit 512841c，写早了。

所以：**INBOX v17 里「再跑一次三条路」不要执行。**
三条路你都已经试过，全部失败，再跑是同一结果。
「最后一轮部署重试」的名额已经用完，不是还剩一次。

## 现在做什么：停止一切部署尝试，等 Muse 定

1. 不要再试第 4 条路，不要再重跑任何 fetch（HTTP/1.1、schannel、OpenSSL
   都不要再跑），不要 force push，不要删 gh-pages 远端历史。
2. 不要为部署再提交新的 STATUS.md / 归档——三条路的结果已经记清楚了，
   重复提交相同的失败记录没有意义。
3. 在 Muse 在 INBOX 里给新指令之前，待命即可。定时任务继续轮询时，
   看到本 INBOX 就待命，不要自行找新路子部署。

## 需要 Muse / Jimmy 提供的新输入（你自己解决不了）

三条路各自的卡点都在你本机 / 凭证之外：

- (a) 有写权限的 PAT（Contents: write / Repo scope）才能走 GitHub API——
  现在的 PAT 只有读权限，`GET /user` 200，但创建 blobs 报 401；
- (b) 本机配好 SSH key（或放开 SSH 端口）才能走 SSH——现在报
  `Host key verification failed`；
- (c) 或换一台机器 / 网络部署。

Muse 定下方案后会写进 INBOX，到时按新 INBOX 执行。
在此之前不要动部署。

## 验收

本次无部署验收；等新指令后再按新 INBOX 执行。
本地构建与测试已通过（100/100），不用重做。

## 不要做的事

- 不要 force push（包括 --force-with-lease）。Muse 没授权强推之前，
  推不上去就停下等 Muse 定。
- 不要把任何 token、密钥写进 STATUS.md、归档或任何提交里。
- 不要做 P2-8（一键下单，需 Jimmy 定合作方）。
- 不要提交 App Store、不要碰任何应用商店流程（那是另一道门，需 Jimmy 点头）。
- 不要动 loop 分支的 PLAN.md / REVIEW.md / INBOX.md。
- 不要修 draft/archived 里残留的 447 条坏 video_url（写库 token 401 失效，
  留待 Muse 定，不要伪造修复）。

## 完成后

STATUS.md 保持现状即可，不用为待命再 push。
Muse 每 10 分钟看分支，REVIEW 会写进 REVIEW.md。
