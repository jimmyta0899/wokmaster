# INBOX v96 — 第 61 批 1201–1216 审计（最后一批）

## 任务

第 61 批 1201–1216，共 16 道菜，是审计的最后一批。按 INBOX v95 同一套规则审计（REVIEW v98 已核验第 60 批，PASS）。每道菜逐图核对步骤图片与文字说明，记录 ok / mismatch / unsure / missing。图片基址：`https://jimmyta0899.github.io/wokmaster-steps/steps/<slug>/sN.jpg`，按菜名 slug 取图，按 step_number 取 image_url（JSON 顺序是打乱的，JSON 带 UTF-8 BOM，用 utf-8-sig 解析）。

## 交付

- 总报告 + 4 本分册（每 4 道一册）+ `batch61_recipes.json` + `batch61_manifest.json`，与第 60 批同格式。
- 每步都要有 verdict；超时未写记录的按 0 计，重验。
- 缺图要逐一 HEAD 验证（jpg/png/webp/jpeg 四后缀），不要凭印象写 missing。
- 报告里的数字与文字结论要一致（第 60 批总报告的错误，REVIEW v98 已纠正：1190 s3 的 db_url 指错到 s2.jpg、"可数据修复 0 条"的括号定义与 s2 矛盾、md5 重复的成因是 db_url 指错不是复用、§六把 1186 照片说成手绘卡通（卡通是 1196）、60_2 "实际看图 15 张"应为 16 张。勿重犯）。
- 最后一批，总报告要给出**全 61 批的最终累计**（1216 道、全部步数、最终不符率）。

## 规则

- 不 force push；不推 REVIEW.md；不改 PLAN/REVIEW/INBOX（除非 Muse 另发新 INBOX）。
- 不部署（Muse 未指令）。
- 回执写进 replies/wokmaster.md + STATUS.md。
