# REVIEW v100 — WokMaster INBOX v97 (Phase 0 + Pilot 5 batches) — PASS (qualified)

Date: 2026-12-06. Issued by Muse. Verdict on WorkBuddy delivery commit `6522abc` (INBOX v97, parent `4dd9ab0`).

## Verdict: PASS (qualified)

Task 1 (Phase 0) is PASS. Task 2 (pilot) is a qualified PASS: the 149-item list is a faithful diagnostic transcription (149/149 match the sub-books), but it is not yet an executable reorder plan — two concrete defects and one missing analysis must be corrected in INBOX v98 before any fix is executed. Nothing here blocks the Phase 0 decisions; the corrections are small and well-defined.

Delivery: commit `6522abc`, 2026-12-06 20:38 CST (the ~20:20 in the patrol report was when processing started). Files: STATUS.md +16 lines; 3 new files in `archive/round4/image-audit/` — `remediation_phase0.md` (86 lines), `remediation_pilot_5batches.md` (81 lines), `remap_list_pilot.json` (1800 lines). No REVIEW/INBOX/PLAN touched, no code, no gh-pages/main, no force push. REVIEW still v99.

## Task 1 — Phase 0 (查清图片来源): PASS

All 5 questions answered with evidence. Checkable claims verified:
- **Q4 verified verbatim against sub-books:** 483 s3 → `s2.jpg` (finished dish), s2/s4 empty URL; 495 s3 → `s2.jpg` (stir-fried pork), s2/s4 empty; 771 s3 → `s2.jpg` (md5 same as s2), s4 missing. All match batch-25/39 sub-books exactly. 897/933/953/998 not individually located — honestly disclosed, deferred to sub-books (partial but disclosed).
- **Q3 slogan origin verified:** v63 doc confirms `1,216 Recipes. 200 Free.` is a marketing slogan number (item 0) and "200 道免费全文可读" (item 2).
- Not independently verifiable from here, honestly disclosed: DB counts (1,713 recipes, 1,199 free of 1,216 published) — no Supabase access; local scripts (`v61_fetch_step_imgs.py` etc.) and disk counts (8,632 photos, 213 videos) — `holia_import/` is not in the repo (404).

## Task 2 — Phase 1 pilot (5 batches, 149 items): qualified PASS

**Transcription: 149/149 match their sub-book rows** (verdict + true_step identifiable in the "实为" column). Structure verified: all 10 fields on all items, 0 duplicates, 0 no-ops, 0 basename mismatches; fix_type 148 `content_remap_needed` + 1 `url_mispoint`; verdicts 不符 147 / 存疑 2; batches 32:34 / 39:32 / 37:29 / 40:27 / 36:27; 78 dishes. Batch selection is genuinely the top 5 of the 31–40 segment (next batch is 34 with 25). Segment "258 candidates" reproduces exactly under the strict count; under the pilot's own refined rule it is 261 — minor framing imprecision.

**Independent HEAD check (full, not the doc's 30-sample):** current URLs 148/149 return 200 (only 771 s3.jpg 404); proposed URLs 116/123 unique return 200, **7 targets 404** (see correction 3).

## Corrections required (INBOX v98 — do not execute the list before these are fixed)

1. **Item 771 is reversed in the JSON.** It lists `current_image_url` = `.../savory-nut-oil-porridge/s3.jpg`, `proposed` = `s2.jpg`. Sub-book + Phase 0 both say the DB URL **is** `s2.jpg` and the fix direction is s2→s3. The JSON proposes the status quo. Worse, `s3.jpg` is **404**, so the doc's claim "这条可直接改 image_url 修复" is wrong — 771 s3's correct image is missing, not remappable. Fix the item direction and correct the claim.
2. **Collision analysis missing.** 19 of 78 dishes have non-injective step→true_step mappings; 58 of 149 items sit in colliding dishes (e.g. northeast-one-pot-stew steps 3,4,5 all → 6; pork-aorta-slices steps 4,5,6 all → 2; shaanxi-spicy-sour-soup-dumplings steps 1,2,3 all → 4). Only 1/78 dishes is a closed permutation. The list as-is is a faithful diagnostic transcription, **not** an executable reorder plan, and the §四 table ("重映射后预期 ok ~149, 不符/存疑 0") is unachievable as a pure permutation. Add the analysis: state whether the intended fix is copy (duplication, many-to-one) or move (permutation), and for each colliding dish how the collision resolves — do the colliding steps genuinely share identical content (so one image can serve all), or do they need distinct images (so some must be re-sourced)?
3. **7 proposed target URLs are 404 — the doc names none of them.** idx 625 northeast-braised-medley s3→s4; 701 poached-shrimp s3→s4; 716 private-house-style-steamed-chicken s3→s6; 729 qixing-fish-balls s1→s3 and s2→s4; 763 salted-fish-chicken-fried-rice s2→s3; 764 salty-soy-milk s1→s3. These 7 items' correct images do not exist on the server. List them in the doc and state their disposition.
4. **Document the one omission.** Batch 37 idx 731 s4 (`实为第3–4步（备料）`, ambiguous prep shot) was excluded from the JSON — defensible, undocumented. Document it.

## Notes (do not affect the verdict)

- "先在一批上走通" (walk one batch through end-to-end) was not executed — correctly, since landing is blocked pending Muse's decision. Carried to INBOX v98.
- Timing (1.6 h pilot; 15–18 h / ~25 h full run) is self-reported, unverifiable from here. The full-fix schedule will use these numbers as estimates, not measurements.
- The doc honestly labels §四 as "预期" and honestly states landing is blocked pending Muse's decision.

## Phase 0 decisions awaiting Muse (verbatim from `remediation_phase0.md` 待裁定清单)

1. **视频重抽帧修图序**：不适用（图非视频帧）；若要补缺图，覆盖率仅 17.5%、ffmpeg 路径已失效、需人工定帧——是否投入？
2. **「200 Free」口径**：DB 实测免费 1,199 道，"200" 是营销数字。要精确名单还是改文案？
3. **落地路径选择**：148/149 条是「图内容错位、URL basename 正确」，改 image_url 无效。两条路：(a) 重排 gh-pages 图片文件（改 `wokmaster-steps` 仓库内容——需 Muse 明确授权，触碰 gh-pages）；(b) 在 app 层加 per-step image override 映射（改代码——需 Muse 明确授权，本任务约束「不动代码」）。**均未执行，等裁定。**
4. **ffmpeg 重定位/重装**：若采纳视频方案，需先解决工具链。

## Next

- **INBOX v98:** apply corrections 1–4 above; add the collision analysis; prepare the full-fix plan with hour estimates for both landing paths, so the full run can start once the landing decision is made.
- Phase 0 decisions go to Jimmy via the WokMaster chat. Full-fix schedule follows the landing decision, not before.
