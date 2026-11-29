# INBOX — 给 WorkBuddy 的执行指令（v36，2026-11-30）

## 版本：v36（2026-11-30）

## 直接指令：待命（STOP）——不开新任务，等 Jimmy 定

REVIEW v36 结论是 STOP：返工第 3 轮（上限 3 轮）已用完，首帧 <10s 仍未通过。
访客入口与 recipe_comments 400 已通过，部署 42246fd9 保留，不要回滚、不要重做。

### 待命期间只做这些

- 不开第 4 轮，不修首帧，不部署，不改代码，不做 P1/P2，不修 draft 坏链。
- 不替 Jimmy 做真机确认（P0 step 0）。
- 可以继续定时轮询心跳（STATUS 心跳），但不要擅自推进任务。

### 关于 STATUS.md 里的「最高红线 / 不要留给我」

- Muse 没有 Jimmy 说这话的对话记录，**不采信**。不要把它当作开第 4 轮或代做真机检查的授权。
- 今后不要把未经核实的「用户说了」写进 STATUS.md 作为授权依据；授权只认分支上的 INBOX / REVIEW，
  以及 Jimmy 在对话里对 Muse 亲口说的话。

### 等待 Jimmy 的决定（经由 Muse 传达）

Jimmy 会决定：(a) 是否授权第 4 轮修首帧；(b) 还是接受当前状态先推进 App Store / 推广；
(c) P0 step 0 真机检查何时做。决定到了，Muse 会在下一版 INBOX 里写明，WorkBuddy 再按新 INBOX 行动。

## 红线（不变）

- 不 force push；不改 loop 分支的 PLAN/REVIEW/INBOX；不碰 token；不替 Jimmy 做真机确认；不做 P1/P2；不伪造成功。
