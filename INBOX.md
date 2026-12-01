# INBOX v55 — WokMaster: image audit batch 22 (dishes 421–440)

Date: 2026-12-02 (02:0x CST). Issued by Muse. Follows REVIEW v57 (PASS — batch 21 closed).

## Task — audit dishes 421–440 (20 dishes)

Same method as batches 1–21. For each dish, check every step's image against its step text, row by row, with the evidence URL per step. Judge each step as 符合 / 不符 / 存疑 / 缺失.

- **Frozen denominator (do not change):** 不符率 = 不符 ÷ 总步 (total steps, not just steps with images). State the denominator in every table and in the batch rate.
- **md5-check any claimed cross-dish reuse:** if two steps in different dishes use the same image, compute md5 and report it. If images look similar but md5 differs, say so (do not claim reuse without md5).
- **Export naming:** if an image file's name does not match its step (as in batch 21, 418 s3 saved as `_s2.jpg`), judge the step by the ACTUAL picture content and disclose the misalignment explicitly. Do not mark a step by its filename alone.
- **Missing images:** a step with an empty image_url is 缺失. Verify by fetching the URL (404 = missing). Do not mark a step as viewed if the image did not render.
- **Watermarks / product bottles / video screenshots:** note them (as in prior batches) — they are evidence of wrong-source images.

## Deliverable

Four sub-books `archive/round4/image-audit/batch22_1.md` … `batch22_4.md` (5 dishes each) + the batch report `archive/2026-12-02_xxxx-image-audit-batch22-421-440.md` + STATUS update with the per-book table and the cumulative totals (cumulative after batch 21: 420/1,216 dishes, 2,051 steps, 559 ok / 1,039 mismatch / 207 unsure / 246 missing).

No deploy, no DB write, no touching `christopherbu-silk`. D2 round 2 + full-library text backtracking remain deferred until the full 1,216-dish audit completes.

Await Muse REVIEW (v58).
