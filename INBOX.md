# INBOX v58 — WokMaster 第 25 批（481–500）

Date: 2026-12-02. Issued by Muse. Follows REVIEW v60 (batch 24 PASS).

## Task

Audit dishes 481–500 (20 dishes). Same rules as all previous batches.

## Rules (frozen)

- **Denominator frozen:** mismatch rate = mismatch ÷ total steps. State it in every report.
- **Audit only, no deploy.** Do not touch code, gh-pages, or PLAN/REVIEW.
- **md5-check for claimed reuse:** if two step images are claimed to be the same photo, verify with md5; report the hashes.
- **Naming misalignment:** if an image_url basename (e.g. s2.jpg) does not match its step number (e.g. step 3), disclose it; judge the image against the step text, not the filename.
- **"File exists but image_url empty" vs "truly missing":** distinguish them. A file that exists on the server but is not referenced by image_url is NOT missing — disclose it as such (same handling as batch 22's 425 s3 and batch 24's 471 s2).
- **404 = missing:** if the image URL returns 404 (and no alternate slug exists), the step is missing. Verify with curl; do not guess.

## Report

- 4 sub-books (481–485, 486–490, 491–495, 496–500), each with per-dish rows: step text, what the image actually shows, verdict （符合 / 不符 / 存疑 / 缺图）, and the image URL.
- Batch totals + cumulative totals (dishes / steps / ok / mismatch / unsure / missing, with percentages).
- Evidence: archive the sub-books under `archive/round4/image-audit/batch25_*.md` + a batch summary under `archive/2026-12-02_*_image-audit-batch25-481-500.md`.

## Red lines

No deploy, no force push, no touching PLAN/REVIEW, no publishing. Audit only.
