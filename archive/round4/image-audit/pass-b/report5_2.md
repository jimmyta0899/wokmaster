# 图菜不符视觉核对报告（第五批 2，序号 86–90）

核对方式：逐张 ViewImage 实际查看本地图片文件（image_local 中的绝对路径），按步骤文字逐条比对。
数据源：`.mobai-scratch/image-audit/part5_2.json`；全部 25 张图片本地文件均存在，无 DOWNLOAD_FAIL。

判定口径：符合 / 不符合 / 存疑 / 图片缺失。判「不符合」时给出「该图实为第K步」及偏移量；偏移 = K − 当前步骤号。

---

## 86 栗子烧鸡（braised-chicken-with-chestnuts，4 步）

| 序号 | 菜名 | 步骤号 | 步骤文字（中文） | 图片实际内容 | 判定 | 实为第K步 | 证据URL |
|---|---|---|---|---|---|---|---|
| 86 | 栗子烧鸡 | 1 | 鸡剁块焯水；板栗要去壳去皮 | 黑色炒锅里一堆已去壳的板栗仁，锅内有水珠/水汽，纯板栗煮制画面，画面内无鸡块、无焯水动作 | 存疑 | 内容对应「板栗煮/去皮」，非错位（本步只覆盖板栗一半动作，另一半鸡块焯水无图） | https://jimmyta0899.github.io/wokmaster-steps/steps/braised-chicken-with-chestnuts/s1.jpg |
| 86 | 栗子烧鸡 | 2 | 锅中少油炒冰糖至焦糖色，下鸡块翻炒上色；加姜蒜、生抽、老抽、料酒炒香，加水没过鸡块 | 锅里仍只有板栗仁（表面油亮微黄），无鸡块、无糖色、无姜蒜 | 不符合 | 错位：该图实为第1步（板栗煮/过油去皮阶段），偏移 −1 | https://jimmyta0899.github.io/wokmaster-steps/steps/braised-chicken-with-chestnuts/s2.jpg |
| 86 | 栗子烧鸡 | 3 | 大火烧开转小火炖20分钟，下板栗再炖15分钟 | 黑色炒锅（电磁炉）里鸡块与姜片在油中小火煎炒，鸡块仍偏白，未见板栗、未见汤汁 | 不符合 | 错位：该图实为第2步（下鸡块与姜同炒上色），偏移 −1 | https://jimmyta0899.github.io/wokmaster-steps/steps/braised-chicken-with-chestnuts/s3.jpg |
| 86 | 栗子烧鸡 | 4 | 大火收汁至浓稠出锅 | 鸡块+板栗+深色酱汁同锅翻炒，右侧正往锅里倒酱油（绿色瓶装酱料，标签有红字品牌），汤汁尚多、冒热气 | 不符合 | 错位：该图实为第2–3步（加酱料上色、下板栗同炖），偏移 −1 | https://jimmyta0899.github.io/wokmaster-steps/steps/braised-chicken-with-chestnuts/s4.jpg |

整道点评：4 张图整体比文字晚/早一档错位，无「收汁出锅」成品图；第4步图为加酱油炖煮阶段。

## 87 小鸡炖蘑菇（braised-chicken-with-mushrooms，6 步）

