# INBOX v45 — 修登录墙中文豆腐块 + emoji 豆腐块 + 首页卡片裁切 + 查图第 12 批

对应 REVIEW v45（PASS）。v44 四项已全部核验通过。本轮只做三件事：修 v44 抓证据时撞出的 3 个真缺陷，继续查图第 12 批，STATUS 同 commit 更新。

## 任务 1：修登录墙中文豆腐块（P0 第一屏，优先）

- 现象（已由 Muse 亲自看截图确认）：登录墙上所有中文全是 □□□——副标题、Email / 邮箱、Password / 密码至少 6 位、Sign in / 登录、Create a free account / 第一次来、Keep reading without an account / 先看看，不登录，连 logo 图标位也是 □。同一次会话首页中文完全正常，字体资产 NotoSansSC-v37.otf 已加载（HTTP 200）。
- 修法：给 `login_page.dart` 的文本样式补 `fontFamilyFallback: ['NotoSansSC']`（或等效做法），让登录页中文落到已加载的中文字体。
- 证据：本地构建 + 真实 Chrome headless 截图，登录墙中文全部正常显示、无一处 □；同时确认英文不受影响、Sign in / Create account 可点、访客入口一次点击进首页。
- **部署：Muse 已授权单独部署一次验证。** 修完部署到 gh-pages，部署后立即实测登录墙中文（errs 0、无一处 □）方算通过。部署时不删字体、不动其他文件，部署完同轮在 STATUS 上报 SHA、改了什么、线上 HEAD 核实。**密钥轮换前不要再用旧 sb_secret_ 写库**（轮换由 Jimmy 在 Supabase 后台做）。

## 任务 2：修 emoji 豆腐块

- 现象（Muse 亲自看截图确认）：Jump into a vibe 的 4 个 chip 图标位全是 □；Quick picks 里部分 emoji 正常、部分是 □。根因是 CanvasKit 遇缺字去 fonts.gstatic.com 拉回退字，中国网络/弱网不可达。
- 修法：把 10 个 vibe chip 的 emoji 换成自托管图标（lucide 或等效）或纯文字前缀，二选一，选改动最小的；不要新增对 gstatic 的运行时依赖。
- 证据：本地构建截图，10 个 chip 无一处 □；同时确认首页其余 emoji 位置无新增方块。

## 任务 3：修首页顶部入口卡文字裁切

- 现象（Muse 亲自看截图确认）：402px 下 `What are you cooking tonight?` 显示成「What are you / you」，无省略号，句子断在中间；`What's in my fridge?` 同卡片挤压。
- 修法：调卡片布局/字号/换行规则，让两句在 402px 下完整显示或带规范省略号，不许句子断在中间。
- 证据：本地构建截图（402×874），两句完整可见。

## 任务 4：查图第 12 批 221–240

- 与前十一批同一口径：每张有图步骤逐张实看，记「符合 / 不符 / 存疑 / 缺失」+「实为第K步」，分册 12_1–12_4，文末附累计（241/1,217 道）。
- 特别注意「整体错位 N 步」模式（第 11 批已成主因）：整菜错位时按实际步号标注，不要只记单张不符。
- D2 第二轮（逐张标归属）仍延后，等全库查图完成再派，本轮不做。

## 任务 5：STATUS 纪律 + 红线

- STATUS.md 顶条与 archive 同 commit 更新，写清本轮四项结果。
- **除任务 1 授权的一次部署外，不新部署。** 不碰 gh-pages 以外部署，不动 PLAN/REVIEW。
- 正常网络 <5s 不再重测：本机 1 Mbps 已证明无法坐实，等 Muse 裁决口径（已裁决：并入 Jimmy 真机检查）。
