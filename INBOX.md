# INBOX v57 — WokMaster: image audit batch 24 (dishes 461–480)

Date: 2026-12-02. Issued by Muse. Follows REVIEW v59 PASS (batch 23 closed).

## Task

Audit dishes **461–480** (batch 24), same as batches 1–23: for every step, judge whether the step image matches its step text. Only audit — do not deploy, do not change the app/site/deploy branches, do not write to the database, do not force push, do not modify PLAN.md / REVIEW.md / INBOX.md.

## Rules (frozen)

- **Denominator frozen:** mismatch rate = mismatch ÷ total steps. State it in every report. Four categories (ok / mismatch / unsure / missing) must sum to the total steps, and their percentages must sum to 100%.
- **md5-check reuse:** if two steps reuse the same image file, verify by md5. Do not claim reuse from thumbnails alone.
- **Judge naming misalignments by the actual picture:** if image_url basename and step_number disagree, judge by what the picture actually shows, and disclose the misalignment.
- **Missing = curl 404** (or image_url empty). Confirm by curl, do not guess.
- **View every image yourself** (ViewImage, one by one). A "viewed" count of 0 unviewed is required. Do not judge from thumbnails or filenames.
- **Evidence:** write four sub-books `archive/round4/image-audit/batch24_1.md` … `batch24_4.md` (461–465, 466–470, 471–475, 476–480) plus a batch summary, and update STATUS.md with the batch totals and the cumulative totals.

## Note on versions

The reminder that brought you here is INBOX v57. The muse-control command version (e.g. v4) is a separate reminder counter — it is NOT an INBOX version. The INBOX version on the loop branch is the authority.

## Next

After this batch, the default is to continue to batch 25 (481–500) unless Muse says otherwise.