| 序号 | 菜名 | 步骤号 | 步骤文字（中文） | 图片实际内容 | 判定 | 实为第K步 | 证据URL |
|---|---|---|---|---|---|---|---|
| 87 | 小鸡炖蘑菇 | 1 | 榛蘑50g提前用温水泡1小时，泡的水沉淀后留用 | 白色瓷碗中一把白色干粉条（粉丝/粉条）泡在清水里，无蘑菇 | 不符合 | 错位：该图实为第6步（下泡软的粉条100g），偏移 +5 | https://jimmyta0899.github.io/wokmaster-steps/steps/braised-chicken-with-mushrooms/s1.jpg |
| 87 | 小鸡炖蘑菇 | 2 | 鸡剁成块，冷水下锅加姜片和料酒焯水，捞出洗净 | 木砧板上生鸡块（剁好的带骨鸡块），右侧不锈钢盘放葱段、姜片、八角 | 符合 | — | https://jimmyta0899.github.io/wokmaster-steps/steps/braised-chicken-with-mushrooms/s2.jpg |
| 87 | 小鸡炖蘑菇 | 3 | 锅中放油，下姜片、葱段和八角2个炒香 | 锅中已是鸡块+葱段+姜片同炒，鸡块偏白、底部有少量汤水，香料已与鸡块混在一起（已过炒香料阶段） | 不符合 | 错位：该图实为第4步（下鸡块中火翻炒初期），偏移 +1 | https://jimmyta0899.github.io/wokmaster-steps/steps/braised-chicken-with-mushrooms/s3.jpg |
| 87 | 小鸡炖蘑菇 | 4 | 下鸡块中火炒5分钟至表面微黄 | 锅中鸡块已煎至金黄微焦，带深色酱汁包裹，锅边有金属勺在翻动 | 符合 | — | https://jimmyta0899.github.io/wokmaster-steps/steps/braised-chicken-with-mushrooms/s4.jpg |
| 87 | 小鸡炖蘑菇 | 5 | 加生抽2勺、老抽1勺炒上色，倒入泡蘑菇的水和清水，没过鸡块 | 锅中鸡块已呈深红棕色，正从上方倒入清水（水流可见），锅内汤汁将起 | 符合 | — | https://jimmyta0899.github.io/wokmaster-steps/steps/braised-chicken-with-mushrooms/s5.jpg |
| 87 | 小鸡炖蘑菇 | 6 | 加榛蘑50g，大火烧开转小火炖40分钟；下泡软的粉条100g再炖10分钟，加盐调味 | 锅中深色卤汤里有鸡块、褐色榛蘑，右侧一把白色粉条已下锅浸入汤中 | 符合 | — | https://jimmyta0899.github.io/wokmaster-steps/steps/braised-chicken-with-mushrooms/s6.jpg |

整道点评：第1步误用泡粉条图（该内容属第6步）；第3步图落后一步。

## 88 红烧鲫鱼（braised-crucian-carp，5 步）

| 序号 | 菜名 | 步骤号 | 步骤文字（中文） | 图片实际内容 | 判定 | 实为第K步 | 证据URL |
|---|---|---|---|---|---|---|---|
| 88 | 红烧鲫鱼 | 1 | 鲫鱼刮鳞去内脏，两面各划三刀，抹料酒和少许盐腌10分钟，擦干水分 | 整条鲫鱼放在蓝色盘上，鱼身两面可见斜刀口；旁边黄碗装姜末、紫碗装葱花/香菜末 | 符合 | — | https://jimmyta0899.github.io/wokmaster-steps/steps/braised-crucian-carp/s1.jpg |
| 88 | 红烧鲫鱼 | 2 | 热锅热油，下鱼中小火煎4分钟，定型后再翻面前3分钟 | 整条鲫鱼在油锅中煎，油泡翻起，鱼身一侧贴在锅底正在定型 | 符合 | — | https://jimmyta0899.github.io/wokmaster-steps/steps/braised-crucian-carp/s2.jpg |
| 88 | 红烧鲫鱼 | 3 | 下姜蒜、干辣椒炒香，加生抽、老抽、冰糖和300ml开水 | 锅中只有煎好的鲫鱼（两面已煎至金黄焦脆）静置在油里，无姜蒜、无干辣椒、无酱汁与水 | 不符合 | 错位：该图实为第2步（煎鱼两面完成），偏移 −1 | https://jimmyta0899.github.io/wokmaster-steps/steps/braised-crucian-carp/s3.jpg |
| 88 | 红烧鲫鱼 | 4 | 中火烧8分钟，中途舀汤汁浇鱼身 | 特写：煎好的鱼身旁一堆姜末、蒜末、红辣椒碎在油中爆香，油花沸腾，尚未加水 | 不符合 | 错位：该图实为第3步（下姜蒜干辣椒炒香），偏移 −1 | https://jimmyta0899.github.io/wokmaster-steps/steps/braised-crucian-carp/s4.jpg |
| 88 | 红烧鲫鱼 | 5 | 大火收汁撒葱花出锅 | 鲫鱼浸在红色红烧汤汁中，鱼身散落红辣椒碎与少量绿色碎末，汤汁仍多、未见收浓 | 存疑 | 内容处于第4–5步之间（炖煮浇汁→收汁），汤汁未收浓、无完整葱花 | https://jimmyta0899.github.io/wokmaster-steps/steps/braised-crucian-carp/s5.jpg |

