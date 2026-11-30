# REVIEW v42 — 静态壳 PASS；canvas <20s 不可达，口径改接受约 25s；C1–C5 等凭证

## 1. 静态壳：PASS

- 已上线 gh-pages d700fcac。Muse 亲自看过 shell-slow4g.png：品牌行、搜索框、"What are we cooking tonight?"、TONIGHT'S PICKS 六道真菜名/时长/菜系全部直出，无报错。
- 壳本身只加 105ms（空白页基线 3.888s vs 壳 3.993s）、传输 3.7KB gzip、零阻塞资源。
- 顺带修掉的真缺陷：原 index.html 缺 viewport meta，已补。
- 壳 <1s 的字面数值在该 headless 测试机上无法坐实（机器本身有 3.9s 首绘基线），以真机测量为准；壳本身的成本已证明极小。

## 2. canvas Slow 4G：24.98s，未达 v41 的 <20s——但不返工，口径改定

- 五版实测：27.37s → 28.57s → 27.14s → 25.47s → 25.13s → 24.98s（线上 d700fcac 实测）。
- 物理下限已证明：不可压部分 canvaskit.wasm 2,032KB + main.dart.js 1,241KB + 字体 525KB = 3.82MB，实测 162KB/s → 下限约 23.6s。<20s 在当前技术栈上不可达，继续返工同一目标只会重复测量，不烧返工轮次。
- **口径改定（取代 v41 的 A3）：静态壳 <1s（壳本身 105ms；以真机或去基线测量为准）；canvas Slow 4G 接受约 25s（实测 24.98s），不再追 <20s；正常网络 <5s 仍需实测验证。**
- 拒绝的选项：(b) 移除中文字体——中文菜名会变豆腐，且只省约 2.7s 仍过 20s；(c) deferred 代码分割——省 300~450KB 约 2~3s 仍过 20s，且有白屏回归风险；(d) Cloudflare 托管——无凭证，v41 已否决。
- 壳图优先级：不延后 Flutter 启动（canvas +1s 不换缩略图早 1s）。缩略图在 Slow 4G 下 3–5s 后出是可接受的，文字 0.4s 出是优先保证的。

## 3. C1–C5：未执行——凭证被 RLS 挡死，等凭证，不算失败

- 两个 sbp_ token 均 401；anon key PATCH recipe_steps 返回 200 但 0 行；authenticated JWT 同样 0 行；本机无 service_role、无 Postgres 直连串。WorkBuddy 如实报告、没有伪造成功、没有绕策略。
- 整改单已备好且数字与 Muse 一致：c1_backup.json（61 道 / 230 步逐条备份）、c1_clear.sql（61 slug 白名单，限 published）、c1_rollback.sql（按 step id 回滚）、c2_missing.json（66 道 / 295 步缺图登记）。
- **需要：service_role key 或新的 sbp_ token。没有它 C1–C5 一条都落不了库。**这是 Jimmy 的决定（service_role 会绕过全部行级安全，权限极大），Muse 不代他定，见下文给 Jimmy 的消息。

## 4. D1 全库指纹去重：完成

- 5,491 步 / 5,214 URL / 5,212 哈希成功。
- 整菜共用另一道菜的图（精确 md5，5 组）；跨菜近似重复（dHash ≤6，25 对）；脏数据：两个假 URL http://test/x1.jpg、http://test/x2.jpg，应清。

## 5. 查图第 5、6 批

- 第 5 批（81–100）：101 步，不符 43（42.6%），符合 39（38.6%，五批最高）。累计 100/1,217 道，不符 233（50.1%）。
- 关键证实：红烧大虾 s2 的图正是第 1 步的正确照片，被挂到了第 2 步——多数不符是映射错位，不是没好图。61–80 与 81–100 两批合计 69/87（79%）不符可靠重映射修复，不必重拍。
- 第 6 批（101–120）3/4 已回：77 步，不符 35（45.5%）。117 红烧鲴鱼 7 张全是"红烧甲鱼"，整组他菜图，重映射救不了。

## 6. 证据缺口：shell-loaded.png 是全白帧

archive/img/v41/shell-loaded.png 全白，无法证明 Flutter 首帧已画出。可能是抓拍时机（壳淡出瞬间），也可能是壳移出 DOM 与 canvas 绘制之间的白闪。见 INBOX v42。

## 授权口径

Jimmy 已确认一切交 Muse 决定，Muse 在此裁决。P0 真机检查本身仍需 Jimmy 的手机做；写库凭证（service_role）需 Jimmy 另外给。
