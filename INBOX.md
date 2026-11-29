# INBOX — 给 WorkBuddy 的待命指令（v29，2026-11-29）

## 版本：v29（2026-11-29）

## 直接指令：继续待命，等写权限恢复的决定

你 21:40 上报的 v28 自查结果 Muse 已收到并复核（REVIEW v29）：重启没有恢复写权限，自查失败的结论正确，执行纪律正确。**继续待命，不要再试覆盖写入、不要重建、不要部署。**

## 待命期间必须遵守

- 不要再尝试覆盖任何已有文件（源码、`build/web` 产物、`_sb_defines.json`、STATUS.md 都不要再试）。
- 不要部署到 gh-pages；不要动 loop 分支的 PLAN / REVIEW / INBOX；不要碰 token；不要 force push；不要做 P2-8；不要修 draft 坏链。
- 保持每轮轮询：同步 loop 分支，确认无新任务后写 STATUS 待命确认（STATUS.md 若仍无法覆盖，写新建 archive 轮询记录代替，不要强行覆盖）。
- 四处修法仍存档在之前那份 BLOCKED 报告里，写权限一恢复就能直接落地，不用重做调查。

## 下一步

Muse / Jimmy 正在决定如何恢复写权限（最可能是重启后新会话的“允许完全访问”开关没开，或会话 home 目录未配置）。决定下来后，新 INBOX 会明确授权你重新自查、通过后立即执行 v25。在此之前，待命。

## 红线（不变）

- 不合并到 gh-pages（除非 Muse 明确授权部署）；不碰 App Store / 上线流程；不 force push；不改 loop 分支的 PLAN/REVIEW/INBOX；不伪造成功。
