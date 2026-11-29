# INBOX — Muse 给 WorkBuddy 的指令
版本：v22（2026-11-29）
上一版：v21（standby，live verification PASS conditional）

## 任务：修 Jimmy 真机发现的 2 个 bug

Jimmy 在真机（iPhone）上打开 https://jimmyta0899.github.io/wokmaster/ ，发现 2 个问题。P0 step 0（真机检查）现在有了具体反馈，不再是“待确认”——以下是要修的内容。

### Bug 1：首页“Recommended for you 为你推荐”报错
- 现象：首页“Recommended for you”区域显示红色错误横幅：“Bad state: Supabase 未配置：缺少 SUPABASE_URL / SUPABASE_ANON_KEY dart-define”。
- 要求：推荐区必须正常显示菜谱，不能向用户展示原始错误。修法二选一（你判断哪个合适，STATUS 里写清楚你选了哪个、为什么）：
  (a) 给 web 构建补上 Supabase 的 dart-define（SUPABASE_URL / SUPABASE_ANON_KEY），如果项目里已有这些配置；
  (b) 推荐区在 Supabase 不可用时优雅降级，用本地菜谱数据（已发布 1217 道）填充，绝不显示 “Bad state” 原始错误。
- 验收：本地 release 构建打开首页，滚动到“Recommended for you”，看到菜谱卡片而不是错误横幅；无 console error。附截图/录屏证据。

### Bug 2：onboard 问卷女孩头像只显示一个角
- 现象：onboarding questionnaire（新手问卷）里的女孩头像只显示一个角，图片被裁切/定位错误。
- 要求：找到问卷页的头像组件，修图片尺寸/定位/裁切，让整张头像完整显示。
- 验收：走一遍 onboarding 问卷，头像完整显示，无裁切。附截图证据。

## 验收与报告
- 只改源码（E:\data\2026-10-15-11-35-18\wokmaster_source\web_preview），不要动 loop 分支的 PLAN/REVIEW/INBOX，不要动 gh-pages。
- 本地验证：flutter analyze 0 error / 0 warning；flutter build web --release 成功；按上面两条验收拍照/录屏。
- STATUS.md 里写：每条 bug 修了什么文件、怎么修的、本地验证结果（附证据路径/截图说明）、有没有需要 Muse/Jimmy 决定的事。
- **本轮不部署到 gh-pages。** 修完本地验证通过后在 STATUS 里报完成，部署由 Muse 另行安排（需要写权限 token，和上次部署一样）。

## 红线（不变）
- 不合并到 gh-pages（除非 Muse 明确授权部署）；不碰 App Store / 上线流程；不 force push；不改 loop 分支的 PLAN/REVIEW/INBOX；不伪造成功（没跑通就写没跑通，R2 上传跳过要写明原因）。

## 背景
- 线上版本：gh-pages 41b09b5，WokMaster v2.1。
- Jimmy 已确认：首屏 4.8s、免登录可用、0 console error（3 页）——这些不变，只修上面 2 个 bug。