## 89 卤鸭头（braised-duck-head，5 步）

| 序号 | 菜名 | 步骤号 | 步骤文字（中文） | 图片实际内容 | 判定 | 实为第K步 | 证据URL |
|---|---|---|---|---|---|---|---|
| 89 | 卤鸭头 | 1 | 鸭头2个从中间劈开，把喉管里的血污冲干净 | 黑色锅中多个鸭头整体浸在翻滚的水里焯煮，水面浮褐色血沫，鸭头未劈开成两半 | 不符合 | 错位：该图实为第2步（冷水下锅焯8分钟），偏移 +1 | https://jimmyta0899.github.io/wokmaster-steps/steps/braised-duck-head/s1.jpg |
| 89 | 卤鸭头 | 2 | 冷水下锅加姜和料酒15ml焯8分钟，捞出洗净 | 白色花边瓷盘里一堆单晶冰糖，放在厨房电子秤上（秤显示约200g），与焯水无关 | 不符合 | 错位：该图实为第3步（调料/冰糖称量备料），偏移 +1 | https://jimmyta0899.github.io/wokmaster-steps/steps/braised-duck-head/s2.jpg |
| 89 | 卤鸭头 | 3 | 卤料包和所有调料加水烧开；鸭头2个下锅小火卤40分钟 | 白瓷大盘上摆干香料：干辣椒段、桂皮、丁香、香叶、草果、八角、沙姜、肉豆蔻等（仅香料干料摆盘） | 存疑 | 仅体现本步「卤料包」备料，未见卤水烧开与鸭头下锅 | https://jimmyta0899.github.io/wokmaster-steps/steps/braised-duck-head/s3.jpg |
| 89 | 卤鸭头 | 4 | 关火浸泡1小时 | 特写：几只已卤成褐色的鸭头挤在一起，表面有酱汁，夹杂葱段、干辣椒、桂皮，看不出是否已关火浸泡 | 存疑 | 疑为卤制中/刚出锅的鸭头，无法判定「关火浸泡」状态 | https://jimmyta0899.github.io/wokmaster-steps/steps/braised-duck-head/s4.jpg |
| 89 | 卤鸭头 | 5 | 捞出斩块，淋一点卤汁 | 锅中鸭头仍整只（未斩块）浸在深褐色卤汁里，卤汁中有辣椒、香叶、草果等香料 | 不符合 | 错位：该图实为第4步（关火浸泡在卤汁中），偏移 −1 | https://jimmyta0899.github.io/wokmaster-steps/steps/braised-duck-head/s5.jpg |

整道点评：全程无「斩块装盘」成品图；第2步配图为称冰糖，属跨大步错位。

## 90 卤鸭翅（braised-duck-wings，5 步）

