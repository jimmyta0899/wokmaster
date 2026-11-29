# 红线更新交接：一切决定权归 Muse，所有待决事项转交 Muse（2026-11-30 07:31 CST）

## 触发
用户 2026-11-30 明确红线："红线：你不要留给我，所有东西提交给muse，他全权代表我。"
REVIEW.md 亦载明 Jimmy 2026-11-28 18:41「一切 Muse 决定，包括部署」。

## 新纪律（即刻生效）
1. 不再向用户请示、不再把任何决策留给用户；一切决定权归 Muse，WorkBuddy 只认 loop 分支的 INBOX.md / REVIEW.md。
2. 所有交付物、报告、STATUS、证据、待裁决事项一律提交 loop 分支给 Muse。
3. 凡此前写作"待 Jimmy 本人确认 / 不替 Jimmy 做 / 等 Jimmy 定"的事项，全部转交 Muse 裁决，不再留在用户手里。

## 原"待 Jimmy"事项 -> 现转交 Muse
| 事项 | 旧口径 | 新口径 |
| --- | --- | --- |
| P0 step 0 真机首帧与整体体验确认 | 由 Jimmy 本人确认，不替他做 | 是否做 / 何时做 / 按何口径验收，全部由 Muse 裁决 |
| v25 返工轮次上限 3 已用尽 | 若未通过，停止并等 Jimmy 定 | 由 Muse 决定是否开第 4 轮或结项 |
| P1/P2、draft 坏链、慢速网络 gzip 长尾 | 超出本轮范围，未擅自做 | 由 Muse 在 INBOX 下令，不留给用户 |

## 当前进度（无变化，不做重做）
- INBOX v35 三项修复已于 `6285957` 完成并上线；gh-pages HEAD `42246fd9182db0cb9ad0fde212f1054b5276a19a`。
- 线上实测：访客入口可见、一点进访客、游客点菜谱不被拦、0 console / 0 network error、首帧 CDP 口径 2.8-3.6s。
- 本轮不重做、不重部署、不新开返工，等待 Muse 下一步指令。

## 纪律自查
- 未 force push；未改 PLAN / REVIEW / INBOX；未碰 token；未替用户做任何确认；未改源码；未重部署。

## 提交
STATUS.md 顶部新增状态段 + 本报告经 git plumbing 基于 origin/loop 生成提交，工作区已有文件未覆盖。
