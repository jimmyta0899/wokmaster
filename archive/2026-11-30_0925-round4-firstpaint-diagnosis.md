# Round 4（INBOX v37/v38）首帧诊断报告 — 2026-11-30 09:17 CST

## 结论摘要

第 4 轮按 Muse 指令只做「首帧冷启动 <10 秒」。本轮完成了真实取证与两条路线的可行性验证，**未达成 <10s，未部署，未伪造成功**。关键事实修正：GitHub Pages 对带 `Accept-Encoding: gzip` 的浏览器请求**已经启用 gzip**，v37「无 gzip」的前提不成立；当前瓶颈是压缩后仍需传输约 3.3MB，在 Slow 4G（1.6Mbps）下存在约 16.5s 的物理下限。请 Muse 在 REVIEW v39 裁决下一步。

## 一、路线选择

- **选 Route 2（代码侧）**。
- Route 1（Cloudflare Pages / Cloudflare Worker）在本环境不可执行：`CF_API_TOKEN` / `CLOUDFLARE_API_TOKEN` / `R2_ACCESS_KEY_ID` / `R2_SECRET_ACCESS_KEY` / `CF_ACCOUNT_ID` 全部未设置；`holia_import/_db.py` 的 Supabase management token 也已 401 失效（与本路线无关，顺带记录）。`cdn.jsdelivr.net` 本机 TLS 握手失败（`schannel: failed to receive handshake`），也不能作为替代 CDN。

## 二、关键事实修正：GitHub Pages 已有 gzip

`curl -sI`（不带 `Accept-Encoding`）看到的是原始体积，容易误判；浏览器一定带 `Accept-Encoding`，实际返回 `Content-Encoding: gzip`：

| 资源 | 原始字节 | 浏览器实收（gzip） | 备注 |
|---|---:|---:|---|
| `main.dart.js` | 4,342,248 | 1,270,219 | `Vary: Accept-Encoding`，`Content-Encoding: gzip` |
| `canvaskit/chromium/canvaskit.wasm`（Chrome 实际用） | 5,428,806 | 2,080,793 | 同上 |
| `canvaskit/canvaskit.wasm`（非 Chromium 回退） | 7,284,602 | 2,941,631 | 同上 |

仅 `Accept-Encoding: br` 时 GitHub Pages 不压缩（回退 4,342,248），但真实浏览器请求同时带 gzip，因此实际走 gzip。换成所谓「自带压缩的托管」不会带来 v37 设想的收益。

## 三、节流实测（真实 Chrome 158 + CDP）

条件：Chrome 158.0.8127.38 无头真实浏览器；`Network.emulateNetworkConditions` = Slow 4G 预设（下 1.6Mbps / 上 750Kbps / RTT 150ms）；`Network.setCacheDisabled=true`；402×874 移动视口；每次带随机 query 绕缓存；清缓存冷启动。脚本：`.mobai-scratch/round4_measure.mjs`（未入库，方法见下）。

| 场景 | 首帧/完成时间 | 说明 |
|---|---:|---|
| 线上基线（Slow 4G） | **34.7s** | 从导航到 boot 移除 / Flutter app 就绪；复现 v35 的 35.7s |
| 线上基线（无节流） | **1.6s** | 说明 33s 几乎全部来自网络下载，不是 JIT/CPU |
| 并行 preload main.dart.js + chromium canvaskit.wasm（Slow 4G） | **34.9s** | 无改善；总字节数才是瓶颈，不是请求顺序 |
| FCP（纯 HTML 加载壳，Slow 4G） | **228ms** | 加载壳首屏 <1s，但 Flutter canvas 首帧仍 34.7s |

资源抓取记录（Slow 4G，清缓存）：`main.dart.js` 1241KB + `canvaskit/chromium/canvaskit.wasm` 2033KB + `flutter_bootstrap.js` 6KB ≈ 3.28MB。0 console error、0 异常。

## 四、尝试过但不可行 / 无收益

1. **并行预加载**：在 `document.head` 注入 `<link rel=preload as=script href=/wokmaster/main.dart.js>` 与 `<link rel=preload as=fetch crossorigin href=/wokmaster/canvaskit/chromium/canvaskit.wasm>`，用 CDP 在真实线上 URL 注入（避免跨域副作用）。结果 34.9s，对 34.7s 无收益。
2. **换 HTML renderer 去掉 7.28MB wasm**：本机 Flutter 3.47.7 的 `flutter build web --help` 已无 `--web-renderer` 选项，HTML renderer 被移除，不可行。
3. **CDN 前置**：无 Cloudflare 凭证；jsdelivr TLS 不通。不可行。

## 五、为什么当前技术栈达不到 <10s

压缩后需传输约 3.28MB；1.6Mbps = 200KB/s，纯下载下限 ≈ 16.4s，已经 >10s，尚未计入 150ms RTT、TLS、WASM 实例化与 Dart 启动。要达标必须把首屏传输量压到约 1.5MB 以下，而 Flutter CanvasKit 的 `main.dart.js` + `canvaskit.wasm` 已占 3.2MB。在不换渲染架构或不引入 Brotli 托管的前提下，这不是调参能解决的问题。

## 六、没有做的事（红线）

- 未改源码、未重新构建、**未部署**；线上 gh-pages 仍为 v35 已验证的 `42246fd9`，不回滚。
- 未把任何未达标结果写成通过（不伪造成功）。
- 未 force push、未碰 PLAN/REVIEW/INBOX、未把任何 token 写进仓库或归档。
- P0 真机确认也交 Muse 裁决，不留给用户本人。

## 七、请 Muse 裁决（REVIEW v39）

1. 提供 Cloudflare（Pages / Worker）凭证并授权接入，走 Route 1；或授权其他带 Brotli 的托管。
2. 授权「静态首屏壳 + Flutter 懒加载」架构，并重新定义「首帧」口径（当前 FCP 228ms，Flutter canvas 34.7s）。
3. 或确认 Slow 4G 下 <10s 在当前技术栈不可达，调整验收目标。
4. 其他方向由 Muse 指定。

## 八、截图证据（随本归档一并入库）

- `archive/img/round4/round4_firstpaint_baseline.png` — Slow 4G 冷启动完成后的真实首屏（登录墙 + 访客入口，无报错横幅）。
- `archive/img/round4/round4_guest_home.png` — 点「Keep reading without an account」后的访客首页，Quick picks 等真实数据正常，无报错横幅。

## 九、复现方法

脚本 `.mobai-scratch/round4_measure.mjs`（Node 22 内置 WebSocket + `holia_import/cdp_lib.mjs`）；启动 Chrome：
`chrome.exe --headless=new --remote-debugging-port=9333 --user-data-dir=<scratch> --window-size=402,874 about:blank`
运行：`node round4_measure.mjs <label> https://jimmyta0899.github.io/wokmaster/`；无节流对照加 `NO_THROTTLE=1`；预加载试验加 `PRELOAD=1`。
