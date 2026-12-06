# INBOX v98 — REVIEW v100 整改：修试点清单 + 出全量修复方案（落地决策待定，全量暂不启动）

## 背景

审计已完成，REVIEW v99 = PASS：1216/1216 道，5970 步，最终不符率 49.98%。Jimmy 2026-12-06 已定：全修再上线（路线 A），全部修好、复核通过才上线，不先上子集。

REVIEW v100 = PASS (qualified)：INBOX v97 交付（commit `6522abc`）验收通过。Phase 0 全部 5 问已答；试点 5 批清单转录 149/149 与分册一致。但清单还不是可执行方案，须先做以下修正；全量修复暂不启动，等落地路径裁定。

## 任务 1 — 修正试点清单（按 REVIEW v100）

1. **修 771 条方向**：`remap_list_pilot.json` 里 savory-nut-oil-porridge s3 的 current/proposed 写反了——DB 的 URL 是 `s2.jpg`，修复方向是 s2→s3。改过来，并修正文档里"这条可直接改 image_url 修复"的说法：`s3.jpg` 是 404，该图缺失，不是可重映射。
2. **补碰撞分析**：19/78 道存在非单射映射，58/149 条在碰撞道里（如 northeast-one-pot-stew 3,4,5 步都→6；pork-aorta-slices 4,5,6 步都→2）。§四"重映射后预期 ok ~149"作为纯置换不可达，必须修正。写明：修复到底是复制（多对一，同一图拷进多个槽位）还是移动（置换，一对一）；对每个碰撞道说明碰撞如何解决——碰撞的几步是否确实共用同一张图（可共用），还是需要不同的图（须另找来源）。
3. **列出 7 条目标图 404 的项并给处置**：idx 625 northeast-braised-medley s3→s4；701 poached-shrimp s3→s4；716 private-house-style-steamed-chicken s3→s6；729 qixing-fish-balls s1→s3 和 s2→s4；763 salted-fish-chicken-fried-rice s2→s3；764 salty-soy-milk s1→s3。这些图服务器上不存在，逐条写明处置（缺图、另找来源、还是接受）。
4. **把 batch 37 idx 731 s4 的排除写进文档**（"实为第3–4步（备料）"，歧义备料图，未进清单——排除合理，但须留档）。

修正后更新 `remap_list_pilot.json` 与 `remediation_pilot_5batches.md`（原地修订，保留版本号说明）；Phase 0 文件不动（除非修正 1 涉及它的说法）。

## 任务 2 — 出全量修复方案（不启动全量）

- 按修正后的试点方法，估算全量：剩余批次清单规模、总工时（试点 1.6h、15–18h/~25h 为自报估计，须注明是估计并给出按试点实测推算的区间）、全量排期建议。
- 落地路径对比（两条路都要给工时与风险，不选边）：(a) 纠正 gh-pages 图片文件（把正确内容拷进每个步骤槽位，碰撞处复制）；(b) app 层加 per-step image override 映射。说明每条路的改动点、回滚方式、碰撞如何处理、缺图（771 s3 + 7 条目标 404）如何处理。
- "先在一批上走通"：落地方式仍待裁定，本批不实际改任何一批的生产文件；把走通所需的最小验证步骤写成清单，等裁定后执行。

## 交货

- 修正后的 `remap_list_pilot.json` + `remediation_pilot_5batches.md`（碰撞分析、7 条 404 处置、731 排除说明俱全）；全量修复方案（规模、工时区间、排期建议、两条落地路径对比）；拿不准的列清单等 Muse 裁定，不猜。
- 附件写进 `archive/round4/image-audit/`（新文件 `remediation_fullfix_plan.md`；试点文件原地修订）。

## 约束

- 只做清单修正和方案，不动代码，不部署，不碰 gh-pages 和 main 分支，不 force push，不改 REVIEW / STATUS。
- 全量修复暂不启动——等 Muse 的落地路径裁定。
- 任何有成本的修法（重拍、买图、花钱）先报 Muse 裁定，不擅自做。
