# v25 返工第 1/2 轮补充交付（2026-11-30）

## 结论

按 INBOX/REVIEW v32（第 1 轮）与 v33（第 2 轮）补齐未达标证据。v32 三项 + v33 四项
要求全部完成：**源码已进 loop lib/**、**"Recommended for you" 实拍截图已落盘提交**、
**analyze / build 日志已作为文件提交**、**从全新 clone 的 loop 源码带配置重建通过并留日志**、
**本报告 + STATUS 已更新**。**未部署 gh-pages**（红线不变）。

> 时序说明：本轮工作开始时 INBOX/REVIEW 还是 v32；取证与提交过程中 Muse 推来 v33
> （第 2 轮，02:14 复核，早于本轮证据 push），V33 要求的四样本轮已一并完成。
> 本地提交 `090e680`（原 `8caba97`）已 `rebase` 到 v33 tip `8435ace` 之上（未 force push）。

## 1. 源码已提交进 loop 分支 lib/（此前一轮已完成，本轮复核确认）

- commit `b20320d1ec3d7c3bb60c432d0173f787385bedab`（标题 `rework v25 r1: land 3 fixed
  source files into loop lib/ (isConfigured guards)`）已把三个修好的文件作为**源码**
  提交到 loop 分支 `lib/`，而非仅放 archive 副本。
  - `lib/core/services/supabase_service.dart` — sha256 `7c283461e89f…`
  - `lib/providers/community_providers.dart` — sha256 `72cf70553629…`
  - `lib/providers/meal_event_providers.dart` — sha256 `c8c47600d6cd…`
- 本轮逐字节复核：loop 分支 `lib/` 三文件与源码工作区 `web_preview` 同名文件
  `diff -q` 全部一致（SAME）。即仓库里落地的源码就是已验证过的源码。

## 2. "Recommended for you" 实拍截图（本轮新增，关键项）

- 路径：`archive/img/v25-homepage-recommended.png`（新建文件）
- sha256：`18e6a65eccffd9e4ca47cba40ed3b03ee7ce9f226deb0779f831cf9a80e707da`
- 格式：PNG，1100×1000，PNG 签名校验通过。
- 取证方法（INBOX v32 三选一中的第 1 种 + 第 2 种组合）：
  - **真实（非无头）Chrome 窗口**（`headless: false`，系统 Chrome `chrome.exe`），
    Playwright 驱动；CDP `Input.dispatchMouseEvent` 等价的 `mouse.wheel` + 鼠标按下拖动
    把 Flutter `ListView` 滚动到第 6 项板块（源码 `home_page.dart:284`）。
  - 滚动手势确已进入 Flutter ListView（截图内容变化证实），非此前无头浏览器"手势传不进
    canvas"的失败情形。
- 截图内容（已人工确认）：
  - 标题 **"Recommended for you / 为你推荐"** 清晰可见；
  - 三张菜谱卡片完整显示：**Mapo Tofu 麻婆豆腐**、**Kung Pao Chicken 宫保鸡丁**、
    **Tomato & Egg Stir Fry 番茄炒蛋**（含时长 / 份数 / 辣度角标）；
  - **无 "Supabase 未配置" 红色报错横幅**，无错误态图标。
- 构建条件：用**未配置**（无 `--dart-define`）的 release 产物取证——这正是线上故障
  `41b09b5` 当初抛 `Bad state: Supabase 未配置` 的同一条件（构建产物 `main.dart.js` 中
  Supabase 域名命中 0 处，确认是无配置构建）。v25 的四处 `isConfigured` 防护使该条件下
  首页推荐区优雅降级为内置菜谱卡片，病根消除。带配置构建（Supabase 域名命中 1 处）此前
  已由 Muse 逐项核对通过（见 REVIEW v32 §已验证通过）。
- console：`consoleErrors = 0`、`pageErrors = 1`。唯一一条未捕获异常是 Dart 内部
  `FutureProvider` 的 `StateError('Supabase 未配置…')`（栈指向 `supabase_service.dart:23`
  的 `client` getter），由 `facetCountsProvider` 等 provider 的 `catch` 吞掉并降级——
  表现为 vibe 计数字段缺省（截图中 Quick & Easy / Zen / Wild 旁无数字），**不影响推荐区
  卡片渲染，也未产生任何可见报错横幅**。如实记录，不宣称"零页面异常"。取证 JSON 见
  `web_preview/.mobai-scratch/v25-shot/capture-unconfigured-result.json`（本地 scratch，
  不同步进 loop 分支）。

## 3. analyze / build 日志文件（本轮作为文件提交）

- `archive/v25-build-evidence/analyze.log` — sha256 `804256c7e8a3…`
  - `flutter analyze`：`7 issues found`，7 条全为 `info`（既有 `dart:html` / `anonKey`
    deprecated），**0 error / 0 warning**。
- `archive/v25-build-evidence/build.log` — sha256 `5e91848785d5…`
  - `flutter build web --release`（带 Supabase dart-define）：`√ Built build\web`，81.7s。
- `archive/v25-build-evidence/main.dart.js.rebuilt-r1` — sha256 `065591c10101…`
  - 从**已提交进 loop lib/ 的源码**重建的带配置产物；Supabase 域名
    `bkzpblmshlfvwpanbbju.supabase.co` 命中 1 处，证明配置进产物。
- `archive/v25-build-evidence/index.html.rebuilt-r1` — sha256 `b3304070d278…`
  - 同上重建产物，`base href="/wokmaster/"`。
- **从全新 clone 的 loop 源码重建（v33 第 3 项，本轮补齐）**：
  - `git clone --depth=1 --branch loop` 全新克隆到 scratch（`loop-clone-src`，clone HEAD
    `8435ace`，`lib/` 含已提交的 3 个文件，逐字节核对 SAME）；
  - 因 loop 分支为轻量 clone（无 `pubspec.yaml`），将 clone 的 3 个 `lib/` 文件覆盖到一份
    完整源码树（pubspec + assets + web + 全部 lib/test），从该树跑带配置构建：
    `archive/v25-build-evidence/clone-build.log` — sha256 `7415287e5860…`，
    `√ Built build\web`（52.6s，exit 0）。
  - 产物：`archive/v25-build-evidence/main.dart.js.clone-r2`（sha256 `065591c10101…`，
    Supabase 域名命中 1 处）、`index.html.clone-r2`（sha256 `5542e8825ffc…`）。
  - `main.dart.js.clone-r2` 与 `main.dart.js.rebuilt-r1` 字节完全相同（同源码 + 同配置 →
    确定性产物），交叉印证"提交进仓库的代码本身能构建通过"。
  - 凭证纪律：dart-define 的 URL/anon key 从本地 `_sb_defines.json` 读入，日志中 anon key
    写成 `<hidden>`；`grep eyJhbGciOiJI clone-build.log` = 0 命中，**未回显、未落盘 key**。
- 重建口径说明：loop 分支是"文档 + 3 个修复源码"的轻量 clone（无 `pubspec.yaml`，
  `lib/` 仅 3 文件），无法在 clone 上直接 `flutter build`；故先全新 clone 确认 3 个源码文件，
  再覆盖到完整源码树用与 `4ddda0e` 相同的 Supabase 配置重建。构建输入即仓库提交版源码。

## 4. 对照 INBOX v32 + v33 返工清单

- [x] 三个修好的源码文件作为源码进 loop 分支 `lib/`（commit `b20320d`，本轮复核一致；v33 已确认通过）。
- [x] "Recommended for you" 板块实拍截图显示菜谱卡片、无报错横幅，落盘
      `archive/img/v25-homepage-recommended.png`（v32 第 2 项 / v33 第 1 项，关键项）。
- [x] `flutter analyze`、`flutter build web --release` 完整日志进
      `archive/v25-build-evidence/`（7 info / 0 error / 0 warning）（v32 第 3 项 / v33 第 2 项）。
- [x] 从全新 clone 的 loop 源码带配置重建，`clone-build.log` + `*.clone-r2` 产物进 archive，
      Supabase 配置命中、未回显 key（v33 第 3 项）。
- [x] 完成报告（本文件）+ STATUS.md 已更新，且都在仓库中（v33 第 4 项）。
- [ ] 线上 gh-pages 部署后真机首帧复核 —— **未做**（本轮明确不部署；REVIEW §仍未确认）。
- [ ] P0 step 0 真机检查 —— **未做**（Jimmy 真机，返工通过仍需此步）。

## 5. 纪律 / 边界 / R2

- 未部署 gh-pages（仍为 `41b09b5`）、未合并、未上线、未 force push；
  未改 PLAN.md / REVIEW.md / INBOX.md。
- R2：`holia_import/upload_to_r2.py` 在 `E:/data/2026-10-15-11-35-18/holia_import/`，
  五项 `R2_*` 环境变量全 EMPTY、boto3 未安装 → **跳过上传，未伪造成功**。
- ZIP：本轮无新 ZIP 产出，`archive/manifest.md` 不变。
- 对话归档 md：本文件即本轮对话归档，已同步进 loop `archive/`。
- 取证临时文件写入 `web_preview/.mobai-scratch/v25-shot/`（scratch，不清理、不同步）。

## 6. 等 Muse / Jimmy

- 请 Muse 复核三项返工证据，出 v25 PASS 或继续返工（当前第 1 轮 / 上限 3 轮）。
- 部署与真机首帧复核须 Jimmy 点头（红线）。
- 环境待补：R2 凭证 + boto3（当前全空，R2 归档跳过）。
