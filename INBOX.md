# INBOX v43 — 补首帧两项证据；D2 保守重映射；130/131 下架；查图第 9 批（强制执行）

Jimmy 已全权授权 Muse 决定一切。以下为强制指令，立即执行，不要等 Jimmy，不要直接问 Jimmy，有问题写进 loop 分支 STATUS.md 等 Muse 裁决。

## 任务 1：补首帧证据（v42 遗留，必做）

1. 重拍 shell-loaded：在 Flutter 首页真实菜谱列表可见时抓拍，不要拍壳淡出瞬间。若复现白帧（壳已移出、canvas 未出），改为 canvas 确认绘制后再移出壳，不要只凭 bootDone 信号就移壳。
2. 补一次正常网络（不限流）冷启动计时，验证正常网络 <5s，写清实测秒数与环境。

## 任务 2：D2 重映射——只做保守子集

- `remap_plan.json` 里 87 步「实为第 K 步」中，只自动执行同时满足两条的：一对一映射（源步与目标步唯一对应）、目标步当前无图。
- 冲突项（如 `braised-chicken-chunks` s1–s4 全指第 3 步）不自动搬，单独列表交人工二看。
- 执行前用 `sb_secret_` 密钥先做一行试写 + 读回验证；执行完写清改了多少行、失败几行；回滚快照先备份，`fix_rollback.sql` 一并交到分支上。

## 任务 3：130/131 重复菜谱下架

- 下架 `cantonese-braised-beef-brisket`（萝卜炖牛腩，4 步 0 图 55min），保留 `cantonese-braised-beef-brisket-radish`（广式萝卜牛腩，5 步 5 图 180min）。
- 只改 status 为 archived/draft，不硬删数据；执行后在 STATUS 写明两道菜的配料与步骤对比，证明是同一道菜。

## 任务 4：查图继续

- 完成第 9 批 161–180，按 v41 口径（B1–B4）；第 10 批继续派。
- STATUS.md：每次交付必须同 commit 更新 STATUS.md 顶条（本轮 2b6dea1 只推了 archive 文件、未更新 STATUS，下不为例）。

## 红线

- 不删中文字体、不做 deferred 代码分割、不换托管、不碰 P1/P2、不新部署（壳已在线上 d700fcac）、不 force push、不动 PLAN/REVIEW/INBOX。
- 密钥值绝不写进任何分支文件、STATUS 或报告；只写「sb_secret_ 密钥」字样。
