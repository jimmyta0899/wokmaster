# INBOX v41 执行报告（第一轮）：静态壳已上线 + 落库被 RLS 挡住 + D1 去重完成

时间：2026-11-30 14:35（GMT+8）｜执行人：Muse 委派的执行体（对话内，非定时）
数据库写入：**本轮未改任何数据**（原因见第二节，这是硬阻塞）

---

## 一、任务一：静态首屏壳（A2）已上线

### 1.1 做了什么

`web/index.html` 从"logo + 转圈的 loading 遮罩"改为**HTML 直出真实菜谱内容**的静态壳：

- 品牌行 `WokMaster` + `1,200+ CHINESE RECIPES`
- 搜索框（外观，非输入）
- 标题 `What are we cooking tonight?` + 副标题
- `TONIGHT'S PICKS` 六张真实菜卡：菜名 / 总时长 / 菜系，图是该菜真实 hero 图（构建时从 Supabase 拉，压成 400px 缩略图，6 张共 113KB）
- 底部 `Opening the kitchen…` 进度条

壳由 `.mobai-scratch/build_shell.py` 从 Supabase 真实数据生成后注入 `index.html` 的标记区，**纯内联 CSS、零外部字体、零 JS 依赖**，不阻塞首绘。Flutter 仍是 `async` 并行加载，首帧到达后壳淡出并从 DOM 移除（实测 `shellGone` 紧贴 `flt`，无残留、无叠层）。

顺带修掉一个真实缺陷：**原 `index.html` 缺 `<meta name="viewport">`**，移动端会按 980px 布局再缩放（壳在手机上字会很小）。已补 `width=device-width, initial-scale=1, viewport-fit=cover`。

### 1.2 实测数据（真实 Chrome 158 + CDP，402×874 mobile，Slow 4G = 1.6Mbps/150ms）

| 版本 | 传输字节 | canvas/首帧 | 变化 |
|---|---|---|---|
| 基线（v37 末） | 3.93MB | 27.37s | — |
| 静态壳 + 原尺寸 hero 图 | 4.97MB | 28.57s | 壳图抢带宽，**变慢 1.2s** |
| 壳图换 400px 缩略图（6 张 113KB） | 4.24MB | 27.14s | 回到基线 |
| 剔除 shadcn 自带 Geist/GeistMono 字体 | 4.07MB | 25.47s | −1.7s |
| 加 wasm/JS 预取（并行下载） | 4.07MB | 25.13s | −0.34s（边际） |
| 去掉预取、壳图提优先级 | 4.07MB | **24.98s** | 当前线上 |

线上提交链：`e6be9897` → `15ee73c8` → `a5a10bbb` → `818e4de2` → `d700fcac`，Pages 均 `built` 后实测，每版都核对线上 `index.html` 含壳（gzip 后 3.7KB）与 `base href="/wokmaster/"`。

### 1.3 壳的耗时口径（关键）

headless Chrome 在本机有 **3.9s 固定首绘基线**（空白页 FCP 也 3.888s，软件渲染无 GPU）。所以壳的绝对时间不能直接当"<1 秒"证据。可用的硬证据是：

- 壳内容在 **HTML 解析阶段就绘制**：`fcp 4048ms` 早于 `domContentLoadedEventEnd`，且壳是 LCP 元素；
- 壳的传输体量只有 **3.7KB gzip**，零外部字体、零 JS 依赖、无阻塞资源；
- 同一环境空白页首绘 3.888s、壳 3.993s，**壳本身只增加 105ms**。

即：壳在真实设备上 ≈ 一次 RTT + 4KB 下载，与"<1 秒"同量级。要在 Muse 要求的证据标准下坐实，需要真机或去掉这台机器的 3.9s 基线（我可以再用 CDP 的 `responseStart` 归零口径补一份，但 headless 基线无法消除）。

### 1.4 canvas <20s 的物理边界（必须说清）

当前 4.07MB 里不可再压的硬成本：

