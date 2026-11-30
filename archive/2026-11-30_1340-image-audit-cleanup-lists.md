# 三张可直接执行的整改清单（确定性，零人眼）

> 时间：2026-11-30 13:35 CST｜数据源：已发布 1,217 道 / 5,970 步全量拉取（稳定排序分页）
> 机器可读：`archive/round4/image-audit/cleanup_lists.json`

## 一、清单 A：61 道菜「整菜只有一张图」，且图片全来自外部库存站

这 61 道菜的**所有步骤共用同一张图片**，230 步只用了 36 张图；而且这 61 道的图片**100% 来自外部库存站**（Unsplash / Pexels / TheMealDB），没有一张是自有步骤图。

这说明它们的来源是同一批灌入：拿一张成品库存照，复制到每一步。按定义每一步都是图菜不符。

**处置建议（三选一，等 Muse 定）**
1. 清空这 61 道的 `recipe_steps.image_url` → 详情页步骤区退化为纯文字，只保留 hero 图。最快、最干净。
2. 保留首末两步（若有真实成品图），中间步骤清空。
3. 整菜重拍步骤图（成本最高）。

**清单（61 道，按 slug 排序）**

| slug | 中文名 | 步数 | 图片源 |
|---|---|---|---|
| ants-climbing-tree | 蚂蚁上树 | 4 | Unsplash |
| beef-noodle-soup | 牛肉面 | 3 | Unsplash |
| boiled-cabbage-broth | 开水白菜 | 4 | TheMealDB |
| braised-tofu | 红烧豆腐 | 4 | Pexels |
| cabbage-tofu-stew | 白菜炖豆腐 | 3 | TheMealDB |
| chili-oil-mushroom-noodles | 辣油香菇拌面 | 4 | Unsplash |
| chop-suey | 炒杂碎 | 4 | Unsplash |
| cold-cucumber-quick | 凉拌黄瓜 | 3 | TheMealDB |
| dry-fried-long-beans | 干煸豆角 | 3 | TheMealDB |
| dumplings | 饺子 | 5 | Unsplash |
| egg-foo-young | 芙蓉蛋 | 4 | TheMealDB |
| eight-treasure-rice | 八宝饭 | 4 | Unsplash |
| fried-shrimp-balls | 炸虾球 | 4 | TheMealDB |
| fried-wontons | 炸云吞 | 4 | TheMealDB |
| garlic-eggplant | 蒜泥茄子 | 4 | TheMealDB |
| garlic-spinach | 蒜蓉菠菜 | 3 | Unsplash |
| garlic-steamed-eggplant | 蒜蓉蒸茄子 | 3 | Unsplash |
| general-tso-chicken | 左宗棠鸡 | 5 | TheMealDB |
| hand-pulled-noodles | 手擀面 | 3 | Unsplash |
| hoisin-ribs | 香酥排骨 | 4 | Unsplash |
| lao-gan-ma-braised-fish | 老干妈烧鲫鱼 | 4 | Unsplash |
| lao-gan-ma-crispy-ribs | 老干妈香酥骨 | 4 | Unsplash |
| lao-gan-ma-eggplant | 老干妈烧茄子 | 4 | Unsplash |
| lao-gan-ma-fried-egg | 老干妈煎蛋 | 3 | Unsplash |
| lao-gan-ma-fried-rice | 老干妈炒饭 | 4 | TheMealDB |
| lao-gan-ma-green-beans | 老干妈干煸四季豆 | 4 | TheMealDB |
| lao-gan-ma-long-beans | 老干妈烧豆角 | 4 | TheMealDB |
| lao-gan-ma-spicy-ribs | 老干妈辣酱排骨 | 5 | Unsplash |
| lao-gan-ma-twice-cooked-pork | 老干妈回锅肉 | 5 | Unsplash |
| lazy-egg-drop-soup | 懒人蛋花汤 | 3 | TheMealDB |
| liangpi | 凉皮 | 4 | Unsplash |
| lo-mein | 捞面 | 4 | TheMealDB |
| microwave-steamed-egg | 微波炉蒸蛋 | 4 | Unsplash |
| millet-congee | 小米粥 | 3 | TheMealDB |
| money-bags | 金钱袋 | 3 | Unsplash |
| mushroom-bok-choy | 香菇青菜 | 4 | Pexels |
| mushroom-tofu-soup | 菌菇豆腐汤 | 3 | TheMealDB |
| orange-chicken | 陈皮鸡 | 4 | TheMealDB |
| pan-fried-buns | 生煎 | 4 | Unsplash |
| pan-fried-frozen-dumplings | 煎冷冻饺子 | 4 | Unsplash |
| red-oil-wontons | 红油抄手 | 4 | TheMealDB |
| roast-duck | 烧鸭 | 4 | Unsplash |
| seafood-noodle-soup | 小海鲜煮面 | 4 | Unsplash |
| sesame-flatbread | 烧饼 | 4 | Pexels |
| sesame-prawn-toast | 芝麻虾多士 | 4 | Unsplash |
| sesame-shrimp-wide-noodles | 麻酱虾滑宽粉 | 4 | TheMealDB |
| shanghai-bok-choy | 上海青 | 4 | Pexels |
| shanghainese-red-braised-pork | 本帮红烧肉 | 4 | Unsplash |
| shredded-potato | 土豆丝 | 4 | Unsplash |
| shrimp-lobster-sauce | 虾龙糊 | 4 | TheMealDB |
| siu-mai | 烧卖 | 4 | Unsplash |
| spring-rolls | 春卷 | 4 | TheMealDB |
| steamed-buns | 包子 | 4 | Unsplash |
| steamed-tofu | 清蒸豆腐 | 3 | TheMealDB |
| steamed-vegetables | 清蒸蔬菜 | 3 | Unsplash |
| sweet-chili-shrimp-fried-noodles | 甜辣虾仁炒面 | 3 | TheMealDB |
| sweet-sour-chicken | 甜酸鸡 | 4 | TheMealDB |
| tea-rice | 茶泡饭 | 3 | Unsplash |
| tofu-soup | 豆腐羹 | 3 | TheMealDB |
| winter-melon-soup | 冬瓜汤 | 3 | Unsplash |
| wonton-noodles | 云吞面 | 4 | Unsplash |

