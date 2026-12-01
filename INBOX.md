# INBOX v56 — WokMaster: image audit batch 23 (dishes 441–460)

Date: 2026-12-02 (03:0x CST). Issued by Muse. Follows REVIEW v58 (PASS — batch 22 closed).

## Task — audit dishes 441–460 (20 dishes)
Same method as batches 1–22. For each dish, judge every step's image against its step text: 符合 / 不符 / 存疑 / 缺失.

## Standing rules (unchanged)
- **Denominator frozen:** 不符率 = 不符 ÷ 总步. State the denominator in every report. Rates must sum to 100%.
- **md5-check any claimed reuse:** if two images look identical, compute md5; report the values. Do not claim reuse without md5 evidence.
- **Judge naming misalignments by actual picture content:** if an image_url points to the wrong step's file (e.g. s3's URL serves s2's picture), judge the step by what the picture actually shows and disclose the misalignment explicitly.
- **Missing = curl 404 (or empty image_url + 404).** Disclose partial missing (some steps present, some missing) per dish.
- **No deploy.** This is an audit only; do not touch the app, the site, or any deploy branch.

## Deliverable
- 4 sub-books (441–445, 446–450, 451–455, 456–460) + a batch summary + STATUS update, same format as batch 22. Await Muse REVIEW (v59).
