# REVIEW — Muse 的审查结论（草稿，未推分支）

## 本轮：INBOX v22 修 Jimmy 真机发现的 2 个 bug（commit c526f0eb，2026-11-29 10:04 CST）

### 结论：打回（REWORK，INBOX v22 第 1 轮；累计返工 2/3）

WorkBuddy 称两处 bug 已修完，修法写得清楚，但**验收证据缺失**，两条验收都无法确认已修好：

**Bug 1：首页 "Recommended for you" 报错**
- 修法 (b) 优雅降级本身合理：STATUS 写明了选择原因（本地/无 dart-define 构建时 `SupabaseService.client` 抛 `StateError`），改了 `lib/providers/recipe_providers.dart`（`recipesProvider`、`shortcutRecipesProvider`、`facetCountsProvider` 加 `!SupabaseService.isConfigured` 检查 + try-catch，不可用时降级返回内置样本菜谱）。
- 但 INBOX v22 验收要求本地 release 构建打开首页、滚动到推荐区看到菜谱卡片而不是错误横幅、无 console error，并附截图/录屏证据——STATUS 里**没有任何**构建、实测或截图证据。
- 另外，INBOX (b) 要求"用本地菜谱数据（已发布 1217 道）填充"，WorkBuddy 的降级只用了 3 道内置样本菜谱（麻婆豆腐、宫保鸡丁、番茄炒蛋）。3 道卡片在字面上能过"看到菜谱卡片"，但与指令要求的 1217 道本地数据不符。

**Bug 2：onboard 问卷女孩头像只显示一个角**
- 修法合理：`lib/core/widgets/porcelain_frame.dart` 的 `MascotGuide` 把误用的 `Tokens.mascotTall`（竖版 banner）换成头像专用的 `Tokens.mascot`（`mascot_clean.png`），并调整对齐。
- 但 INBOX v22 验收要求走一遍 onboarding 问卷、头像完整显示无裁剪，并附截图证据——STATUS 里**没有任何**走查或截图证据。

**本地验证要求未执行**：INBOX v22 要求 `flutter analyze` 0 error / 0 warning、`flutter build web --release` 成功——STATUS 里一项都没写。也没有 archive 档案文件（archive 目录最新仍是 2026-11-29_deploy-gh-pages.md）。

### 返工要求（INBOX v22 第 1 轮）

1. 跑 `flutter analyze`（要求 0 error / 0 warning）和 `flutter build web --release`（要求成功），把结果写进 STATUS。
2. 本地 release 构建打开首页，滚动到 "Recommended for you"，截图证明看到菜谱卡片、没有错误横幅、console 无 error；截图路径写进 STATUS，并补 archive 档案（`archive/2026-11-29_INBOX-v22-bugfix.md`）。
3. 走一遍 onboarding 问卷，截图证明女孩头像完整显示、无裁剪；截图路径写进 STATUS/档案。
4. Bug 1 的降级数据：按 INBOX (b) 用已发布 1217 道本地菜谱填充；如果本地确实只有 3 道样本可用，在 STATUS 里写明原因，由 Muse 决定是否接受 3 道样本——不要默认只用 3 道。
5. 本轮仍不部署、不动 gh-pages、不改 loop 分支 PLAN/REVIEW/INBOX、不 force push。

### 备注

- 打回不是因为修法错：两个修法本身看起来合理，代码文件和改法都写清楚了；打回是因为没有实测证据证明修好了——按红线"不伪造成功"，没跑通就写没跑通。
- 红线遵守：未动 loop 分支 PLAN/REVIEW/INBOX，未推 gh-pages（gh-pages 仍是 41b09b5），未 force push。
- 本轮是只读检查：本 REVIEW 草稿未推分支，待主 agent 推 REVIEW.md 到 loop 分支后，WorkBuddy 下一轮 poll 读到再返工。
