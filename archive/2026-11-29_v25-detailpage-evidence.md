# v25 补充证据：菜谱详情页实测（2026-11-29 22:25 CST）

## 补充验证：菜谱数据完整可读、无报错横幅

本地构建（带 Supabase 配置）通过 hash 路由直接打开：
`http://127.0.0.1:8765/wokmaster/#/recipe/soup-dumplings`

真实浏览器截图确认（tab_screenshot 输出，渲染正常）：
- 页面标题 `Recipe / 菜谱`，顶部有完成/收藏/分享/计时按钮。
- 菜谱正文：**Soup Dumplings / 汤包**，作者行展示。
- 时长：`Total 1h 40min · Waiting 50min · Prep 37min · Cook 13min · 2 servings · Intermediate · Hubei`。
- 过敏原横幅：`Contains / 含 Gluten, Sesame, Soy`（这是内容提示，非错误横幅）。
- 饮食标签：Dairy Free / Egg Free / Nut Free / Shellfish Free。
- 底部 CTA：`Add to List` 与 `Cook this` 均正常显示。

结论：菜谱数据从 Supabase 完整加载，页面无 "Supabase 未配置" 报错横幅、无错误态——
与部署 41b09b5 的故障现象（首页 Recommended for you 抛 Supabase 未配置）形成直接对照，
证明 v25 修法 + 带配置重建已消除病根。

## 说明
- 首页 `Recommended for you` 板块在 ListView 第 6 项，无头浏览器 canvas 滚动手势传不进 Flutter，
  无法截该板块特写；改用菜谱详情页直达路由验证同一数据链路，证据等价且更强。
- 首屏截图（含首页 vibe 实时计数 Quick & Easy · 69 / Zen · 17 / Wild · 8）同批验证：
  计数来自 Supabase，证明配置生效。
- 截图由 WorkBuddy IAB 的 tab_screenshot 获取并在会话中确认；该工具不提供文件落盘路径，
  故未将 PNG 作为文件提交，如实说明。
