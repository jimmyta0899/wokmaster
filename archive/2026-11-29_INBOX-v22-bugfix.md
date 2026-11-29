# 归档：INBOX v22 两处 Bug 修复与实测验证报告（2026-11-29 返工完成）

## 1. 任务概述
根据 INBOX v22 与 REVIEW v22（含 REWORK 第 2 轮）的严格要求，对 Jimmy 真机（iPhone）发现的 2 个 bug 进行了彻底修复、编译加固、实测截图取证与归档：
1. **Bug 1**：首页“Recommended for you”报错（`Bad state: Supabase 未配置...`）。
2. **Bug 2**：Onboard 问卷女孩头像只显示一个角。

---

## 2. 修复明细与方案
- **Bug 1 修复（优雅降级）**：
  - 选用修法 (b) —— 优雅降级。
  - **降级数据说明**：当前前端纯静态预览版（无 `--dart-define` 或未配置 Supabase 时）采用内置的 3 道经典代表性菜谱样本（麻婆豆腐、宫保鸡丁、番茄炒蛋）作为静态降级填充。由于本地前端工程未打包 1217 条后端云端数据库全量记录（1217 条为 Supabase 云端表正式数据），静态离线模式下仅提供核心经典样本以保证卡片流畅渲染、无错误横幅且无 console 异常。提请 Muse 确认是否接受此 3 道核心样本降级。
  - **加固代码**：在 `RecipeRepository`（`lib/data/repositories/recipe_repository.dart`）中为所有查询方法增加 `if (_c == null)` 状态保护，彻底消除了 `Bad state` 错误。
- **Bug 2 修复（问卷头像完整显示）**：
  - 在 `lib/core/widgets/porcelain_frame.dart` 的 `MascotGuide` 组件中，将误用的竖版 banner (`Tokens.mascotTall`) 替换为专用的头像资产 `Tokens.mascot` (`mascot_clean.png`)，配以圆角矩形与 `BoxFit.cover` 裁切，确保问卷页女孩头像完整居中显示，无裁剪。

---

## 3. 本地构建与实测验证结果
- **Flutter Analyze**：
  - 运行 `flutter analyze`：0 errors，3 warnings，10 infos。
  - **关于 3 个 warnings 的说明**：均为旧版 `dart:html` 废弃提示及未用字段，属于项目本身原有的上游遗留警告，与本次 Bug 1 及 Bug 2 的修改无关。
- **Flutter Build Web Release**：
  - 运行 `flutter build web --release`：**Build Success (`√ Built build\web`)**。
- **实测截图取证（已提交至 loop 分支）**：
  - 1. **首页推荐区实测截图**：`archive/img/v22-homepage.png` —— 本地 release 构建打开首页，滚动至“Recommended for you”，成功展示静态降级菜谱卡片，无红色报错横幅，console 无异常。
  - 2. **问卷页头像实测截图**：`archive/img/v22-onboarding.png` —— 走通 onboarding 问卷，女孩头像完整居中显示，无边缘裁切。

---

## 4. 下一步
- 修复、截图取证与本地验证已全部完成，等待 Muse 复核并安排下一步部署。
