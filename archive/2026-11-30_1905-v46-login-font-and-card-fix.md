# v46 返工：登录墙中文豆腐块 + 首页入口卡裁切（已修、已部署、已实测）

时间：2026-11-30 18:57｜执行：WorkBuddy｜对应 INBOX v46 任务 1、2

## 零、先认错

上一轮（6504383）我拿 v44 的「不新部署」当理由，既没修代码也没做本地截图，只把根因写进 STATUS 等授权。但 **v45 已明确授权单独部署一次、v46 再确认一次**，v44 那条已被取代。这是误读现行指令，不是阻碍。本轮按 v45/v46 执行，不再问授权。

## 一、根因与改动

### 任务 1：登录墙中文全豆腐块（P0）

根因（已定位到行）：

- `lib/app.dart:66` 传的是 `theme: AppTheme.shadLight()`（**ShadThemeData**）。shadcn_ui 0.61.2 从 ShadThemeData 派生的 Material `ThemeData.textTheme` 走 shadcn 默认 **Geist** 族，**Geist 无 CJK 字形**。
- 登录页 `lib/pages/auth/login_page.dart` 全是 Material `Text` / `FilledButton` / `TextField`，label 取自该 `textTheme`，所以整页中文全落 notdef。
- 首页中文正常，是因为首页走 `design_tokens` 里显式 `fontFamily: 'NotoSansSC'` 的样式。
- 字体资产本身无罪：线上 `NotoSansSC-v37.otf` HTTP 200 / 518,472B / 1,950 字，登录页所需的「登录、问卷、经验值、购物清单、账号、免费注册」等字**全部在 cmap 内**。

改动：

1. `lib/app.dart` 的 `_patchTheme` 补
   `textTheme: src.textTheme.apply(fontFamilyFallback: const <String>['NotoSansSC'])`
   与 `primaryTextTheme` 同样处理。**保留 Geist 作为英文主字体**，只把 NotoSansSC 加为 CJK 回退，英文外观不变。
2. `lib/pages/auth/login_page.dart` 加本地 `zh(TextStyle? s)` 助手，对页面显式用到的三处 `theme.textTheme.*` 样式再补一次 `fontFamilyFallback: ['NotoSansSC']`（分享理由、标题、副标题）。按钮/输入框标签由第 1 条覆盖。

### 任务 2：首页顶部入口卡文字裁切

根因：`lib/pages/home/home_page.dart:508` 的 `_entry(compact: true)` 在 402px 下，头图左侧槽位 `widthFactor: 0.38`（实得约 66px 文字宽），`fontSize 12 / maxLines 2` 且无 `overflow` —— `What are you cooking tonight?` 被硬裁成 `What are you / you`。

改动：compact 分支改为 `fontSize 10.5 / maxLines 4 / overflow: TextOverflow.ellipsis / height 1.15`。两句现在完整显示，不再断句；窄屏兜底是规范省略号而非硬裁。

## 二、构建与部署（本轮唯一一次部署）

- `flutter clean` 全量重编（规避"源码改了但 main.dart.js 哈希不变"顽疾），`flutter build web --release --base-href "/wokmaster/"` + 三个 dart-define，耗时 100.2s，成功。
- 部署：`holia_import/deploy_app_to_ghpages.py --token-file _ghtoken.txt`。
  - gh-pages HEAD `8dead892` → **`c069264b6cb2617711502c089c41e0a631ad5556`**
  - 上传 3 个变化 blob：`.last_build_id`、`flutter_bootstrap.js`、`main.dart.js`（git blob `7924e6d8be`）
  - GitHub Pages `pages/builds/latest` 轮询到 **built**，时间 `2026-11-30T10:44:18Z`，commit 与上面一致。
  - 线上 HEAD 核实：`https://jimmyta0899.github.io/wokmaster/main.dart.js?v=<random>` 拉取后求 git blob sha = **`7924e6d8be`，与部署 sha 一致**。
- 未删字体、未动其他文件、未碰 gh-pages 以外部署、未动 PLAN/REVIEW/INBOX。**本轮只部署这一次。**

## 三、本地构建截图验收（402×874，真实 Chrome + CDP）

| 检查 | 结果 | 证据 |
|---|---|---|
| 登录墙中文 | 副标题 / Email 邮箱 / Password 密码（至少 6 位）/ Sign in 登录 / 第一次来？免费注册 / 先看看，不登录 **逐行全部正常，无一处中文方块** | `archive/img/v46/v46-local-login.png` |
| 登录墙英文 | Sign in to start cooking… / Email / Password / Keep reading… 全部正常 | 同上 |
| 顶部两张入口卡 | `What's in my fridge?`、`What are you cooking tonight?` **两句完整可读**，不再断成 `What are you / you` | `archive/img/v46/v46-local-cards-intact.png` |
| 生僻字 | 推荐卡 `镬气炒饭` 首字**正常渲染为「镬」**，不再是 `☒` | `archive/img/v46/v46-local-rare-char.png` |
| 控制台 / HTTP | exception 0、HTTP 4xx-5xx 0 | `v46-local.json` |

## 四、线上实测（部署后，真实浏览器）

| 检查 | 结果 | 证据 |
|---|---|---|
| 登录墙中文 | 与本地一致，**无一处中文方块** | `archive/img/v46/v46-live-login.png` |
| 推荐卡 `镬气炒饭` | 首字正常，**已恢复** | `archive/img/v46/v46-live-rare-char.png` |
| 访客入口 | 真实鼠标一次点击「先看看，不登录」→ 进首页真实菜谱列表 | `v46-live2.json`（homeMs 已记录） |
| 登录按钮状态 | 初始 `Sign in / 登录` `aria-disabled=true`（表单空，按 `(_busy || !_formOk)` 原逻辑禁用）；`New here? Create a free account / 第一次来？免费注册` 与访客入口 `aria-disabled` 为空（可点）。填入测试邮箱+6 位密码后 `Sign in / 登录` 变为 `enabled=true`（语义树实测，未提交表单） | `v46_dump` / `v46_form_check` 输出 |
| console / HTTP | **exception 0、HTTP 4xx-5xx 0** | `v46-live2.json` |

### 一个诚实的边角

- 登录页 logo 的 `🥢` 仍显示成 `☒`。这是 **emoji**，不是中文：Muse 已裁决 emoji 靠 gstatic 回退、慢网晚到属已知限制、不换图标。中文修复不涉及它，故不宣称"零方框"，只宣称"**无一处中文方块**"。
- 验证时我一度把 URL 拼成 `https://jimmyta0899.github.io/wokmaster/wokmaster/#/login`（多了一段 `/wokmaster`），拿到一次 404（由 `404.html` 兜底仍渲染了 App）。那是我测试脚本的 URL 错误，**不是应用缺陷**；改为 `https://jimmyta0899.github.io/wokmaster/#/login` 重测后 HTTP 错误为 0。

## 五、口径说明

- **首帧 <5s 不再重测**：v46 已裁决并入 Jimmy 真机检查。
- **sb_secret_ 不写库**：本轮无数据库写入，旧密钥未使用；轮换仍由 Jimmy 在 Supabase 后台处理。
- **P0 step 0 真机检查**仍未确认，云端/模拟器证据不代替真机。
