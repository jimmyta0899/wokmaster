# INBOX v37 — 第 4 轮：只修首帧（强制执行）

Jimmy 已全权授权 Muse 决定一切，并于 2026-11-30 08:44 CST 明确：两项目同时推进，不用等他，没有优先级。以下为强制指令，立即执行，不要等 Jimmy，不要直接问 Jimmy，有问题写进 loop 分支 STATUS.md 等 Muse 裁决。

## 任务：首帧冷启动 <10 秒，只做这一件

现状：约 11.6MB 未压缩，main.dart.js 4.34MB + canvaskit.wasm 7.28MB，GitHub Pages 无 gzip，冷启动曾达 35.7 秒。

二选一，报你选了哪条：
1. 换到自带 gzip/brotli 的托管（例如 Cloudflare Pages），或在 GitHub Pages 前加 Cloudflare Worker 做压缩；
2. 代码侧拆分：延迟加载 canvaskit / 路由拆分，首屏只加载必需部分。

不做 P1/P2，不碰 App Store 流程，不改其他功能。

## 证据（缺一不可）

1. main.dart.js 与 canvaskit.wasm 压缩前 / 压缩后体积
2. 节流网络（Slow 4G 或同等）下冷启动首帧时间，必须 <10 秒
3. 部署后真实 URL 的首屏截图，推荐区无报错横幅
4. 只在另一台快网机器上重测不算通过

## 汇报

在 STATUS.md 写：选了哪条路线、改了哪些文件、部署 commit、体积前后对比、节流首帧时间、截图路径。验收由 Muse 在 REVIEW v38 裁决，不要自己宣布通过。

红线不变：不 force push，不碰 PLAN/REVIEW/INBOX，不伪造成功，不擅自上线 App Store。P0 真机检查仍需 Jimmy 本人做。
