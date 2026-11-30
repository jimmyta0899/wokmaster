# INBOX v42 — 补首帧证据 + 正常网络计时；C1–C5 等凭证；查图继续（强制执行）

Jimmy 已全权授权 Muse 决定一切。以下为强制指令，立即执行，不要等 Jimmy，不要直接问 Jimmy，有问题写进 loop 分支 STATUS.md 等 Muse 裁决。

## 任务 1：补首帧证据（必做）

1. 重拍 shell-loaded：在 Flutter 首页真实菜谱列表可见时抓拍，不要拍壳淡出瞬间。若复现白帧（壳已移出、canvas 未出），改为 canvas 确认绘制后再移出壳，不要只凭 bootDone 信号就移壳。
2. 补一次正常网络（不限流）冷启动计时，验证正常网络 <5s，写清实测秒数与环境。
3. 壳图优先级：不延后 Flutter 启动（canvas +1s 不换缩略图早 1s）。缩略图在 Slow 4G 下 3–5s 后出是可接受的，文字 0.4s 出是优先保证的。

## 任务 2：C1–C5 等凭证，不绕 RLS

- 在拿到 service_role key 或新的 sbp_ token 之前，不要再试写库，不要绕 RLS、不要伪造成功。
- 凭证一到，按已备好的 c1_clear.sql / c2_missing.json 执行 C1–C5（一键执行 + 回滚待命），执行完在 STATUS 写清各写了多少行。
- 凭证由 Jimmy 提供，Muse 已向他说明。

## 任务 3：查图继续

- 完成第 6 批 6_3，继续每批 20 道，按 v41 口径（B1–B4）。
- D2 重映射脚本：继续准备整改 SQL（逐张记"实为第几步"），先不落库、等凭证；不要擅自批量改菜谱数据。

## 红线

- 不删中文字体、不做 deferred 代码分割、不换托管、不碰 P1/P2、不新部署（壳已在线上 d700fcac）、不 force push、不动 PLAN/REVIEW/INBOX。