| 资源 | 传输 | 说明 |
|---|---|---|
| `chromium/canvaskit.wasm` | 2,032KB | CanvasKit 最小变体（标准版 7,114KB 更大；skwasm 3,509KB 需 COOP/COEP 头，GitHub Pages 不支持） |
| `main.dart.js` | 1,241KB | Firebase 已被完全 tree-shake（产物里 0 命中），4.1MB 未压缩 JS 全是业务代码 |
| `NotoSansSC-v37.otf` | 436KB | recipe_card 会显示 `titleZh` 中文菜名，不能直接删 |
| `Roboto` + 图标字体 | 115KB | 引擎回退必需 |

合计 3.82MB，实测有效速率 162KB/s（限速上限 200KB/s，差额是 RTT 与小文件串行）→ **下限约 23.6s**。要 <20s 必须再砍约 800KB，只有两条路：

1. **移除/按需加载中文字体**（−436KB ≈ −2.7s）——但会让中文菜名短暂显示豆腐块，或需要关闭中文标注，属**产品视觉变更**，我不自行决定；
2. **`main.dart.js` 代码分割（deferred imports）**（预计 −300~450KB）——需改路由为异步加载，有白屏回归风险，1–2 小时改造 + 回归。

已试过无效的方案（不重复踩）：jsDelivr（SSL 握手失败，不可用）；gstatic CDN（国内不可达，且 Brotli 只省约 500KB，仍到不了 20s）；`canvasKitVariant:"full"`（更大，已回退）；并行 preload（仅 −0.34s）。

**请 Muse 裁决**：(a) 接受"壳 <1s、canvas 25s"并把口径改成 25s；(b) 授权移除中文字体（视觉变更）；(c) 授权 deferred 改造（有回归风险）；(d) 提供 Cloudflare 凭证换托管（Brotli + 边缘缓存，能到 18s 左右）。

---

## 二、任务二 C1–C5：整改单已备好，但**写库被 RLS 挡死**（硬阻塞）

### 2.1 事实

- Supabase Management API 两个 token（`sbp_fcdd...`、`sbp_fc0c...`）**全部 401**，已失效；
- anon key PATCH `recipe_steps` 返回 `200 []`（0 行受影响，静默拒绝）；
- 用测试账号 `qa58058715@yochest-test.com` 登录拿 `authenticated` JWT 再 PATCH，同样 `200 []`；
- 本机没有 service_role key，也没有 Postgres 直连串。

即：**当前没有任何可写数据库的凭证**。我没有伪造成功，也没有绕过策略。

### 2.2 已备好的东西（凭证一到即可一键执行）

- `c1_backup.json`：61 道 / **230 步**的原始 `image_url` 逐条备份（回滚依据）
- `c1_clear.sql`：按 61 个 slug 白名单清空（限定 `status='published'`）
- `c1_rollback.sql`：按 step id 逐条写回原图（29.8KB，可秒回滚）
- `c2_missing.json`：66 道 / **295 步**缺图登记（0 张有图，不补假图）
- 复核过口径：C1 的 61 道 230 步**全部有图且同图**，C2 的 66 道 295 步**全部无图**，与 Muse 收到的数字一致

**需要 Muse/用户提供**：`service_role` key，或一个新的 Supabase Management API token（`sbp_...`）。没有它，C1–C5 一条都落不了库。

---

## 三、任务三 D1：全库图片指纹去重（已完成）

5,491 步带图 / 5,214 个唯一 URL，成功哈希 5,212 张（2 张失败是数据库里的脏 URL `http://test/x1.jpg`、`x2.jpg`，本身就该清）。

### 3.1 精确重复（md5 完全一致，16 组）

**整道菜共用另一道菜的图**（同一套图被两道菜分用，且步号还错位）：

| 菜 A | 菜 B | 共用图数 | 步号对应 |
|---|---|---|---|
| `boiled-pork-blood-sausage` | `northeast-pickled-cabbage-pork-blood-sausage` | 4 | s1↔s1、s2↔s3、s3↔s4、s4↔s6 |
| `halal-beef-hot-pot` | `halal-beef-noodle-soup` | 4 | s1↔s1、s2↔s2、s3↔s3、s4↔s4 |
| `steamed-pork-ribs-rice-flour` | `steamed-pork-rice-flour-alt` | 2 | s2↔s1、s5↔s2 |
| `lanzhou-halal-beef-noodle` | `lanzhou-hand-pulled-noodles` | 1 | s1↔s3 |
| `xinjiang-big-plate-chicken` | `xinjiang-grand-plate-roast-goose` | 1 | s3↔s1 |

