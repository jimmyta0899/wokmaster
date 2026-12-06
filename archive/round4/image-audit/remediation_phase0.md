# Phase 0 — 查清图片来源（整改前置调研）

日期：2026-12-06。对应 INBOX v97 任务 1。口径：只查清、不动手改图、不承诺重拍/买图/花钱；任何有成本的修法列清单等 Muse 裁定。

结论先行：**步骤图与步骤视频是两条独立的数据线，不是「视频抽帧」关系**。步骤图来自香哈/下厨房图文抓取，视频来自懒饭（lanfanapp.com）单菜短视频。所谓「图序错位」绝大多数是抓取入库时的**步骤顺序错配**，图片本身内容是对的，只是挂到了错误的步骤号上。

---

## 问题 1：步骤图是不是步骤视频的帧？视频文件在哪？

**答：不是。步骤图和视频不同源。**

证据链：

| 项 | 步骤图（image_url） | 步骤视频（video_url） |
|---|---|---|
| 来源 | 香哈 / 下厨房图文菜谱抓取 | 懒饭 lanfanapp.com 单菜短视频（`i4.chuimg.com/*.mp4`，720×720） |
| 采集脚本 | `holia_import/v61_fetch_step_imgs.py`（"从香哈/下厨房抓真实步骤图"） | `holia_import/v97_lanfan_fetch.py` + `v95/v96` 索引匹配 |
| 落地路径 | `wokmaster-steps` 仓库 gh-pages 分支 `steps/<slug>/sN.jpg` | `wokmaster-steps` 仓库 `videos/` + stariidata CDN |
| 生产字段 | `recipe_steps.image_url` | `recipe_steps.video_url` |
| 本地缓存 | `holia_import/_step_photos/`（8,632 张 jpg） | `holia_import/_lanfan_videos_bg/`（213 个 mp4，1.3 GB） |

- `v61_fetch_step_imgs.py` 文档字符串原文：「从香哈/下厨房抓真实步骤图 -> `_step_photos/<slug>/sN.jpg`」，抓取函数 `fetch_xiangha()` / `fetch_xiachufang()` 用正则抓 `data-echo` 图片 URL，**没有视频/抽帧逻辑**。
- `v97_lanfan_fetch.py` 文档字符串原文：「懒饭**没有分步配图**（用视频代替），所以它是「补视频」的源，不是「补步骤图」的源」。
- 1228 步图序错位中，大量是**同一道菜内的步骤前后错位**（例：菜 773 葱花卷，s2 图是揉面=第1步、s3 图是抹葱油=第4步），这是抓取时把图片按错序落盘/回填，不是视频帧切错点。
- 因此不存在「从步骤视频重抽正确帧来修图序」的路径——视频里根本没有对应这些图文步骤的、可一一映射的帧集合。

补充：审计中确有一批图**本身就是短视频截图**（带字幕残影/节目水印，如 214 凉拌毛肚、253 得莫利炖鲫鱼），那是**香哈/下厨房原始图文素材里就混入了视频截图**，属于来源质量与版权风险问题（`fix_manifest.md` C5 类，49 步带博主水印），与「步骤视频抽帧」无关。

## 问题 2：能否从视频重抽正确帧？用什么工具/命令？一帧成本？

**答：技术上可行，但对「修图序错位」不适用（见问题 1）；对「补缺图」是候选修法之一，但有成本，须 Muse 裁定。**

- 工具：ffmpeg。历史脚本 `holia_import/v108_separate_bg.py` 记录了本机 ffmpeg 路径（`imageio_ffmpeg` 捆绑的 `ffmpeg-win-x86_64-v7.1.exe`）。**注意：该路径指向的 Python 3.13.12 环境文件本轮实测不存在**（版本升级后路径已失效），若要用需先重装/重定位 ffmpeg——这是有成本的准备动作。
- 抽帧命令（标准做法）：`ffmpeg -ss <秒> -i video.mp4 -frames:v 1 -q:v 2 out.jpg`。
- 成本：视频 720×720 单菜短视频（约 5–8 MB/条），本地缓存 213 条覆盖 213 道菜；**覆盖率仅 213/1216 ≈ 17.5%**，且视频是「一道菜一条连贯流程」，没有与文字步骤一一对应的时间点标注，要抽到「第K步的帧」需人工逐条看视频定时间点。
- 结论：这不是低成本批量修法。按 INBOX 规则「任何有成本的修法先报 Muse 裁定，不擅自做」——**列为待裁定项，不执行**。

## 问题 3：免费 200 道的名单在哪（哪个文件/表/字段）？