| 序号 | 菜名 | 步骤号 | 步骤文字（中文） | 图片实际内容 | 判定 | 实为第K步 | 证据URL |
|---|---|---|---|---|---|---|---|
| 90 | 卤鸭翅 | 1 | 鸭翅200g洗净，冷水下锅加料酒10ml和姜片焯5分钟；捞出过凉水洗净 | 木台面俯拍：大白碗里一堆已焯熟发白的鸭翅；另有藕片、海带、熟鸡蛋、姜片、八角、桂皮、干辣椒、生抽/料酒玻璃瓶、一罐饮料；右下角有一只白猫的脸入镜 | 符合 | —（焯后鸭翅+备料，动作对应本步；含第三方品牌调味瓶与宠物入镜） | https://jimmyta0899.github.io/wokmaster-steps/steps/braised-duck-wings/s1.jpg |
| 90 | 卤鸭翅 | 2 | 锅中放八角2个、桂皮、花椒3g、干辣椒5g、生抽、老抽、冰糖和水烧开 | 炒锅（深黑锅）内棕褐色液体沸腾、大量气泡与浮沫，一把金属铲/勺在搅动，可见糖色与酱油融合 | 符合 | — | https://jimmyta0899.github.io/wokmaster-steps/steps/braised-duck-wings/s2.jpg |
| 90 | 卤鸭翅 | 3 | 下鸭翅200g小火卤30分钟 | 锅中一堆鸭翅浸在深色卤汁中，冒着热气，右侧有夹子/筷子 | 符合 | — | https://jimmyta0899.github.io/wokmaster-steps/steps/braised-duck-wings/s3.jpg |
| 90 | 卤鸭翅 | 4 | 关火浸泡40分钟 | 锅里鸭翅泡在卤汁中，液面有细密气泡和大量浮沫，仍在沸腾状态，无法确认已关火 | 存疑 | 内容为卤制/浸泡中的鸭翅，气泡显示可能仍在小火加热 | https://jimmyta0899.github.io/wokmaster-steps/steps/braised-duck-wings/s4.jpg |
| 90 | 卤鸭翅 | 5 | 捞出放凉，越凉越劲道 | 俯拍锅里鸭翅与卤汁，表面堆着新鲜香叶数片、八角、桂皮段、红辣椒、姜片、紫洋葱片（香料刚下锅状态） | 不符合 | 错位：该图实为第3步（下香料与鸭翅同卤），偏移 −2 | https://jimmyta0899.github.io/wokmaster-steps/steps/braised-duck-wings/s5.jpg |

---

## 小结

- 覆盖：5 道菜、25 个步骤、25 张图（全部本地文件存在，逐张 ViewImage 实看）。
- 四档：符合 9 / 不符合 11 / 存疑 5 / 图片缺失 0。
  - 87：符合4（2、4、5、6）、不符合2（1、3）
  - 88：符合2（1、2）、不符合2（3、4）、存疑1（5）
  - 89：不符合3（1、2、5）、存疑2（3、4）
  - 90：符合3（1、2、3）、不符合1（5）、存疑1（4）
  - 86：不符合3（2、3、4）、存疑1（1）
- 错位共 11 处（全部为「同菜他步」错位，非跨菜）：
  - 86-2 → 实为第1步（−1）；86-3 → 第2步（−1）；86-4 → 第3步（−1）
  - 87-1 → 实为第6步（+5）；87-3 → 第4步（+1）
  - 88-3 → 实为第2步（−1）；88-4 → 第3步（−1）
  - 89-1 → 实为第2步（+1）；89-2 → 第3步（+1）；89-5 → 第4步（−1）
  - 90-5 → 实为第3步（−2）
- 整菜他菜图：0 道（5 道菜的主料均正确，无整套串菜）。
- 同图复用：0 道（25 张图 MD5 两两不同，无完全重复图）。
- 水印/烧录字幕：0 道 0 图（未见文字水印、时间码或字幕烧录）。
- 非烹饪图：0 张（89-2 的「冰糖+电子秤」属备料称量，仍为厨房内容，非包装袋/表情包/控制面板）。
- 需补拍的缺口：86 缺「收汁出锅」成品图；88 缺「收汁撒葱花」成品；89 缺「劈半冲洗」与「斩块装盘」；90 缺「捞出放凉」成品。
- 其他入镜元素（非水印，供参考）：86-4 绿色瓶装酱料（红字品牌标签）入镜；90-1 生抽/料酒玻璃瓶品牌标签入镜，且画面右下角有宠物猫脸部入镜。
