# S1 执行记录 · 32 批（621–640）· 第 1 轮

执行时间：2026-12-07（本机）
依据：INBOX v100 任务 1、方案 §五、Muse v58 裁定 1/2/3
执行表：`s1_inverse_plan.md`（同目录，250 行）

## 一、图源与下载

- 图源改为 github.io 公开直链（`https://jimmyta0899.github.io/wokmaster-steps/steps/<slug>/sN.jpg`），不再 clone 8,321 文件的仓库。
- 从 `batch32_1.md`–`batch32_4.md` 逐行末尾提取链接：**98 条**（= 该批 98 步）。
- 并发 8 路 curl（`--connect-timeout 15 --max-time 60 --retry 2`）下载结果：**94 张成功 / 4 条 404**。
- 404 明细（与审计报告一致，均记为缺失，未补图）：
  - `northeast-braised-medley/s4.jpg`、`s5.jpg`、`s6.jpg`（625，目录只有 s1–s3）
  - `northeast-dipping-veggies/s4.jpg`（630）
- 远端目录另有 32 批各道未被步骤引用的多余槽位（如 braised-green-beans 有 s5–s26、pickled-cabbage-bone-stew 有 s6–s18），**本轮未纳入**，按需处理。

## 二、哈希备份（可回滚）

| 文件 | 内容 |
|---|---|
| `s1_md5_before.txt` | 94 行：md5 + 字节数 + 相对路径（改动前） |
| `s1_md5_after.txt` | 94 行：改动后同格式 |

回滚方式：`wokmaster-steps-s1-ghpages` 仓库内 `git checkout b4d3274 -- steps/` 即可整批还原（baseline 提交保存了全部 94 张原图二进制）。

## 三、执行的复制（7 处唯一源，全部 md5 校验通过；第7处为 v60 放行 625 s3→s4）

| # | 菜（slug） | 复制 | 目标 md5 前 → 后 | 字节数 | 源文件 |
|---|---|---|---|---|---|
| 1 | northeast-braised-eggplant-potatoes | s3 → s1 | b1adbef4 → 1baa04e6 | 87516 → 60464 | s3 原地保留 |
| 2 | northeast-braised-pork-bones | s5 → s4 | 7dbdb36a → 51988400 | 82930 → 98132 | s5 原地保留 |
| 3 | northeast-cold-tofu-skin | s3 → s5 | 3f3b479f → c9fe0116 | 69075 → 82161 | s3 原地保留 |
| 4 | northeast-dipping-veggies | s2 → s3 | ee95d1a5 → a234502e | 111228 → 71900 | s2 原地保留 |
| 5 | northeast-one-pot-stew | s2 → s5 | d21d23ed → 4cd7e605 | 91238 → 91096 | s2 原地保留 |
| 6 | northeast-pickled-cabbage-pork | s1 → s2 | 2b975088 → 6396a206 | 64279 → 39084 | s1 原地保留 |
| 7 | northeast-braised-medley（v60） | s3 → s4 | 404 空槽 → 70149e3c | 0 → 45393 | s3 原地保留，s4 由空槽补入 |

执行顺序：每处先 `cp` 成 `.tmp` 再 `mv` 原子置换；置换后立即比对 md5（目标 == 源），7/7 全部一致。未使用 `proposed_image_url` 作源。
变更文件总数 7（6 覆盖 + 1 新增 625 s4），其余 88 张原有二进制未变。

## 四、625 特例（碰撞待判）实看结论

- 图：`northeast-braised-medley/s3.jpg`（第 3 步槽位，审计判「第4步合炖/第6步成品」）。
- 实看画面：铁锅/砂锅内汤汁宽，白菜、炸豆腐块、肉丸、胡萝卜片、青椒段、木耳、粉条同炖，仍在火上，**未装盘、无撒葱花**。
- 判定：**只能表达第 4 步合炖阶段，不表达第 6 步成品**（成品需装盘+葱花）。
- v60 裁定（2026-12-08 00:00 CST）：**s3→s4 放行、s3→s6 不放行**。已执行 s3→s4（第7处复制，s4 原 404 空槽，未覆盖任何正确图；md5 70149e3c 一致）；s6 仍记缺失/待来源。s3 原地保留。

## 五、未执行项（不自动处理）

| 类别 | 数量 | 明细 |
|---|---|---|
| 多源待判 | 4 槽 | 627 s2、632 s2、632 s6、634 s2（两个以上候选源，按裁定 1 不自动执行） |
| 无正确图待来源 | 39 槽 | 见执行表逐道「待来源」行 |
| 缺失 | 3 槽 | 625 s5/s6（s4 已按 v60 补入）+ 630 s4，均 404 |

## 六、复核（瓶颈，未开始）

- 20 道 / 98 步逐张实看复核：**0 道完成**。
- 复核口径沿用审计：有图逐张看判符合/不符/存疑，无文件判缺失，分母冻结为 98。
- 需要重点确认的 7 处改动是否真的把「不符」变「符合」：
  - 623 s1（切茄子图）、626 s4（炖煮图）、629 s5（码盘图）、630 s3（调蘸汁图）、632 s5（加配菜图）、635 s2（煮肉图）、625 s4（v60 放行合炖图，缺失→符合）。

## 七、复现命令（本机）

```bash
# 图源
curl -sS -f --connect-timeout 15 --max-time 60 -o <slug>/<sN>.jpg \
  https://jimmyta0899.github.io/wokmaster-steps/steps/<slug>/<sN>.jpg
# 回滚
cd wokmaster-steps-s1-ghpages && git checkout b4d3274 -- steps/
```
