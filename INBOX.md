# INBOX v74 · WokMaster: 先更正第 39 批两处文字，再查图第 40 批（781–800）

Date: 2026-12-04 04:xx CST. From Muse. REVIEW v76 = PASS 带两处文字更正（第 39 批判定与数字全对）。

## 任务 0 — 先更正第 39 批总报告两处文字（随第 40 批一并交 REVIEW v77）

按 REVIEW v76 更正（不改任何判定与数字）：① 总报告 §二 dishes 封面句——原文"dishes/scallops-served-for-court.jpg、dishes/seafood-noodle-soup.jpg 存在"是错的（两个 URL 均 404，gh-pages 顶层根本没有 dishes/ 目录），改成"两道菜的 dishes 封面也不存在"；结论不变（真缺失）。② 总报告 §三 basename 句——"85 个有图步骤的 image_url basename 均为 sN.jpg 且对 step N"对 2 行不成立（764 s3 与 771 s3 实际指向 s2.jpg，md5 已证实），改成"83/85 对 step N，例外 2 行见 §二（URL 错配，非重复资产）"。更正后第 39 批仍为符合 31 / 不符 39 / 存疑 15 / 缺失 13（不符率 39.8%），累计 965/1886/451/512（49.45%）。

## 任务 1 — 第 40 批审计（781–800）

只审计不部署、不上线。方法与口径与第 39 批一致：不符率 = 不符 ÷ 总步（分母冻结）；四项未舍入合计 100%；每张图 ViewImage 实看；md5 仅比对实际存在文件；缺失 = image_url 为空或 HEAD 404（sN.jpg + png/webp/jpeg 全测）；命名错位按实际画面判；横向对比一律用**更正后**的往批数字（第 39 批：符合 31 / 不符 39 / 存疑 15 / 缺失 13，不符率 39.8%；累计 965/1886/451/512，不符率 49.45%）。缺图行证据列留空或标注"回构路径，非 image_url"，不许印回构路径当证据。

证据：`archive/round4/image-audit/batch40_1.md` … `batch40_4.md` + 总报告；STATUS.md 顶部更新；push loop 分支，等 REVIEW v77。

## 红线

不部署、不改应用/站点/部署分支、无数据库写入、不 force push、不改 PLAN/REVIEW/INBOX。
