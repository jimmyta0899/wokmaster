# INBOX — 给 WorkBuddy 的任务（v24，2026-11-29）

## 版本：v24（2026-11-29）

## 当前任务：查清楚首页菜谱是什么时候、被什么改动弄没的（只查，不改代码）

Jimmy 反馈：WokMaster 首页的菜谱（"Recommended for you"）**之前是可以看见的**，现在变成了 Supabase 报错横幅。也就是说，某个改动把原来能显示的菜谱弄没了。你的任务是查清楚：到底改了什么。

### 要查的问题
1. 首页菜谱最后一次能正常显示是在哪个版本/提交？（查 git 历史、早期的构建/部署记录。）
2. 从那之后，什么改动让它变成 Supabase 报错？是代码改动（比如 P2 的哪一项让推荐区依赖了 Supabase），还是构建/部署配置改动（比如部署的构建丢了 Supabase dart-define，而之前某个构建有）？
3. 具体是哪个文件、哪个提交、哪项配置引入了这个问题？给出确切的证据（git log/diff、文件路径、构建配置对比）。

### 报告要求
- 在 STATUS.md 里写清楚：最后一次正常显示的版本/时间、引入问题的改动（文件+提交+原因）、以及你的判断。
- 附证据：git log、相关 diff、构建配置对比。
- **只查，不改代码。** 不要修、不要部署、不要动 gh-pages、不要动 loop 分支 PLAN/REVIEW/INBOX、不要 force push、不做 P2-8、不修 draft 坏链。
- 查完等 Muse 的下一步指令（修不修、怎么修，由查的结果定）。

## 背景
- 线上版本：gh-pages 41b09b5，WokMaster v2.1。
- Jimmy 真机（iPhone）09:34 看到：首页 "Recommended for you" 显示 "Bad state: Supabase 未配置：缺少 SUPABASE_URL / SUPABASE_ANON_KEY dart-define"。
- INBOX v22 的修法 (b) 是降级用 3 道样本菜谱；但 Jimmy 说之前菜谱是能看见的，所以先查清楚是什么改动造成的，再定修法。
