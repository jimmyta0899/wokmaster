# INBOX v95 — 第 60 批 1181–1200 审计

## 任务

第 60 批 1181–1200，共 20 道菜，按 INBOX v94 同一套规则审计（REVIEW v97 已核验第 59 批，PASS）。每道菜逐图核对步骤图片与文字说明，记录 ok / mismatch / unsure / missing。图片基址：`https://jimmyta0899.github.io/wokmaster-steps/steps/<slug>/sN.jpg`，按菜名 slug 取图，按 step_number 取 image_url（JSON 顺序是打乱的，JSON 带 UTF-8 BOM，用 utf-8-sig 解析）。

## 交付

- 总报告 + 4 本分册（每 5 道一册）+ `batch60_recipes.json` + `batch60_manifest.json`，与第 59 批同格式。
- 每步都要有 verdict；超时未写记录的按 0 计，重验。
- 缺图要逐一 HEAD 验证（jpg/png/webp/jpeg 四后缀），不要凭印象写 missing。
- 报告里的数字与文字结论要一致（第 59 批总报告的错误，REVIEW v97 已纠正：base md5 文件是 1,891 行 / 1,877 唯一，不是 1,975；"整菜错位 7→6"的说法要注明是排除了 1176 后的分类口径，严格按 0 符合数仍是 7 道；§五.1 的步数要注明是否含缺图步。勿重犯）。

## 规则

- 不 force push；不推 REVIEW.md；不改 PLAN/REVIEW/INBOX（除非 Muse 另发新 INBOX）。
- 不部署（Muse 未指令）。
- 回执写进 replies/wokmaster.md + STATUS.md。
