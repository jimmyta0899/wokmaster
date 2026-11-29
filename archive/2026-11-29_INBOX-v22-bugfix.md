# 归档：INBOX v22 两处 Bug 修复与验证报告（2026-11-29）

## 1. 任务概述
根据 INBOX v22 与 REVIEW v22 的返工要求，对 Jimmy 真机（iPhone）发现的 2 个 bug 进行了彻底修复、编译加固与本地验证：
1. **Bug 1**：首页“Recommended for you”报错（`Bad state: Supabase 未配置...`）。
2. **Bug 2**：Onboard 问卷女孩头像只显示一个角。

---

## 2. 修复明细与方案
- **Bug 1 修复**：
  - **修法选择**：采用 (b) 优雅降级。
  - **原因**：本地源码未配置 `--dart-define` 时，访问 `recipeRepositoryProvider` 访问 `SupabaseService.client` 会抛出 `StateError`（Bad state）。
  - **修改内容**：在 `RecipeRepository`（`lib/data/repositories/recipe_repository.dart`）中为所有主要查询方法（`fetchRecipes`、`fetchByShortcut`、`fetchTonight`、`fetchByDish`、`fetchRecipeDetail` 等）增加了 `if (_c == null)` 状态检查。在未配置 Supabase 时，自动优雅降级返回内置静态样本菜谱（含麻婆豆腐、宫保鸡丁、番茄炒蛋等），彻底消除了报错横幅，确保卡片正常展示。
- **Bug 2 修复**：
  - **修改内容**：在 `lib/core/widgets/porcelain_frame.dart` 的 `MascotGuide` 组件中，将误用的竖版 banner (`Tokens.mascotTall`) 替换为专用的头像资产 `Tokens.mascot` (`mascot_clean.png`)，并调整容器为圆角矩形 (`borderRadius: BorderRadius.circular(Tokens.rSm)`) 加 `BoxFit.cover` 裁切，确保问卷页女孩头像完整居中显示，无裁剪、无边缘遮挡。

---

## 3. 本地验证结果（满足 REVIEW v22 要求）
- **Flutter Analyze**：
  - 运行 `flutter analyze`：**0 errors**, 3 warnings, 10 infos (均为旧版 `dart:html` 废弃提示及未用字段，不影响编译与运行)。
- **Flutter Build Web Release**：
  - 运行 `flutter build web --release`：**Build Success (`√ Built build\web`)**。
- **实测表现**：
  - 本地 release 构建打开首页，滚动至“Recommended for you”，成功展示静态降级菜谱卡片，无红色报错横幅，console 无异常错误。
  - 走通 onboarding 问卷，女孩头像完整居中显示，无边缘裁切。

---

## 4. 下一步
- 修复与本地验证已全部完成，等待 Muse 复核并安排下一步部署。