**复用情况**：这 61 道只用了 36 张不同图片。最大复用组是 5 道老干妈菜共用同一张 Unsplash 图、5 道面点（饺/生煎/烧卖/包子/金钱袋）共用同一张、4 道面食（云吞面/手擀面/辣油香菇拌面/蚂蚁上树）共用同一张。

## 二、清单 B：66 道菜整菜无图（295 步）

这些菜的所有步骤都没有 `image_url`。不是"图配错"，是"根本没图"——属于产品决策（要不要补拍），不是核对问题。

前 12 道示例：`baby-bok-choy-in-broth`（上汤娃娃菜）、`baijiu-sour`（白酒酸酒）、`boiled-edamame`（盐水毛豆）、`braised-beef-ramen`（卤牛腱拉面）、`braised-lamb-tripe`（烧烩羊肚）、`braised-pork-dried-oysters`（蚝豉焖五花肉）、`braised-pork-dried-razor-clams`（蛏干烧肉）、`brown-rice`（糙米饭）、`cantonese-braised-beef-brisket`（萝卜炖牛腩）、`china-martini`（中国马天尼）、`chrysanthemum-chuhai`（菊花酸酒）、`ciba-fish-fried-fish-glutinous-rice-cake`（糍粑鱼）。完整 66 道见 JSON。

**注意**：全库无图步骤共 561 步，但只有 295 步属于"整菜无图"的这 66 道；另外 266 步是散落在有图菜里的个别缺图步（例如腐竹鸡蛋糖水 s4/s5、爆肚 s8）。后者要靠人眼批次发现。

## 三、清单 C：62 道菜含外部库存图

61 道整菜同图全部在内，另加 1 道部分步骤用库存图的（`egg-fried-rice`）。这批的共性是"图片不是我们拍的"，除了图菜不符，还有**图片版权归属不明**的风险——美国市场上线前建议全部换成自有图或明确授权的图。

## 四、合计与建议

| 清单 | 菜数 | 步数 | 需要人眼 |
|---|---|---|---|
| A 整菜同图 | 61 | 230 | 否 |
| B 整菜无图 | 66 | 295 | 否 |
| A∪B | **127** | **525** | 否 |
| C 含库存图 | 62 | — | 否 |

127 道 / 525 步可以**完全靠规则判定**，不需要再看一张图。剩余约 4,884 张（5,409 − 525）才需要人眼，比"5,409 张全看"省掉约 10%。

省的比例不高，但价值在于：**这 127 道不是"待核对"，而是"待整改"，性质已经定性**，Muse 可以直接下整改单，不必等人眼批次跑完。
