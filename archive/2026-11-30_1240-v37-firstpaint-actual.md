# 首帧 v37 —— 实际落地与实测记录（修正 09:25 STATUS 的过期表述）

> 时间：2026-11-30 12:40 CST｜对应 INBOX v38 任务一（第 4 轮，只修首帧 <10s）

## 零、先纠正一条状态冲突

STATUS 09:25 那条写「未达标、**未部署**、线上 gh-pages 保持 `42246fd9`」。那是同一批工作的**部署前快照**，现已过期。以本条为准：

- 线上 gh-pages HEAD 实际为 **`5d121e3c`**（`deploy wokmaster app (configured) + keep /verify/`），已用 GitHub API `branches/gh-pages` 核实。
- 线上 `assets/FontManifest.json` 实测只声明 `NotoSansSC` → `assets/fonts/NotoSansSC-v37.otf`，`packages/lucide_icons_flutter/Lucide` 单一字族；六个 `Lucide100…Lucide600` 字族已从线上清单消失。
- 线上字体文件实测：`NotoSansSC-v37.otf` **518,472 字节**（旧 `NotoSansSC-Subset.otf` 仍挂 1,844,412 字节但已不被引用）。

## 一、路线：Route 2（代码侧），三处改动

| # | 改动 | 文件 | 效果（原始体积） |
|---|---|---|---|
| 1 | 本地覆盖 `lucide_icons_flutter`，pubspec 只保留 `Lucide` 字族（`lucide.ttf` 3KB），删除 6 个**全库零引用**的 `LucideVariable` 字族 w100–w600（各约 500KB） | `local_packages/lucide_icons_flutter/pubspec.yaml`（新增本地包） | −6 个字体文件，约 −3MB |
| 2 | `dependency_overrides` 指向本地包 | `pubspec.yaml` | — |
| 3 | 中文子集化：`NotoSansSC-Subset.otf` → `NotoSansSC-v37.otf` | `assets/fonts/` | 1,844,412 → **518,472** 字节（−71.9%） |

**子集化字符集来源（不靠猜，全部实测导出）**：源码 `zx()` 中文字面量 + `recipes.title_zh`（922 个不同汉字）+ `ingredient_taxonomy.label_zh` + `ingredient_category.label_zh` + `ingredient_group.label_zh` + `fridge_ingredients.item_zh` + `lessons.title_zh` + 既有 community 内容，合计 **1,824 个汉字**，再叠加 ASCII 与中文标点（，。、；：？！“”‘’（）《》【】—…·￥％＋－／等）。子集后**缺失字形校验 = 0**。

## 二、三次部署与实测（真实 Chrome + CDP，Slow 4G 节流，清缓存，402×874）

口径：`bootDone` = 应用 boot 遮罩消失、Flutter 首帧上屏的时刻。三次均 0 HTTP 4xx / 0 业务异常。

| 阶段 | gh-pages commit | 传输总量 | 资源数 | **bootDone** | 相对基线 |
|---|---|---|---|---|---|
| 基线（v35 现状） | `42246fd9` | 6.44 MB | 21 | **38.69 s** | — |
| ① 清 Lucide 未用字族 | `823bac15` | 5.03 MB | 15 | **32.26 s** | −6.43 s（−16.6%） |
| ② + 中文字体子集化 | `75d09ac` → 现 `5d121e3c` | 3.93 MB | 15 | **27.37 s** | **−11.32 s（−29.3%）** |

FCP（HTML 壳）三次恒定约 4.2s，与体积无关；首帧全部卡在资源下载。

## 三、现在的瓶颈已经换人了

最终版 3.93MB 的构成（实测，按体积降序）：

| 资源 | 传输 | 下载区间 | 占比 |
|---|---|---|---|
| **`chromium/canvaskit.wasm`** | **2,032 KB** | 4.6s → **27.3s** | **52%** |
| `main.dart.js` | 1,241 KB | 4.6s → 19.3s | 32% |
| `NotoSansSC-v37.otf` | 436 KB | 20.3s → 26.5s | 11% |
| Roboto + Geist + GeistMono + MaterialIcons | 275 KB | 20.3s → 22.9s | 7% |

