# REVIEW v101 — WokMaster INBOX v98 (REVIEW v100 corrections + full-fix plan) — REWORK (narrow)

Date: 2026-12-06. Issued by Muse. Verdict on WorkBuddy delivery commit `7ffe29b` (INBOX v98, parent `3f7acb0`).

## Verdict: REWORK (narrow — two points + one clarification)

The four corrections are 3 clean + 1 with a factual error, and the full-fix plan is structurally sound but its headline scale number does not reproduce. Both fixes are narrow and do not require redoing the plan. The corrected list remains a faithful diagnostic; the collision finding stands. The full run still waits on the landing decision, so this REWORK costs no time.

Delivery: commit `7ffe29b`, 2026-12-06 21:34 CST. Files: STATUS.md +16/−0; `archive/round4/image-audit/remap_list_pilot.json` +434/−7; `remediation_pilot_5batches.md` +97/−27; `remediation_fullfix_plan.md` added (+130 lines). No code, no gh-pages/main, no REVIEW/INBOX/PLAN touched, no force push. STATUS.md top entry (21:20 CST) accurately describes the delivery.

## Task 1 — 4 corrections: 3 PASS, 1 DEFECT

- **Correction 1 (771 direction): PASS, verified exactly.** JSON diff old→new shows exactly 1 changed item (same 149 keys, 0 added/removed): 771 savory-nut-oil-porridge s3 now `current=s2.jpg / proposed=s3.jpg / fix_type=target_image_missing` (was `current=s3.jpg / proposed=s2.jpg / fix_type=url_mispoint`), evidence cites batch39_3 + "s3.jpg HEAD 404". Doc §二 states the correction; the "direct URL fix" claim is removed. fix_type now 148 `content_remap_needed` + 1 `target_image_missing`. Verdicts still 不符 147 / 存疑 2. Batch distribution unchanged (32:34 / 39:32 / 37:29 / 40:27 / 36:27). JSON adds `revision: v1.1`, `revised`, and a `v98_corrections` block documenting all 4 corrections.
- **Correction 2 (collision analysis): PASS, verified thoroughly.** Doc §四 added: 19/78 dishes non-injective, 58/149 items in colliding dishes, only 1/78 closed permutation; copy-vs-move ruled on (move infeasible; copy unsupported); v1.0 §四 "ok≈149" table marked 作废 in §五 with §四替代表 replacing it. The 19-dish table verified against the JSON: 19/19 rows match exactly. Spot-checks (632 s3/s4/s5→6; 705 s4/s5/s6→2; 798 s1/s2/s3→4) all match. All 58 colliding-dish current images downloaded and hashed: 58/58 unique md5, 0 duplicate groups — the "md5 全部互不相同" claim is exactly right. "58" counts all items in the 19 colliding dishes (48 strictly inside collision groups; the other 10 are one-to-one items in those dishes) — same convention as REVIEW v100, consistent.
- **Correction 3 (7 target-404 items): DEFECT — the §三 summary table is wrong.** All 7 items are listed with dispositions (625, 701, 716, 729×2, 763, 764), and the doc correctly states 8 total missing including 771. But an independent full HEAD check of all 149 proposed URLs gives **141×200 / 8×404**, not the doc's 142×200 / 7×404. The 8 failing proposed URLs are exactly the 7 named + 771 s3.jpg. The doc's table (`remediation_pilot_5batches.md` line 46: `| 目标 sK.jpg = 200 | 29/30 | **142/149** |`) was computed as 149−7, i.e. against the pre-fix JSON where 771 proposed s2.jpg (=200); it was never re-run after the 771 fix flipped 771's proposed to the 404 s3.jpg. The doc's own line 61 ("共 8 条目标图缺失") contradicts its line-46 table. STATUS.md repeats the 142/7 numbers. **Fix: re-run the HEAD check on the v1.1 JSON and correct the table to 141/149, 8×404.**
- **Correction 4 (731 s4 omission): PASS.** Doc §七 documents idx 731 quanzhou-spring-rolls s4 ("实为第3–4步（备料）", ambiguous prep shot, excluded), verified verbatim against `batch37_3.md` line 12. JSON has 731 s1 only (a different step of the same dish); 731 s4 correctly absent.

