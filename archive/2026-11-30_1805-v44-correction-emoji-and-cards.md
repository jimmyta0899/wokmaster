# v44 更正：emoji 不是"全豆腐块"，是弱网下晚到；另补真实菜谱卡片截图

时间：2026-11-30 18:05｜性质：**自我更正**（v44 主报告与 STATUS 顶条里"emoji 全豆腐块"的结论过强，此处收回并给正确口径）

## 一、我怎么错的

上一轮只截了一张首页图（t≈13.6s，访客进入首页后立即抓），看到 10 个 chip 的 emoji 全是 □，就直接写成"emoji 全豆腐块"。这一轮为了满足 INBOX「真实菜谱列表可见时抓拍」，在同一个流程里多等了一会儿、再滚到卡片区，第二次截图（t≈24.1s）里 **emoji 全部正常渲染成彩色字形**（🎉 Party Alternatives、🍿 Quick Snack、🍮 Dessert、🥟 Dim Sum、🍚 Rice、🍜 Noodles、🍳 Air Fryer、🌶️ Sichuan…）。

两次截图之间唯一的差别是时间：**13.6s 时是方块，24s 时正常**。所以正确结论是：

> emoji 不是缺失，是**晚到**——CanvasKit 对子集字体里没有的 emoji 会去 `fonts.gstatic.com` 拉 Noto Color Emoji 回退字，1 Mbps 链路上要约 15–20s 才到；这段时间里首屏 chip 的图标位是 □。美国宽带用户应能在 1–2s 内拿到，中国网络/弱网则会长时间缺图标。

`archive/img/v44/v44-home-guest.png`（13.6s，emoji 方块）与 `archive/img/v44/v44-home-cards.png`（24.1s，emoji 彩色 + 真实菜卡）两张图放在一起就是这条的证据。

## 二、补上 INBOX 要的那张"真实菜谱列表"截图

`archive/img/v44/v44-home-cards.png`：402×874，访客模式，滚到 `Recommended for you 为你推荐` 区，可见真实菜卡 **Wok Hei Fried Rice (Char Siu & Egg)**，带 `20 min`、`2 人份`、分页点、缩略图位。语义树同步读到 `Wok Hei Fried Rice (Char Siu & Egg) / 镬气炒饭 / 20 min / 2`，与画面一致。

## 三、这张图又暴露一个待查项（比 emoji 更值得跟）

卡片上的中文菜名渲染成 `☒气炒饭` —— **首字是带叉方框（notdef），后三个字正常**。

已排除的原因（都实测过）：

| 检查 | 结果 |
|---|---|
| 数据库里的字符串 | `wok-hei-fried-rice` 的 `title_zh` = `镬气炒饭`，码位 `0x956c 0x6c14 0x7092 0x996d`，就是「镬」不是繁体「鑊」 |
| 线上字体 `assets/assets/fonts/NotoSansSC-v37.otf` | HTTP 200 / 518,472B / cmap 1,950 字 / **含 0x956C** |
| 本地 `NotoSansSC-v37.otf` 与 `NotoSansSC-Subset.otf` | 均含 0x956C |
| 该字形是否空壳 | `cid42819` 用 RecordingPen 画出 **112 个绘制操作**，轮廓完整，不是空字形 |
| 同卡其他三字 | 气 / 炒 / 饭 全部正常渲染 |

即：**字体文件本身没问题，但「镬」在 Flutter 画布上落了 notdef**。所以剩下两种可能，我还没验：(a) 推荐卡标题走的是另一条文本样式/回退链（和登录墙那次同源）；(b) CanvasKit 对该 CFF 的某个 CID 取字形失败。

**没有授权我不动代码**，只登记：`镬` 是生僻字，库里同类生僻字菜名（`馕`/`醪糟`/`饸饹` 等）可能一片一片地坏，建议和登录墙豆腐块一起查——两者大概率同因。

## 四、结论修订

- 缺陷清单从 3 条改为 3 条，但性质变了：
  1. **登录墙中文全豆腐块** —— 不变，仍是真缺陷（字体含全部所需字，问题在样式/回退链）。
  2. **emoji 弱网晚到** —— 由"全豆腐块"降级为"首屏 10 余秒无 emoji 图标"，非永久缺失。
  3. **生僻字（镬）落 notdef** —— 新增，待查，疑似与第 1 条同因。
  4. 首页顶部两张入口卡 `What are you cooking tonight?` 被裁成 `What are you / you` —— 不变，仍是布局缺陷。