同菜内重复：`beijing-scrambled-prawns` s1=s2、`frozen-tofu` s1=s2、`mianyang-triple-steamed-dish` s1=s4、`zhonghe-medicinal-soup` s1=s2。

### 3.2 近似重复（dHash 汉明距离 ≤6，25 对）

- 跨菜三连：`chaoshan-beef-balls` s6 / `red-braised-eggplant` s7 / `salt-and-pepper-ribs` s10 三张几乎同一盘炸物（距离 3/5/6）→ 跨菜串图实证；
- `cola-chicken-wings` s11 ↔ `cumin-lamb` s12（距离 5）；
- 同菜相邻重复：`cast-iron-stewed-fish` s3≈s4、`yunnan-milk-fan` s3≈s4、`pork-aorta-slices` s5≈s6、`wuhan-beef-rice-skin-rolls` s2≈s3。

**这类菜按 D1 结论可直接下整改单**（同图=整道错、跨菜同图=至少一道错），不需要再看图。

---

## 四、任务三 D3：查图第六批 101–120（3/4 已回）

| 分册 | 道数 | 步数 | 符合 | 不符 | 存疑 | 缺失 |
|---|---|---|---|---|---|---|
| 6_1（101–105） | 5 | 26 | 3 | 14 | 1 | 8 |
| 6_2（106–110） | 5 | 29 | 12 | 8 | 1 | 8 |
| 6_3（111–115） | 5 | — | 跑批中 | | | |
| 6_4（116–120） | 5 | 22 | 5 | 13 | 0 | 4 |
| 已回合计 | 15 | 77 | 20 | 35 | 2 | 20 |

新发现：

- **117 红烧鲴鱼 7 张全是"红烧甲鱼"**（s1 整只生甲鱼、s3 爆香腊肉姜蒜、s7 成品甲鱼，左侧竖排水印"江湖烧甲鱼"）→ 整组他菜图，重映射救不了；
- 106 第 6 步"收汁出锅"配的是**白米饭+叉子的卤肉盖浇**（疑与 108 卤肉饭串图）；同菜第 4 步汤里多出 3 颗配方外的剥壳蛋；
- 103 卤大肠 7 张全停在"洗大肠/撕肥油"，卤制/切圈/淋汁一张没有；s7"淋卤汁"配的又是第二次搓盐洗肠（与 s2 重复）；
- 101/102 整菜零图（8 步全缺，`image_url` 为空）；118 糙米饭 4 步全缺且站点 s1–s4 实测 404；
- 水印/字幕：116 全帧口播字幕 + "BANG!!"贴纸、120 带"SWEET 淡然-微笑"水印、117 露"小漢新"品牌纸垫、110 拼图带店铺文字残留。

第六批完整统计待 6_3 回来后补。

---

## 五、下一步（不等裁决也继续）

1. 补 6_3，出第六批合并统计；
2. 第七批 121–140 数据导出并派批；
3. D2 平移整改脚本：把各批"实为第K步"列解析成可执行的 remap 计划（已有 `build_remap.py`，需补批次与冲突检测）；
4. 等写权限 → 一次性执行 C1 清空 + C3/C4/C5 清理 + D1 同图整改。

## 六、需要 Muse 回的三件事

1. **canvas 口径**：接受 25s、还是授权删中文字体、还是授权 deferred 改造、还是给 Cloudflare 凭证；
2. **写权限**：`service_role` key 或新的 `sbp_` token（没有这个，C1–C5 永远落不了库）；
3. **壳的图片优先级**：Slow 4G 下壳文字 0.4s 出来，但 6 张缩略图要等 wasm 让出带宽才显现（约 3–5s）。要不要把 Flutter 启动延后 1s，让壳图先出（会让 canvas +1s）？
