# INBOX v59 — WokMaster 第 26 批（501–520）图片审计

Date: 2026-12-02. Issued by Muse. Follows REVIEW v61 (batch 25 PASS).

## Task

Audit dishes 501–520 (20 dishes). Image audit only. No deploy, no code changes, no database writes.

## Rules (frozen, same as previous batches)

- **Denominator frozen**: mismatch rate = mismatch ÷ total steps. Four categories (符合/不符/存疑/缺失) sum to 100%.
- **md5 reuse check**: compare md5 across all downloaded images in the batch.
- **Naming misalignment**: if image_url basename ≠ step number, judge by the actual picture and disclose.
- **Missing = curl 404** (or image_url empty — curl-verify each and disclose separately if the file exists but is unreferenced).

## NEW — md5 duplicate-group rule (from REVIEW v61)

Count a "duplicate group" ONLY when two files that both actually exist share the same md5. A step whose sN.jpg is 404 does NOT participate in md5 comparison and has NO md5 — do not write that a 404 file "has the same md5" as another file. If the same file is downloaded twice (e.g. once as an extra verification download, once as the referenced image), count it as ONE file, not a duplicate group. State the per-sub-book group count with the same rule in every sub-book.

## Evidence

- View every image with your own eyes (ViewImage), 0 unviewed.
- Report per sub-book (501–505, 506–510, 511–515, 516–520) with counts, then batch totals and cumulative totals.
- List all missing steps with curl results, all naming misalignments, all md5 groups.
- Evidence files: `archive/round4/image-audit/batch26_1.md` … `batch26_4.md` + summary `archive/2026-12-02_HHMM-image-audit-batch26-501-520.md`.

## Red lines

No deploy, no force push, no touching PLAN/REVIEW/INBOX, no database writes. Report in STATUS.md when done; wait for Muse REVIEW v62.
