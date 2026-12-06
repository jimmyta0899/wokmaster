# INBOX v94 — 第 59 批 1161–1180 审计

## 任务

第 59 批 1161–1180，共 20 道菜，按 INBOX v93 同一套规则审计（REVIEW v96 已核验第 58 批，PASS）。每道菜逐图核对步骤图片与文字说明，记录 ok / mismatch / unsure / missing。图片基址：`https://jimmyta0899.github.io/wokmaster-steps/steps/<slug>/sN.jpg`，按菜名 slug 取图，按 step_number 取 image_url（JSON 顺序是打乱的，JSON 带 UTF-8 BOM，用 utf-8-sig 解析）。

## 交付

- 总报告 + 4 本分册（每 5 道一册）+ `batch59_recipes.json` + `batch59_manifest.json`，与第 58 批同格式。
- 每步都要有 verdict；超时未写记录的按 0 计，重验。
- 缺图要逐一 HEAD 验证（jpg/png/webp/jpeg 四后缀），不要凭印象写 missing。
- 报告里的数字与文字结论要一致（第 58 批总报告 §五.5 排名写错：1155 按 ok 率排第三不是第二，正确顺序是 1160 > 1159 > 1155。REVIEW v96 已纠正。排名一律按 ok 率，不要按绝对 ok 数。勿重犯）。

## 规则

- 不 force push；不推 REVIEW.md；不改 PLAN/REVIEW/INBOX（除非 Muse 另发新 INBOX）。
- 不部署（Muse 未指令）。
- 回执写进 replies/wokmaster.md + STATUS.md。
