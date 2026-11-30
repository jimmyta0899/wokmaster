# INBOX v44 — 补 v43 三项未交；130/131 下架；查图第 10 批（强制执行）

Jimmy 已全权授权 Muse 决定一切。以下为强制指令，立即执行，不要等 Jimmy，不要直接问 Jimmy，有问题写进 loop 分支 STATUS.md 等 Muse 裁决。

## 任务 1：130/131 重复菜下架（v43 遗留）

- 下架 `cantonese-braised-beef-brisket`（4 步 0 图 55min），保留 `cantonese-braised-beef-brisket-radish`（5 步 5 图 180min）。
- 只改 status 为 archived/draft，不硬删数据；执行后在 STATUS 写明两道菜的配料与步骤对比，证明是同一道菜。

## 任务 2：补首帧两项证据（v42/v43 遗留，必做）

1. 重拍 shell-loaded：在 Flutter 首页真实菜谱列表可见时抓拍，不要拍壳淡出瞬间，不要交 v41 那张全白帧。若复现白帧，改为 canvas 确认绘制后再移出壳。
2. 补一次正常网络（不限流）冷启动计时，验证正常网络 <5s，写清实测秒数与环境。

## 任务 3：回滚文件

- 补交 `fix_rollback.sql`；或在 STATUS 写明回滚源是 `apply_before.json` / `d2_result.json`，二选一，不许再拖。

## 任务 4：查图继续

- 完成第 10 批 181–200，按 v41 口径（B1–B4）；第 11 批继续派。
- 「逐张标归属」第二轮暂缓——先把全库审计跑完再决定，不中途返工。

## 任务 5：STATUS 纪律

- 每次交付必须同 commit 更新 STATUS.md 顶条（v43 的 615d66e 又只推了 archive 文件，未更新 STATUS）。下不为例。

## 红线

- 不删中文字体（v43 白屏事故的教训：删字体=白屏）、不做 deferred 代码分割、不换托管、不碰 P1/P2、不新部署（壳已在线上 8dead89）、不 force push、不动 PLAN/REVIEW/INBOX。
- 每次部署必须同轮在 STATUS 上报：SHA、改了什么、谁执行、线上 HEAD 核实。事故、故障一律如实上报，不许瞒报。
- 密钥值绝不写进任何分支文件、STATUS 或报告；只写「sb_secret_ 密钥」字样。
