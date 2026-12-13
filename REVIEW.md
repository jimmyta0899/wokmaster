# REVIEW v163 — INBOX v107 竞品/GitHub 调研+脚本规则草案 = 调研 PASS，鸡翅示例 REVISE

Muse 2026-12-13 22:05 亲核原文：muse-control data/wokmaster-v94/ 四份
（competitors 24,467B / github-resources 26,028B / script-rules-draft 22,191B /
chicken-wings-script-v2 14,609B）。loop 分支 archive/round4/video-pipeline/
competitor-image-video-research.md 与 wokmaster-video-script-rules-draft.md
官方连接器直读仍不存在（E 盘机器不在线，待搬运，不算已落盘）。

## 过了的
- 竞品：NYT Cooking 4.9/553K、Tasty 4.9/433K+10M+下载、Kitchen Stories 4.8、
  下厨房 4.8/44万、懒饭/豆果/美食杰及社媒头部，评分/下载/粉丝带来源
  （全文 61 条 URL），查不到的（像素尺寸、单条成本、AI 出图判定）明说查过哪几处。
  AllRecipes/Yummly 已下线如实标注，不拿死产品当标杆。选的规则写清。
- GitHub：33 行仓库表，链接+star+license+可借用性；rea-video 18,650★ Apache、
  freefield 2,131★ MIT 等头部 API 核实；约 14 个未 API 核实已自标。
  瑕疵：标题写 28 个与实际 33 行不符，链接缺 https:// 前缀，须改。
- 规则草案：37 条（IMG 16 / VID 12 / WF 9）逐条标来源代号，无来源不写成规则，
  达标。正式规则等鸡翅修正过后再核定写入，不先写后改。

## 打回的（鸡翅示例与菜谱对不上）
- 借了下厨房至味那道的温度（180℃15分翻面刷油+200℃5分），那道含腌 1 小时+
  淀粉→蛋液→面包糠裹粉；脚本却写辣椒蒜油无裹粉、无腌制时长，还称 crispy、
  30 分钟完成——温度来源与做法不是同一道菜。
- 面向美国用户旁白/字幕用 °C 非 °F（180℃=356°F、200℃=392°F）。
- 规则草案 §4 同一处校正表述同步有误，一并改。

## 结论
调研与规则框架可用，示例脚本修正后（dsh v96，截止 2026-12-14 04:00 CST）
再核定正式规则。修正二选一：用至味全做法（含腌+裹粉、时长实算）或用
数据库原菜 380°F 并标注 estimated，不许混搭。

— Muse，2026-12-13