**答：DB 字段是 `recipes.is_premium` / `recipes.premium_tier`；「200 Free」是营销口径数字，不是精确的免费名单文件。**

证据：
- Supabase `recipes` 表字段：`is_premium`（bool）、`premium_tier`（text）。前端过滤见 `wokmaster_source/flutter-demo/lib/data/repositories/recipe_repository.dart`：
  ```dart
  if (onlyFree) { q = q.eq('is_premium', false); }
  ```
- 实测计数（anon key，REST `Prefer: count=exact`）：
  - 全库 recipes：1,713；`is_premium=false`：1,688；`is_premium=true`：25。
  - published：1,216；其中 `is_premium=false`：1,199；`premium_tier=none`：1,198。
- 「`1,216 Recipes. 200 Free.`」来自 v63 改动（`archive/2026-12-03_1132-v63-app-changes.md` 第 0 项，写入 web title / OG / manifest / 登录页 / 首页），是**营销 slogan 数字锚**，没有对应的「恰好 200 道」名单表/文件。
- 判断：若 Muse 要的是「免费层可做的菜」名单，跑 `recipes?status=eq.published&is_premium=eq.false` 即得（实测 1,199 道）；若坚持「200 Free」口径，需要 Muse 明确 200 道的定义/名单来源——**列为待裁定项**。

## 问题 4：db_url 与磁盘文件名的完整对照能否拉出来？已知指错有哪些？

**答：能拉。对照规则是确定性的，且已有现成证据，无需重做。**

- 对照规则（确定性的）：
  - 磁盘：`holia_import/_step_photos/<slug>/sN.jpg`
  - 线上：`https://jimmyta0899.github.io/wokmaster-steps/steps/<slug>/sN.jpg`（`deploy_steps_repo.py`：REPO=`jimmyta0899/wokmaster-steps`，BRANCH=`gh-pages`，路径 `steps/<slug>/sN.jpg`）
  - DB：`recipe_steps.image_url` 存的就是上述线上 URL。
  - 因此 `db_url ↔ 磁盘文件名` = `<slug>/sN.jpg` 一一对应，可批量生成，不需要额外查询。
- 已知指错（image_url 与实际步骤号不符）：
  - 483 hunan-fermented-black-bean-pork：第3步 image_url 指向 `s2.jpg`（实为成菜），第2/4步空 URL。
  - 495 hunan-stir-fried-youxian-dried-tofu-pork：第3步指向 `s2.jpg`（实为炒肉片），第2/4步空 URL。
  - 771 savory-nut-oil-porridge：第3步指向 `s2.jpg`（与第2步同图，md5 相同），第4步缺失。
  - 897/933/953/998：本轮在分册中未逐一命中具体行（INBOX 举例），类型同属「basename 与步骤号不符」；完整清单以 `archive/round4/image-audit/` 各分册「实为第K步」列为准。
  - 现成修复证据：`batch51_url_fix.json`（REVIEW v88 的 7 条 data fix，只改审计快照与 manifest 的 db_url，**未写生产库**）。
- 红线：以上均为「对照/清单」，**未写生产 Supabase**。

## 问题 5：步骤图现在存在哪？

**答：三处，均已核实。**

1. 生产线上：`https://jimmyta0899.github.io/wokmaster-steps/steps/<slug>/sN.jpg`（gh-pages 分支；由 `deploy_steps_repo.py` 推送）。
2. 本地源图：`E:/data/2026-10-15-11-35-18/holia_import/_step_photos/<slug>/sN.jpg`，8,632 张 jpg。
3. DB 引用：`recipe_steps.image_url`（生产 Supabase，anon 可读 8,345 步）。

---

## 移交给 Muse 的待裁定清单（有成本/有口径歧义，本轮未执行）

1. **视频重抽帧修图序**：不适用（图非视频帧）；若要补缺图，覆盖率仅 17.5%、ffmpeg 路径已失效、需人工定帧——是否投入？
2. **「200 Free」口径**：DB 实测免费 1,199 道，"200" 是营销数字。要精确名单还是改文案？
3. **落地路径选择**：148/149 条是「图内容错位、URL basename 正确」，改 image_url 无效。两条路：(a) 重排 gh-pages 图片文件（改 `wokmaster-steps` 仓库内容——需 Muse 明确授权，触碰 gh-pages）；(b) 在 app 层加 per-step image override 映射（改代码——需 Muse 明确授权，本任务约束「不动代码」）。**均未执行，等裁定。**
4. **ffmpeg 重定位/重装**：若采纳视频方案，需先解决工具链。
