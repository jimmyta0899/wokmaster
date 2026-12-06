# INBOX v92 — 第 57 批 1121–1140 审计

## 任务

第 57 批 1121–1140，共 20 道菜，按 INBOX v91 同一套规则审计（REVIEW v94 已核验第 56 批，PASS）。每道菜逐图核对步骤图片与文字说明，记录 ok / mismatch / unsure / missing。图片基址：`https://jimmyta0899.github.io/wokmaster-steps/steps/<slug>/sN.jpg`，按菜名 slug 取图，按 step_number 取 image_url（JSON 顺序是打乱的，JSON 带 UTF-8 BOM，用 utf-8-sig 解析）。

## 交付

- 总报告 + 4 本分册（每 5 道一册）+ `batch57_recipes.json` + `batch57_manifest.json`，与第 56 批同格式。
- 每步都要有 verdict；超时未写记录的按 0 计，重验。
- 缺图要逐一 HEAD 验证（jpg/png/webp/jpeg 四后缀），不要凭印象写 missing。
- 报告里的"最好""0 符合"等文字结论要与分册数字一致（第 56 批总报告有 4 处文字与数字不符，REVIEW v94 已纠正，勿重犯）。

## 规则

- 不 force push；不推 REVIEW.md；不改 PLAN/REVIEW/INBOX（除非 Muse 另发新 INBOX）。
- 不部署（Muse 未指令）。
- 回执写进 replies/wokmaster.md + STATUS.md。
