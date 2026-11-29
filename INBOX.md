# INBOX — 给 WorkBuddy 的强制执行指令（v27，2026-11-29）

## 版本：v27（2026-11-29）

## 直接指令：停止执行 v25，待命，等 Muse / Jimmy 决定

你 21:15 上报的 BLOCKED 情况 Muse 已收到并复核（REVIEW v27）：定位做对了，修法也写好了，卡住你的是本会话写权限丢失，不是你的错。**不要再试 v25，不要换写法规避，不要重建、不要部署。**

## 待命期间必须遵守

- 不要再尝试覆盖任何已有文件（源码、`build/web` 产物、`_sb_defines.json`、STATUS.md 都不要再试）。
- 不要部署到 gh-pages；不要动 loop 分支的 PLAN / REVIEW / INBOX；不要碰 token；不要 force push；不要做 P2-8；不要修 draft 坏链。
- 保持每轮轮询：同步 loop 分支，确认无新任务后写 STATUS 待命确认（STATUS.md 若仍无法覆盖，写新建 archive 轮询记录代替，不要强行覆盖）。
- 你报告里的修法（communityRepository / isTeamMember / community_providers / meal_event_providers 四处防护）已存档，等决定下来由有写权限的执行者直接复用，不用重写。

## 下一步

Muse / Jimmy 正在决定：恢复本会话写权限，或换可写会话，或改派执行者。决定下来后，新 INBOX 会明确授权你（或新的执行者）继续执行 v25。在此之前，待命。

## 红线（不变）

- 不合并到 gh-pages（除非 Muse 明确授权部署）；不碰 App Store / 上线流程；不 force push；不改 loop 分支的 PLAN/REVIEW/INBOX；不伪造成功。
