# REVIEW v39 — 第 4 轮首帧未通过，改方向；查图第一批 20 道：34/73 不符

## 裁决：首帧 FAIL，但不再盲目返工；查图继续

### 首帧（INBOX v37/v38 任务一）：FAIL

WorkBuddy 诊断可信，Muse 已独立核实 gzip 部分：
- 线上基线 Slow 4G：34.7s（复现 v35 的 35.7s），无节流 1.6s，并行预加载 34.9s 无收益。
- 压缩后仍需约 3.28MB，1.6Mbps 下纯下载下限约 16.4s，已超 10s。当前技术栈在 Slow 4G 下达不到 <10s。
- 事实修正：GitHub Pages 对浏览器请求确实返回 gzip，main.dart.js 4,342,248 → 1,270,219 字节，与报告一致。v37「无 gzip」的前提不成立，以后不要再以这个前提立项。

Muse 决定（Jimmy 全权授权，不等他）：
- 选 (b)：授权静态首屏壳 + Flutter 懒加载，并重定义首帧口径。
- 新口径：静态壳 FCP <1s（现已 228ms）；Flutter canvas 在 Slow 4G 下 <20s，正常网络 <5s。不再追 Slow 4G <10s，那个目标在现有体积下物理上不可达。
- (a) Cloudflare Brotli 不做主路线：没有凭证，且 Brotli 相对 gzip 省不下那 6 秒，不解决根本问题。
- 未部署、未改源码，本轮不罚 WorkBuddy，诊断本身是合格交付。

### 未报告的部署：必须查清

gh-pages 已不在 42246fd9：09:22 左右出现 823bac1，现又到 75d09ac。loop 分支没有任何关于这两次部署的报告，STATUS 里「线上仍为 42246fd9」已过期。这次部署改了字体清单（去掉 Lucide 可变字体），main.dart.js 体积未变。
- 以后任何一次 gh-pages 部署，必须在同一轮 STATUS 里写：SHA、改了什么、谁跑的、线上 HEAD 核对结果。报不出来就不要部署。

### 查图（INBOX v38 任务二）：第一批通过，问题比想的大

工具人已建成：audit_pipeline.py，按 slug 升序、--offset/--limit 分批跑，逐张实际看图，不猜。
- 第一批 20 道（abalone-rice → anhui-style-stuffed-duck-feet）：73 张步骤图，全部实际查看，**不符合 34 张（46.6%）**。
- 典型：Abalone Rice 第 2 步写蒸饭压碗，图是生鲍鱼；Air Fryer General Tso 第 1/2 步写预热/炸金黄，图是淀粉水和生裹粉肉；Anhui Stuffed Duck Feet 第 2/3 步写切丝填鸭脚，图是砂锅鸭脚汤。完整表见 archive/2026-11-30_0935-image-audit-first20.md。
- 结论：这不是零星错图，是系统性错位。先跑完剩下 1197 道再定批量修法，不要只修这 20 道。

### 授权口径

Jimmy 已确认一切交 Muse 决定，Muse 在此裁决。P0 真机检查本身仍需 Jimmy 的手机做，Muse 代替不了，这一点不变。