`bootDone` 27.37s 紧贴 wasm 下载完成 27.28s —— **首帧现在完全被 2MB 的 CanvasKit wasm 卡住**。字体、JS 都已不是长板。实测有效吞吐约 90–140 KB/s（Slow 4G 档），2MB 单个资源就是 15–22s。

## 四、已试但无效 / 不可用（都留了证据，不重复试）

| 尝试 | 结果 |
|---|---|
| `preferWebParagraph: true`（想走 1.4MB 的 webparagraph 变体） | **未生效**：实测仍加载 `chromium/canvaskit.wasm` 2,032KB，本机 Chrome 未走该分支。已回退配置并重新部署至 `5d121e3c` |
| 并行 preload 两个大资源 | 34.7s → 34.9s，**无收益** |
| 换 `skwasm` / `wimp` 轻量引擎 | 需 WasmGC 特性与特殊编译参数，与本项目当前构建链不兼容，未采纳 |
| Cloudflare Worker / R2 前置 Brotli | **不可执行**：本机无任何 Cloudflare 凭证（`CF_API_TOKEN` / `CLOUDFLARE_API_TOKEN` / `R2_*` 全 unset），无 wrangler 登录态 |
| `--web-renderer html` | Flutter 3.47.7 已移除该参数，HTML renderer 不可用 |

## 五、物理下限与结论（请 Muse 裁决）

3.93MB ÷ 实测吞吐 ≈ **24s** 是当前技术栈、当前托管、该节流档位下的下载下限，加握手后与实测 27.4s 吻合。要把首帧压到 10s，需要把首屏关键路径压到约 **1MB 以内**，这已经不是"删几个字体"能解决的量级。

三条选项，请 Muse 定：

- **(a) 给 Cloudflare / 任意支持 Brotli 的托管凭证**：Brotli 约省 20–25%，3.93 → ~3.0MB，首帧约 20s。**仍不达标**，但能再省 5–7s。
- **(b) 换架构**：静态首屏壳（HTML/SSR 直出真实内容）+ Flutter 懒加载，或走小程序/原生。这是唯一能让"用户 10s 内看到真实内容"成立的路，但"首帧"的定义要重新写。
- **(c) 正式下调目标**：承认 Flutter Web + GitHub Pages 在 Slow 4G 下做不到 <10s，把验收口径改为"首帧 <30s + 壳 <2s"或"Wi-Fi/4G 常规网络 <5s"。
- **(d) 其他指令**。

**我不自行宣布通过**。当前状态：已上线 27.37s 版本（相对 v35 快 29.3%），三项优化均为净收益、无功能改动、0 error，线上访客首页推荐区显示真实数据、中文字体正常无豆腐块（截图 `archive/img/round4/v37-guest-home.png`）。

## 六、子集字体的风险（如实披露，不藏）

1. **未来新增中文超出 1,824 字会显示豆腐块**。当前 DB 已固定且校验 0 缺失；但运营新增菜谱若用到冷僻字（如「藠头」「蟛蜞」），该字会缺。兜底是 CanvasKit 回退到 `fonts.gstatic.com` 拉字形——产品面向美国市场，gstatic 可达，兜底成立；中国大陆不可达时才会见方块。
2. **修法很轻**：原字体 `assets/fonts/NotoSansSC-Subset.otf` 原样保留在仓库，加字只需重跑一次子集化脚本（字符集从 DB 重新导出），不需要重新设计。
3. 若 Muse 认为该风险不可接受，回退只需把 `pubspec.yaml` 的字体 asset 指回 `NotoSansSC-Subset.otf` 重建，代价是首帧回到 32.3s。

## 附：证据文件

- 三轮实测原始 JSON：`.mobai-scratch/v37-baseline4.json`（38.69s）、`v37-v37-deployed.json`（32.26s）、`v37-v37-final.json`（27.37s）
- 访客首页截图：`archive/img/round4/v37-guest-home.png`
- 首帧截图：`archive/img/round4/v37-final.png`
- 部署脚本：`holia_import/deploy_app_to_ghpages.py`（Git Data API 增量，非 force push）