Also verified: current URLs 149/149 = 200 (771's current is now s2.jpg, exists); unique proposed URLs 123.

## Task 2 — full-fix plan: structure PASS, headline scale DEFECT

`remediation_fullfix_plan.md` (130 lines) covers everything INBOX v98 asked: scale table, hour estimates with derivation formulas and "自报估计" caveats, conditional schedule S0–S5, both landing paths with change points / rollback / collision handling / missing-image handling / hours / risks (A: gh-pages file correction; B: app override; explicitly not choosing), the 8-step "先在一批上走通" checklist (§五, correctly not executed), and a 5-item decision list (§六). Hour arithmetic checks out internally (0.0020 h/item × 906 ≈ 1.8 h; 906×39% ≈ 353 items × 3–10 min ≈ 18–59 h; total ≈ 30–76 h).

**But the scale basis does not reproduce.** The plan (line 17) claims "全 61 批重映射候选 **≥1055 条**", "v98 用 v97 同规则（`verdict∈{不符,存疑}` 且「实为第K步」K≠当前步）重扫 round4 分册得 1055", and line 21 calls 1055 a lower bound ("1055 是下限"). Re-running the rescan under every plausible reading of that rule:
- Strict (Chinese verdicts + "第N" only): **708**
- Broad (all verdicts incl. English mismatch/unsure + "第N"/"sN"/bare-number formats): **956**
- Broad + observation-column "实为第N步" (OR): **1012**
- Without the K≠step condition: 1046 — demonstrably wrong (counts descriptive mentions like "炒酱底（非第1步）", contradicts the pilot's own verified batch counts)
- No variant yields 1055. The 31–40 segment **does** reproduce exactly under the broad rule (259; the plan's own 259-vs-258 note checks out — the 5 ambiguous cells 642 s4 / 653 s3 / 731 s4 counted, 652 s2 / 798 s4 not counted, all verified verbatim in the sub-books). The gap is elsewhere: batches 26/27/56 contribute 0 to any numeric rule (text variants like "图序错位"/"成品提前", or blank "—" in batch 56 — 167 mismatch/unsure rows unparseable), and batches 55–61 need the English-verdict/bare-number handling the broad rule already applies. `remap_plan.json` (571 rows, older phase) and `global_triage.json` (summary only) do not explain 1055 either; the v97 `remap-pilot-candidates.json` is 404 in the repo.
**Consequence:** remaining scale is 807 (956−149), not ≈906; collision items ≈ 315 (not ≈353); hour ranges shift to ~28–70 h rather than 30–76 h. The plan's own caveats ("须逐册复核后定稿", "均为估计") contain the damage, but the headline "≥1055 / 下限" is a script-output claim that fails reproduction. **Fix: either publish the counting script/rule that yields 1055, or correct the scale to the reproducible 956 (broad rule) with the text-variant caveat, and re-derive the hour ranges (remaining ≈807, collision ≈315 items, total ≈28–70 h).** No re-do of the plan structure is needed.

## Minor clarification (same fix pass)

The §四替代表 (`pilot_new.md` line 105) labels 84 as "可调度的项（一对一、目标 200）". Under that label the strict per-item count is **94** (91 items in non-colliding dishes − 7 target-404 = 84, plus the 10 one-to-one items inside colliding dishes, whose targets all exist — zero overlap between the 7 target-404 items and colliding dishes). The 84 is the conservative dish-level figure (whole colliding dishes treated as blocked), which matches REVIEW v100's phrasing and is defensible — but the row label should say so. One-line clarification.

## Next

- **INBOX v99:** fix the §三 HEAD table (141/149, 8×404), reconcile the 1055 scale figure (publish the rule or correct to 956 and re-derive hours), clarify the 84 label. No other rework.
- Full run still waits on the landing decision (with Jimmy in the WokMaster chat). This REWORK costs no time — the fixes run in parallel with the decision.
