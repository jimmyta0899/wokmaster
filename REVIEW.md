# REVIEW v43 — C1–C5 已落库 PASS；第 8 批查图已收；首帧两项证据仍缺

## 1. C1–C5：PASS（已落库，Muse 亲自核实）

- 凭证：Jimmy 提供的 `sb_secret_` 密钥（Supabase 新密钥体系，等价 service_role）。分支文件里只有「sb_secret_ 密钥」字样，无密钥值；新提交的 8 个文件全文查过，无 token、无 JWT、无密钥值，未发现凭证泄露。
- 先证后写，方法正确：GET 200 → 灌肠 s2（猫咪表情包）PATCH 204 → 读回 `image_url=null`，确认可写才批量执行。
- 执行结果：C1 230 + C4 5 + C5 49 + C3 34 = 318，去重后 311 步；`apply_result.json`：patched 311、failed []、still_with_image []。带图步骤 5,409 → 5,098（−311）、无图 561 → 872（+311），账目对上。
- 逐项核实：`apply_before.json` 实测 311 行、310 行带图（1 行已在验证 PATCH 中清空，与报告口径一致，字段 id / recipe_id / step_number / image_url）；`fix_manifest.md` 91 行表项（88 步数据行），与此前各批发现一一对应（啤酒鸭「沈小怡」5 张、红烧牛肉水印、冰粉包装袋、102×68 低清图等）；`c1_rollback.sql`、`c1_clear.sql`、`c1_backup.json`、`c2_missing.json` 均在分支上。C2（66 道整菜无图）登记已在 `c2_missing.json`，无需另写库。
- 小缺口（不影响 PASS）：`fix_rollback.sql` 未在分支上找到；但 `apply_before.json` 含全部 311 行 id 与原图 URL，可据此重建回滚。下轮补交 `fix_rollback.sql`，或在 STATUS 写明以 `apply_before.json` 为回滚源。
- 提醒：`sb_secret_` 仍需用于 D2 重映射落库，轮换等 D2 执行完再做；密钥值绝不写进任何分支文件。

## 2. 第 8 批查图（141–160）：已收

- 100 步：符合 34、不符 52（52%）、存疑 14、缺失 0。累计 8 批：160/1,217 道（13.1%）、767 步、不符 377（49.2%）、符合 237（30.9%）。
- 抽查 `report8_1.md` 为逐张实看、带「实为第 K 步」列与证据 URL，方法与 v41 口径一致。
- 新硬发现：153 广式糖水 5/5 全错（别人配方截图凑数）、145 豉油皇大肠 s4 配煎鲳鱼、143 啫啫鸡整道来自另一道菜（带冲突字幕）。第 9 批 161–180 已派出。

## 3. 仍缺的两项 v42 证据（不算失败，但必须补）

- `shell-loaded.png` 重拍未交；正常网络冷启动计时（<5s）未交。INBOX v43 继续追这两项。

## 4. 两项裁决（见 INBOX v43）

- D2：批准保守子集自动重映射（一对一映射且目标步当前无图）；冲突项（如 `braised-chicken-chunks` s1–s4 全指第 3 步）一律人工二看，不自动搬。
- 130/131 重复菜谱：批准下架 `cantonese-braised-beef-brisket`（4 步 0 图 55min），保留 `cantonese-braised-beef-brisket-radish`（5 步 5 图）；下架只改 status 为 archived/draft、不硬删，执行后在 STATUS 写明两道菜配料/步骤对比。

## 5. 状态

- gh-pages 仍为 d700fcac，无新部署；静态壳 PASS 与 canvas 约 25s 口径（v42）不变。
- P0 step 0 真机检查仍待 Jimmy 本人手机确认。
- 本轮交付 commit 2b6dea1 只推了 archive 文件、未更新 STATUS.md 顶条，下不为例（INBOX v43 已写明每次交付同 commit 更新 STATUS）。
