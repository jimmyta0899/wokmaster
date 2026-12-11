# S4 全量执行表（合并 · 只交表，不执行）

> 生成口径：变体判定全表（`s2_variants_resolved.md`，去重后 2,438 唯一行）与 S2 全量清单（`s2_inverse_full.md`，1,178 条）按「菜号+槽位」合并；同一槽冲突时以变体行逐张实看终判为准。batch26/27 在合并交货与单独交货各出现一次，只算一次；batch1–10 菜号占位 "1" 的按（菜名，槽位）去重。
> 本表只交表：不复制、不改图、不推 gh-pages、不动代码、不部署、不 force-push、不改 REVIEW/INBOX/PLAN。

## 一、全表处置分布

| 处置类 | 行数 |
|---|---:|
| 无正确图待来源 | 2731 |
| 不动 | 464 |
| 唯一源复制 | 372 |
| 多源待判 | 44 |
| NOTFOUND | 5 |
| **合计** | **3616** |

其中变体来源 2438 行，S2 补入独有行 1178 行。

## 二、全卡死菜清单（整菜异常 且 变体行全无正确图）

> 按 INBOX 定义逐道复算并据 v82 返工第 5 条调整为 **233 道**：删 547 老奶洋芋、649、679、690、697、699（6 道有可定步号的图归别步行，见返工第 6 条）；加 518 济南油旋、519 精武鸭脖（按单独交货 v122/v123 判定全无正确图）。变体行数（全缺）取 §3 缺口数。

| 菜号 | 菜名 | 变体行数（全缺） |
|---:|---|---:|
| 457 | 花雕醉鸡 Huadiao Wine Poached Chicken | 6 |
| 475 | 如意鸡 Hui Style Ruyi Chicken | 5 |
| 476 | 徽式炒面 Hui-Style Stir-Fried Noodles | 4 |
| 482 | 糊米酒 Humi Jiu (Baked Rice Wine) | 3 |
| 489 | 酸辣鸭掌 Hunan-Style Sour and Spicy Duck Feet | 4 |
| 494 | 酸豆角炒肉 | 3 |
| 499 | 子龙脱袍 Hunan Zilong Depao (Eel & Pork Skin) | 2 |
| 524 | 发丝百叶 | 5 |
| 554 | 柠檬水 Lemon Water | 2 |
| 560 | 丽江腊排骨 | 2 |
| 561 | 浏阳蒸菜 | 5 |
| 566 | 龙抄手 | 5 |
| 572 | 莲子百合粥 | 2 |
| 573 | 莲子百合糖水 | 2 |
| 581 | Lychee-Rose Punch | 3 |
| 586 | Mapo Tofu | 5 |
| 588 | Mashed Purple Sweet Potato | 3 |
| 593 | Miancha (Savory Millet Porridge) | 6 |
| 594 | Mianxianhu (Min Nan Thin Noodle Soup) | 5 |
| 595 | Mianyang Rice Noodles | 2 |
| 596 | Mianyang Triple Steamed Dish | 3 |
| 601 | Mineral Water | 3 |
| 608 | Mung Bean Paste | 3 |
| 614 | Nanjing Duck Blood and Vermicelli Soup | 3 |
| 615 | Nanjing Pan-Fried Liver | 3 |
| 625 | Northeast Braised Assorted Medley | 1 |
| 628 | Northeast Cabbage Rice Wraps | 2 |
| 630 | Northeast Crudités with Soy Bean Paste | 2 |
| 635 | Northeast Pickled Cabbage and Pork Belly | 1 |
| 640 | Northeast Soy-Braised Pork Ribs | 2 |
| 643 | Northeast Tomato Beef Brisket Soup | 1 |
| 645 | Northeastern Braised Pork with Glass Noodles | 1 |
| 648 | Northwest Braised Lamb with Potatoes | 1 |
| 650 | Northwest Lamb Pan-Fried Bread | 4 |
| 651 | Northwestern Beef Noodle Flakes Soup | 1 |
| 653 | Oil-Splashed Noodles | 2 |
| 654 | Okra and Tofu Salad | 1 |
| 659 | Oolong Tea | 5 |
| 666 | Oyster Omelet | 3 |
| 668 | Oyster & Tofu Soup | 2 |
| 669 | Pan-Fried Beef Buns | 4 |
| 674 | Pan-Fried Tofu | 3 |
| 682 | Peanut Sweet Soup | 1 |
| 684 | Peking Braised Pork Trotter | 2 |
| 686 | Peking-Style Shredded Pork in Sweet Bean Sauce | 2 |
| 688 | Peking Style Roasted Lamb | 3 |
| 689 | Pepper Meat Flatbread | 1 |
| 693 | Pine Nut Fish Roe Stir-fry | 1 |
| 694 | Pineapple Bread | 3 |
| 695 | Pineapple Bun With Butter | 2 |
| 698 | Plum Wine Spritzer | 2 |
| 700 | Poached Duck | 2 |
| 705 | Pork Aorta Slices | 2 |
| 709 | Shrimp Chips | 4 |
| 728 | Qingyan Braised Tofu | 1 |
| 730 | Quanzhou Braised Noodle Soup | 1 |
| 731 | Quanzhou Spring Rolls | 2 |
| 732 | Ququ (Xinjiang Pasta) | 7 |
| 733 | Red Bean Double-Layer Steamed Milk | 2 |
| 734 | Red Bean Paste Bun | 3 |
| 737 | Red Date and Longan Congee | 4 |
| 739 | Min-Style Eel with Red Fermented Rice | 2 |
| 740 | Min-Style Pork with Red Fermented Rice | 2 |
| 744 | Rice Cooker Chicken Leg Rice | 6 |
| 745 | Electric Rice Cooker Curry Beef Brisket Rice | 2 |
| 748 | Rice Cooker Tomato Rice | 4 |
| 750 | Rock Sugar Hunan Lotus Seed | 6 |
| 751 | Rock Sugar Poached Pear | 2 |
| 754 | Sago Dessert with Coconut Milk | 4 |
| 755 | Salmon Congee | 3 |
| 756 | Salt and Pepper Mantis Shrimp | 1 |
| 758 | Salt and Pepper Sesame Twists | 2 |
| 759 | Salt and Pepper Shiitake Mushrooms | 2 |
| 760 | Salt and Pepper Soft Fish Fritters | 3 |
| 762 | Salted Egg Custard Bun (Liu Sha Bao) | 1 |
| 764 | Salty Soy Milk | 2 |
| 772 | Savory Water Jiaozi | 1 |
| 778 | Scrambled Eggs with Onions | 2 |
| 779 | Seafood Congee | 3 |
| 786 | Seaweed and Tofu Soup | 2 |
| 787 | Seaweed Rice Soup | 3 |
| 795 | Shaanxi Cold Skin Noodles | 1 |
| 799 | Shandong Braised Lamb with Scallion Sauce | 4 |
| 800 | Shandong Braised Pork Belly | 3 |
| 803 | Shandong-Style Braised Tofu in Tomato Sauce | 1 |
| 807 | Shandong Milky Broth with Cattail Shoots | 5 |
| 809 | Shandong-Style Stir-Fried Cauliflower with Tomato | 2 |
| 811 | Shandong Sweet and Sour Carp | 3 |
| 813 | Shandong-Style Vinegar-Glazed Cabbage | 2 |
| 816 | Shanghai Braised Pork Belly | 3 |
| 817 | Shanghai Style Braised Pork Intestines | 7 |
| 818 | Shanghai Braised Pork with Tofu Knots | 1 |
| 819 | Shanghai Cold Noodles | 5 |
| 820 | Shanghai Crispy Fried Noodles | 3 |
| 823 | Shanghai Hundred Birds to the Phoenix (Chicken Terrine) | 5 |
| 825 | Shanghai-Style Poached Mutton | 4 |
| 830 | Shanghai Soup Noodles | 4 |
| 832 | Shanghai Spicy Minced Pork Noodles | 3 |
| 835 | Shanghai Sweet and Sour Pork Ribs | 3 |
| 840 | Shanghang Stir-Fried Preserved Radish | 3 |
| 841 | Shaoxing Three Fresh Delicacies | 2 |
| 845 | Shiitake & Egg Custard with No Yolk | 4 |
| 851 | Shrimp and Crab Roe Soup Dumplings | 2 |
| 855 | Shrimp Roe with Wild Rice Stem | 4 |
| 856 | Shrimp Siu Mai | 2 |
| 858 | Sichuan Agastache Crucian Carp | 1 |
| 860 | Sichuan Boiled Pork Kidneys | 3 |
| 864 | Sichuan Chili-Shredded Potato Slices | 4 |
| 866 | Sichuan Cold Noodles | 6 |
| 867 | Sichuan-Style Cold Pork Ears | 3 |
| 877 | Sichuan Pickled Vegetables | 5 |
| 880 | Sichuan Sliced Pork with Garlic Sauce | 2 |
| 885 | Sichuan Spicy Numb Jelly Noodles | 3 |
| 888 | Sichuan-Style Cold Tossed Chicken | 6 |
| 891 | Sichuan White Oil Sliced Liver | 3 |
| 892 | Signature Garlic Shrimp | 6 |
| 897 | Siu Mai Bao | 5 |
| 899 | Sizzling Eel Paste | 5 |
| 911 | Soft-Boiled Egg | 1 |
| 912 | Song Sao Fish Broth | 6 |
| 913 | Soup Dumplings | 4 |
| 919 | Spiced Five-Spice Pork Roll | 3 |
| 921 | Spicy Blood Curd & Beef Stew | 5 |
| 922 | Spicy Carved Potato Flowers | 5 |
| 935 | Sprite Lemon-Lime Soda | 3 |
| 940 | Steamed Chicken with Mushrooms Rice | 5 |
| 946 | Steamed Egg Custard with Minced Pork | 5 |
| 951 | Steamed Lamb with Rice Flour | 2 |
| 953 | Steamed Leavened Cake | 2 |
| 954 | Steamed Lotus Root with Rice Flour | 2 |
| 955 | Steamed Luffa with Garlic Sauce | 4 |
| 959 | Steamed Pork With Lotus Leaf | 2 |
| 961 | Steamed Pork Ribs with Sichuan Chili | 1 |
| 962 | Steamed Pork with Rice Flour | 2 |
| 972 | Steamed White Rice | 3 |
| 979 | Stir-Fried Celery & Shredded Pork | 2 |
| 981 | Stir-Fried Chicken Gizzards and Heart | 1 |
| 983 | Stir-Fried Chinese Mugwort | 2 |
| 984 | Stir-Fried Chinese Sausage with Garlic Chives | 1 |
| 988 | Stir-Fried Crab Roe | 5 |
| 991 | Stir-Fried Cucumber With Sliced Pork | 4 |
| 992 | Stir-Fried Eel Fillets | 2 |
| 993 | Stir-Fried Eggs with Chinese Chives | 1 |
| 995 | Stir-Fried Hongshan Cabbage with Cured Pork | 1 |
| 998 | Stir-Fried Lotus Root Slices | 2 |
| 999 | Stir-Fried Malan Herb | 1 |
| 1005 | Stir-Fried Pork with Garlic Scapes | 1 |
| 1009 | Stir-fried Shredded Pork with Pickled Mustard | 2 |
| 1010 | Stir-Fried Sliced Pork with Chinese Yam | 1 |
| 1016 | Stir-Fried Rice Noodles | 3 |
| 1017 | Stir-Fried River Shrimp with Chinese Chives | 1 |
| 1018 | Stir-Fried Seasonal Vegetables | 1 |
| 1023 | Stir-Fried Smoked Tofu with Celery | 2 |
| 1026 | Stir-Fried Soybean Sprouts | 3 |
| 1027 | Stir-Fried Soybean Sprouts With Vermicelli | 1 |
| 1030 | Stir-Fried Sweet Potato Greens | 1 |
| 1034 | Stir-Fried Water Spinach Stems with Chili | 3 |
| 1038 | Suan Cai Ramen (Pickled Cabbage) | 3 |
| 1042 | Suzhou Style Large Wontons | 4 |
| 1044 | Sweet and Sour Lotus Root | 2 |
| 1046 | Sweet Fermented Rice Ball Soup | 2 |
| 1049 | Sweet Potato Congee | 2 |
| 1053 | Sweet Soy Milk | 2 |
| 1054 | Sweet Taro with Osmanthus | 2 |
| 1056 | Taiwanese Gua Bao (Pig-in-a-Bun) | 1 |
| 1058 | Tamarind Juice | 3 |
| 1061 | Taro Ball & Grass Jelly Dessert | 5 |
| 1064 | Tea Eggs | 1 |
| 1066 | Tea-Scented Shrimp | 4 |
| 1067 | Teochew Rice Noodle Soup | 1 |
| 1068 | Thirteen-Spice Crawfish | 1 |
| 1071 | Three-Dice Vegetable Buns | 5 |
| 1074 | Tofu with Crab Roe | 6 |
| 1075 | Tofu Pudding (Tofu Fa) | 4 |
| 1077 | Tofu Stuffed with Shrimp Paste | 5 |
| 1079 | Tomato and Egg Over Rice | 1 |
| 1081 | Tomato Gravy Noodles | 1 |
| 1084 | Traditional Sweet and Sour Pork Ribs | 2 |
| 1091 | Vinegar-Marinated Jellyfish Heads | 1 |
| 1092 | Vinegar and Pepper Fish Soup | 2 |
| 1123 | Wucheng Spiced Soy Curd | 1 |
| 1125 | Wuhan Dry Mixed Noodles | 1 |
| 1128 | Wuhu Shrimp Roe Noodles | 1 |
| 1134 | Xi'an White Soup Mutton | 2 |
| 1135 | Xianghe-Style Meat Pie | 2 |
| 1136 | Xiangxi Bandit Chicken | 4 |
| 1138 | Xiangxi Cured Beef | 2 |
| 1141 | Xiangxi Sour Meat | 2 |
| 1143 | Xiangyang Spicy Beef Rice Noodles | 3 |
| 1145 | Xiaogan Rice Wine | 6 |
| 1148 | Xinjiang Big Plate Chicken | 4 |
| 1151 | Xinjiang Cannonball Noodles | 5 |
| 1152 | Xinjiang Big Plate Chicken with Noodles | 2 |
| 1156 | Xinjiang Hand-Grabbed Rice | 1 |
| 1158 | Xinjiang Lamb Braised Flatbread | 3 |
| 1161 | Xinjiang Lamb Skewers | 1 |
| 1163 | Xinjiang Naan Bread | 1 |
| 1164 | Xinjiang Nut Bar (Maran Tang) | 5 |
| 1166 | Xinjiang Style Sizzling Tripe Platter | 1 |
| 1167 | Xinjiang Spiced Lamb Offal | 4 |
| 1168 | Xinjiang Spicy Cucumber Salad | 2 |
| 1169 | Xinjiang Spicy Lamb Trotters | 4 |
| 1170 | Xinjiang Spicy Numbing Chicken | 4 |
| 1171 | Xinjiang Spicy Stir-Fried Rice Noodles | 6 |
| 1172 | Xinjiang Thin-Crust Lamb Dumplings | 1 |
| 1175 | Yangcheng Lake Hairy Crabs | 2 |
| 1176 | Yangzhi Ganlu Mango Dessert | 3 |
| 1177 | Yangzhou Dry Mixed Noodles | 2 |
| 1178 | Yangzhou Fried Rice | 2 |
| 1180 | Ye Er Ba (Leaf-Wrapped Rice Cake) | 5 |
| 1183 | Yibin Ranmian (Dry-Tossed Noodles) | 5 |
| 1185 | Yizi Rice Cake | 4 |
| 1190 | You Tiao | 2 |
| 1191 | Yunnan Bean-Steamed Rice | 4 |
| 1193 | Yunnan Dipping Sauce Tilapia | 5 |
| 1194 | Yunnan Dried Beef | 1 |
| 1195 | Yunnan Grilled Rice Cakes | 3 |
| 1196 | Yunnan Milk Fan (Rushan) | 5 |
| 1197 | Yunnan Pea Jelly | 2 |
| 1198 | Yunnan Pineapple Rice | 1 |
| 1199 | Yunnan Rescue Bread with Sour Soup | 1 |
| 1201 | Yunnan Small Pot Rice Noodles | 1 |
| 1204 | Yuxiang Eggplant | 1 |
| 1205 | Yuxiang Eggplant Patties | 2 |
| 1206 | Yu Xiang Rou Si | 1 |
| 1208 | Zhān Dōubāo (Sticky Bean Dumplings) | 6 |
| 1210 | Zhenjiang Preserved Pork Terrine | 1 |
| 1211 | Zhong Dumplings | 1 |
| 1212 | Zhonghe Medicinal Bird Soup | 2 |
| 1213 | Zhou Hei Ya Spiced Duck | 3 |
| 1216 | Zunyi Mutton Rice Noodles | 3 |
| 518 | 济南油旋 | 4 |
| 519 | 精武鸭脖 | 2 |

## 三、336 道整菜异常逐道缺口数

> 缺口数 = 该菜「无正确图待来源」槽位数。整菜异常清单 336 道 = 整菜异常备注行抠出 339 号 − 3 个误抠（302 水印"302小厨房"、404"源图404"、932"属932"串料号）+ 补入漏记的 batch26/27 占位菜号。有 7 道（518/519/520/524/526/529/537）在 batch26/27 用菜名占位，缺口按菜名匹配计。

| 菜号 | 菜名 | 总槽位 | 缺口数 | 是否全卡死 |
|---:|---|---:|---:|---|
| 457 | 花雕醉鸡 Huadiao Wine Poached Chicken | 6 | 6 | 是 |
| 475 | 如意鸡 Hui Style Ruyi Chicken | 5 | 5 | 是 |
| 476 | 徽式炒面 Hui-Style Stir-Fried Noodles | 4 | 4 | 是 |
| 482 | 糊米酒 Humi Jiu (Baked Rice Wine) | 3 | 3 | 是 |
| 485 | 湖南米粉 Hunan Rice Noodles | 5 | 4 |  |
| 489 | 酸辣鸭掌 Hunan-Style Sour and Spicy Duck Feet | 4 | 4 | 是 |
| 494 | 酸豆角炒肉 | 4 | 4 | 是 |
| 499 | 子龙脱袍 Hunan Zilong Depao (Eel & Pork Skin) | 2 | 2 | 是 |
| 518 | 济南油旋 | 6 | 4 | 是 |
| 519 | 精武鸭脖 | 5 | 2 | 是 |
| 520 | 靖远羊羔肉 | 4 | 2 |  |
| 524 | 发丝百叶 | 5 | 5 | 是 |
| 526 | 葛粉圆子 | 4 | 3 |  |
| 529 | 腊八粥 | 4 | 3 |  |
| 537 | 老干妈炒肉 | 5 | 3 |  |
| 547 | 老奶洋芋 Lao Nai Mashed Potatoes | 3 | 3 | 否 |
| 554 | 柠檬水 Lemon Water | 2 | 2 | 是 |
| 560 | 丽江腊排骨 | 2 | 2 | 是 |
| 561 | 浏阳蒸菜 | 5 | 5 | 是 |
| 566 | 龙抄手 | 5 | 5 | 是 |
| 572 | 莲子百合粥 | 2 | 2 | 是 |
| 573 | 莲子百合糖水 | 6 | 4 | 是 |
| 581 | Lychee-Rose Punch | 4 | 4 | 是 |
| 586 | Mapo Tofu | 5 | 5 | 是 |
| 588 | Mashed Purple Sweet Potato | 3 | 3 | 是 |
| 593 | Miancha (Savory Millet Porridge) | 7 | 7 | 是 |
| 594 | Mianxianhu (Min Nan Thin Noodle Soup) | 6 | 6 | 是 |
| 595 | Mianyang Rice Noodles | 4 | 4 | 是 |
| 596 | Mianyang Triple Steamed Dish | 4 | 4 | 是 |
| 601 | Mineral Water | 3 | 3 | 是 |
| 608 | Mung Bean Paste | 4 | 4 | 是 |
| 614 | Nanjing Duck Blood and Vermicelli Soup | 5 | 4 | 是 |
| 615 | Nanjing Pan-Fried Liver | 4 | 4 | 是 |
| 625 | Northeast Braised Assorted Medley | 2 | 2 | 是 |
| 628 | Northeast Cabbage Rice Wraps | 3 | 3 | 是 |
| 630 | Northeast Crudités with Soy Bean Paste | 3 | 3 | 是 |
| 632 | Northeast One-Pot Stew with Cornbread | 7 | 4 |  |
| 635 | Northeast Pickled Cabbage and Pork Belly | 3 | 3 | 是 |
| 640 | Northeast Soy-Braised Pork Ribs | 2 | 2 | 是 |
| 643 | Northeast Tomato Beef Brisket Soup | 1 | 1 | 是 |
| 645 | Northeastern Braised Pork with Glass Noodles | 1 | 1 | 是 |
| 648 | Northwest Braised Lamb with Potatoes | 3 | 2 | 是 |
| 649 | Northwest Buckwheat Hele Noodles | 5 | 5 | 否 |
| 650 | Northwest Lamb Pan-Fried Bread | 4 | 4 | 是 |
| 651 | Northwestern Beef Noodle Flakes Soup | 2 | 2 | 是 |
| 653 | Oil-Splashed Noodles | 3 | 3 | 是 |
| 654 | Okra and Tofu Salad | 3 | 3 | 是 |
| 657 | Old Hen Chicken Soup | 2 | 1 |  |
| 659 | Oolong Tea | 5 | 5 | 是 |
| 666 | Oyster Omelet | 4 | 4 | 是 |
| 668 | Oyster & Tofu Soup | 2 | 2 | 是 |
| 669 | Pan-Fried Beef Buns | 4 | 4 | 是 |
| 674 | Pan-Fried Tofu | 3 | 3 | 是 |
| 679 | Paper-Thin Spiced Beef | 3 | 3 | 否 |
| 681 | Peanut & Pork Trotter Soup | 3 | 2 |  |
| 682 | Peanut Sweet Soup | 1 | 1 | 是 |
| 684 | Peking Braised Pork Trotter | 4 | 4 | 是 |
| 686 | Peking-Style Shredded Pork in Sweet Bean Sauce | 4 | 3 | 是 |
| 688 | Peking Style Roasted Lamb | 3 | 3 | 是 |
| 689 | Pepper Meat Flatbread | 3 | 2 | 是 |
| 690 | Shanghai Pickled Vegetable & Yellow Croaker Soup | 3 | 3 | 否 |
| 693 | Pine Nut Fish Roe Stir-fry | 2 | 2 | 是 |
| 694 | Pineapple Bread | 3 | 3 | 是 |
| 695 | Pineapple Bun With Butter | 2 | 2 | 是 |
| 697 | Sweet and Sour Pork Ribs with Plum | 4 | 3 | 否 |
| 698 | Plum Wine Spritzer | 3 | 3 | 是 |
| 699 | Poached Chicken Breast | 2 | 2 | 否 |
| 700 | Poached Duck | 5 | 4 | 是 |
| 705 | Pork Aorta Slices | 7 | 6 | 是 |
| 709 | Shrimp Chips | 4 | 4 | 是 |
| 710 | Dish Grandma Preserved Vegetable Scramble | 5 | 4 |  |
| 713 | Private House Style Clay Pot Rice | 3 | 2 |  |
| 716 | Private House Style Steamed Chicken | 3 | 2 |  |
| 718 | Private House Style Tomato Beef Brisket | 2 | 1 |  |
| 722 | Qianjiang Crayfish | 5 | 4 |  |
| 728 | Qingyan Braised Tofu | 1 | 1 | 是 |
| 730 | Quanzhou Braised Noodle Soup | 5 | 4 | 是 |
| 731 | Quanzhou Spring Rolls | 4 | 4 | 是 |
| 732 | Ququ (Xinjiang Pasta) | 7 | 7 | 是 |
| 733 | Red Bean Double-Layer Steamed Milk | 3 | 3 | 是 |
| 734 | Red Bean Paste Bun | 4 | 4 | 是 |
| 737 | Red Date and Longan Congee | 4 | 4 | 是 |
| 739 | Min-Style Eel with Red Fermented Rice | 3 | 3 | 是 |
| 740 | Min-Style Pork with Red Fermented Rice | 4 | 4 | 是 |
| 744 | Rice Cooker Chicken Leg Rice | 6 | 6 | 是 |
| 745 | Electric Rice Cooker Curry Beef Brisket Rice | 5 | 3 | 是 |
| 748 | Rice Cooker Tomato Rice | 6 | 6 | 是 |
| 750 | Rock Sugar Hunan Lotus Seed | 6 | 6 | 是 |
| 751 | Rock Sugar Poached Pear | 4 | 2 | 是 |
| 754 | Sago Dessert with Coconut Milk | 5 | 5 | 是 |
| 755 | Salmon Congee | 5 | 5 | 是 |
| 756 | Salt and Pepper Mantis Shrimp | 3 | 2 | 是 |
| 758 | Salt and Pepper Sesame Twists | 3 | 3 | 是 |
| 759 | Salt and Pepper Shiitake Mushrooms | 2 | 2 | 是 |
| 760 | Salt and Pepper Soft Fish Fritters | 4 | 4 | 是 |
| 762 | Salted Egg Custard Bun (Liu Sha Bao) | 3 | 3 | 是 |
| 764 | Salty Soy Milk | 3 | 3 | 是 |
| 772 | Savory Water Jiaozi | 4 | 3 | 是 |
| 775 | Scallion Pancake | 4 | 2 |  |
| 778 | Scrambled Eggs with Onions | 3 | 3 | 是 |
| 779 | Seafood Congee | 5 | 5 | 是 |
| 786 | Seaweed and Tofu Soup | 3 | 3 | 是 |
| 787 | Seaweed Rice Soup | 3 | 3 | 是 |
| 794 | Shaanxi Coarse Grain Polenta (Jiao Tuan) | 4 | 3 |  |
| 795 | Shaanxi Cold Skin Noodles | 1 | 1 | 是 |
| 796 | Shaanxi Hand-Pulled Noodles with Hot Oil | 4 | 1 |  |
| 799 | Shandong Braised Lamb with Scallion Sauce | 6 | 6 | 是 |
| 800 | Shandong Braised Pork Belly | 4 | 4 | 是 |
| 803 | Shandong-Style Braised Tofu in Tomato Sauce | 1 | 1 | 是 |
| 807 | Shandong Milky Broth with Cattail Shoots | 5 | 5 | 是 |
| 809 | Shandong-Style Stir-Fried Cauliflower with Tomato | 2 | 2 | 是 |
| 811 | Shandong Sweet and Sour Carp | 4 | 4 | 是 |
| 812 | Shandong-Style Tomato Egg Drop Soup | 3 | 2 |  |
| 813 | Shandong-Style Vinegar-Glazed Cabbage | 2 | 2 | 是 |
| 816 | Shanghai Braised Pork Belly | 6 | 6 | 是 |
| 817 | Shanghai Style Braised Pork Intestines | 7 | 7 | 是 |
| 818 | Shanghai Braised Pork with Tofu Knots | 2 | 2 | 是 |
| 819 | Shanghai Cold Noodles | 5 | 5 | 是 |
| 820 | Shanghai Crispy Fried Noodles | 4 | 4 | 是 |
| 823 | Shanghai Hundred Birds to the Phoenix (Chicken Terrine) | 5 | 5 | 是 |
| 825 | Shanghai-Style Poached Mutton | 6 | 6 | 是 |
| 828 | Shanghai Scallion Oil Noodles | 4 | 3 |  |
| 830 | Shanghai Soup Noodles | 4 | 4 | 是 |
| 832 | Shanghai Spicy Minced Pork Noodles | 6 | 6 | 是 |
| 835 | Shanghai Sweet and Sour Pork Ribs | 4 | 4 | 是 |
| 837 | Shanghai Xiaolongbao | 5 | 3 |  |
| 838 | Shanghai Yellow Croaker Noodles | 6 | 4 |  |
| 840 | Shanghang Stir-Fried Preserved Radish | 3 | 3 | 是 |
| 841 | Shaoxing Three Fresh Delicacies | 4 | 4 | 是 |
| 845 | Shiitake & Egg Custard with No Yolk | 4 | 4 | 是 |
| 851 | Shrimp and Crab Roe Soup Dumplings | 3 | 3 | 是 |
| 855 | Shrimp Roe with Wild Rice Stem | 4 | 4 | 是 |
| 856 | Shrimp Siu Mai | 3 | 3 | 是 |
| 858 | Sichuan Agastache Crucian Carp | 1 | 1 | 是 |
| 860 | Sichuan Boiled Pork Kidneys | 4 | 4 | 是 |
| 864 | Sichuan Chili-Shredded Potato Slices | 4 | 4 | 是 |
| 866 | Sichuan Cold Noodles | 6 | 6 | 是 |
| 867 | Sichuan-Style Cold Pork Ears | 4 | 4 | 是 |
| 877 | Sichuan Pickled Vegetables | 5 | 5 | 是 |
| 880 | Sichuan Sliced Pork with Garlic Sauce | 4 | 3 | 是 |
| 885 | Sichuan Spicy Numb Jelly Noodles | 4 | 4 | 是 |
| 888 | Sichuan-Style Cold Tossed Chicken | 6 | 6 | 是 |
| 891 | Sichuan White Oil Sliced Liver | 3 | 3 | 是 |
| 892 | Signature Garlic Shrimp | 6 | 6 | 是 |
| 897 | Siu Mai Bao | 5 | 5 | 是 |
| 899 | Sizzling Eel Paste | 5 | 5 | 是 |
| 909 | Smooth Egg Beef Congee | 4 | 3 |  |
| 911 | Soft-Boiled Egg | 3 | 1 | 是 |
| 912 | Song Sao Fish Broth | 6 | 6 | 是 |
| 913 | Soup Dumplings | 6 | 6 | 是 |
| 919 | Spiced Five-Spice Pork Roll | 3 | 3 | 是 |
| 921 | Spicy Blood Curd & Beef Stew | 6 | 6 | 是 |
| 922 | Spicy Carved Potato Flowers | 5 | 5 | 是 |
| 935 | Sprite Lemon-Lime Soda | 3 | 3 | 是 |
| 939 | Steamed Chicken Breast | 6 | 5 |  |
| 940 | Steamed Chicken with Mushrooms Rice | 6 | 6 | 是 |
| 941 | Steamed Chicken with Cordyceps Flowers | 3 | 2 |  |
| 946 | Steamed Egg Custard with Minced Pork | 5 | 5 | 是 |
| 951 | Steamed Lamb with Rice Flour | 4 | 4 | 是 |
| 953 | Steamed Leavened Cake | 3 | 3 | 是 |
| 954 | Steamed Lotus Root with Rice Flour | 3 | 3 | 是 |
| 955 | Steamed Luffa with Garlic Sauce | 4 | 4 | 是 |
| 959 | Steamed Pork With Lotus Leaf | 2 | 2 | 是 |
| 961 | Steamed Pork Ribs with Sichuan Chili | 3 | 2 | 是 |
| 962 | Steamed Pork with Rice Flour | 5 | 4 | 是 |
| 966 | Steamed Scallops with Garlic and Vermicelli | 5 | 3 |  |
| 972 | Steamed White Rice | 3 | 3 | 是 |
| 973 | Steamed Wuchang Fish | 6 | 5 |  |
| 974 | Sticky Rice Lotus Root in Honey Syrup | 5 | 2 |  |
| 975 | Stinky Tofu | 5 | 4 |  |
| 976 | Stir-Fried Beef with Onions | 4 | 3 |  |
| 978 | Stir-Fried Cauliflower & Pork | 3 | 1 |  |
| 979 | Stir-Fried Celery & Shredded Pork | 3 | 3 | 是 |
| 980 | Stir-Fried Celtuce | 3 | 2 |  |
| 981 | Stir-Fried Chicken Gizzards and Heart | 5 | 3 | 是 |
| 983 | Stir-Fried Chinese Mugwort | 2 | 2 | 是 |
| 984 | Stir-Fried Chinese Sausage with Garlic Chives | 3 | 2 | 是 |
| 985 | Stir-Fried Chinese Yam | 4 | 3 |  |
| 988 | Stir-Fried Crab Roe | 5 | 5 | 是 |
| 989 | Stir-Fried Cucumber Slices | 3 | 2 |  |
| 990 | Stir-Fried Cucumber With Scrambled Eggs | 6 | 4 |  |
| 991 | Stir-Fried Cucumber With Sliced Pork | 4 | 4 | 是 |
| 992 | Stir-Fried Eel Fillets | 3 | 3 | 是 |
| 993 | Stir-Fried Eggs with Chinese Chives | 2 | 2 | 是 |
| 994 | Stir-Fried Fresh Razor Clams | 4 | 2 |  |
| 995 | Stir-Fried Hongshan Cabbage with Cured Pork | 3 | 2 | 是 |
| 996 | Stir-Fried Instant Noodles | 4 | 3 |  |
| 997 | Stir-Fried King Oyster Mushrooms | 2 | 1 |  |
| 998 | Stir-Fried Lotus Root Slices | 3 | 3 | 是 |
| 999 | Stir-Fried Malan Herb | 1 | 1 | 是 |
| 1000 | Stir-Fried Mushrooms and Greens | 2 | 0 |  |
| 1005 | Stir-Fried Pork with Garlic Scapes | 2 | 2 | 是 |
| 1007 | Stir-Fried Pork Liver | 5 | 4 |  |
| 1008 | Stir-Fried Pork With Lotus Root | 3 | 2 |  |
| 1009 | Stir-fried Shredded Pork with Pickled Mustard | 4 | 4 | 是 |
| 1010 | Stir-Fried Sliced Pork with Chinese Yam | 3 | 2 | 是 |
| 1013 | Stir-Fried Pork with Mushrooms | 3 | 2 |  |
| 1016 | Stir-Fried Rice Noodles | 3 | 3 | 是 |
| 1017 | Stir-Fried River Shrimp with Chinese Chives | 2 | 2 | 是 |
| 1018 | Stir-Fried Seasonal Vegetables | 1 | 1 | 是 |
| 1019 | Stir-Fried Shredded Eel | 3 | 1 |  |
| 1020 | Stir-Fried Shredded Turnip | 2 | 1 |  |
| 1021 | Stir-Fried Shredded Vegetables | 3 | 2 |  |
| 1023 | Stir-Fried Smoked Tofu with Celery | 2 | 2 | 是 |
| 1024 | Stir-Fried Smoked Tofu with Chinese Chives | 2 | 0 |  |
| 1025 | Stir-Fried Snow Peas | 3 | 1 |  |
| 1026 | Stir-Fried Soybean Sprouts | 3 | 3 | 是 |
| 1027 | Stir-Fried Soybean Sprouts With Vermicelli | 3 | 2 | 是 |
| 1030 | Stir-Fried Sweet Potato Greens | 3 | 3 | 是 |
| 1031 | Stir-Fried Tenderloin Shreds | 5 | 4 |  |
| 1032 | Stir-Fried Tri-Order (Halal) | 6 | 3 |  |
| 1034 | Stir-Fried Water Spinach Stems with Chili | 3 | 3 | 是 |
| 1036 | Stir-Fried Zucchini | 1 | 0 |  |
| 1037 | Stir-Fried Zucchini and Eggs | 2 | 1 |  |
| 1038 | Suan Cai Ramen (Pickled Cabbage) | 3 | 3 | 是 |
| 1042 | Suzhou Style Large Wontons | 6 | 6 | 是 |
| 1043 | Suzhou-Style Pastries | 4 | 0 |  |
| 1044 | Sweet and Sour Lotus Root | 2 | 2 | 是 |
| 1046 | Sweet Fermented Rice Ball Soup | 3 | 3 | 是 |
| 1047 | Sweet Fermented Rice with Osmanthus | 3 | 2 |  |
| 1048 | Sweet Fried Lotus Root Rolls | 4 | 1 |  |
| 1049 | Sweet Potato Congee | 2 | 2 | 是 |
| 1050 | Sweet Red Bean Soup | 3 | 2 |  |
| 1053 | Sweet Soy Milk | 2 | 2 | 是 |
| 1054 | Sweet Taro with Osmanthus | 3 | 3 | 是 |
| 1056 | Taiwanese Gua Bao (Pig-in-a-Bun) | 3 | 3 | 是 |
| 1057 | Taizhou Shredded Tofu | 5 | 3 |  |
| 1058 | Tamarind Juice | 3 | 3 | 是 |
| 1059 | Tandoor-Grilled Lamb (Nang Keng Meat) | 3 | 2 |  |
| 1061 | Taro Ball & Grass Jelly Dessert | 5 | 5 | 是 |
| 1062 | Taro Congee | 2 | 1 |  |
| 1063 | Tea Art Taro Paste | 5 | 1 |  |
| 1064 | Tea Eggs | 2 | 2 | 是 |
| 1066 | Tea-Scented Shrimp | 5 | 5 | 是 |
| 1067 | Teochew Rice Noodle Soup | 2 | 2 | 是 |
| 1068 | Thirteen-Spice Crawfish | 4 | 2 | 是 |
| 1069 | Three Cup Chicken | 1 | 0 |  |
| 1070 | Three-Cup Duck | 5 | 4 |  |
| 1071 | Three-Dice Vegetable Buns | 5 | 5 | 是 |
| 1072 | Three-Julienne Cold Salad | 6 | 5 |  |
| 1073 | Tiger Skin Green Peppers | 2 | 1 |  |
| 1074 | Tofu with Crab Roe | 7 | 7 | 是 |
| 1075 | Tofu Pudding (Tofu Fa) | 4 | 4 | 是 |
| 1077 | Tofu Stuffed with Shrimp Paste | 5 | 5 | 是 |
| 1079 | Tomato and Egg Over Rice | 2 | 2 | 是 |
| 1081 | Tomato Gravy Noodles | 3 | 1 | 是 |
| 1082 | Tongan Braised Pork | 3 | 2 |  |
| 1083 | Traditional Spitted Lamb Kebabs | 3 | 0 |  |
| 1084 | Traditional Sweet and Sour Pork Ribs | 6 | 6 | 是 |
| 1085 | Tujia Sesame Sauce Pancake | 3 | 2 |  |
| 1086 | Amorpha Jellyfish Jelly (Tusun Dong) | 6 | 5 |  |
| 1087 | Vegetable Steamed Bun | 5 | 3 |  |
| 1091 | Vinegar-Marinated Jellyfish Heads | 3 | 2 | 是 |
| 1092 | Vinegar and Pepper Fish Soup | 4 | 3 | 是 |
| 1093 | Walnut Milk | 5 | 4 |  |
| 1094 | Wang Lao Ji Herbal Tea | 3 | 2 |  |
| 1095 | Wasabi-Packaged Napa Cabbage | 6 | 4 |  |
| 1096 | Water Chestnut Cake | 5 | 2 |  |
| 1097 | Water Chestnut Juice | 6 | 4 |  |
| 1098 | Water Chestnut and Sugarcane Drink | 2 | 0 |  |
| 1099 | Water Shield Shoots with Dried Shrimp | 3 | 2 |  |
| 1100 | Watercress and Pork Rib Soup | 3 | 1 |  |
| 1123 | Wucheng Spiced Soy Curd | 1 | 1 | 是 |
| 1124 | Wuhan Beef & Rice Skin Rolls | 2 | 1 |  |
| 1125 | Wuhan Dry Mixed Noodles | 4 | 2 | 是 |
| 1126 | Wuhan Rice Pancakes | 5 | 2 |  |
| 1127 | Wuhan Sanxian Bean Skin | 5 | 2 |  |
| 1128 | Wuhu Shrimp Roe Noodles | 6 | 2 | 是 |
| 1132 | Xi'an Gourd-Shaped Crispy Chicken | 2 | 0 |  |
| 1133 | Xi'an Lamb Paomo | 5 | 3 |  |
| 1134 | Xi'an White Soup Mutton | 5 | 4 | 是 |
| 1135 | Xianghe-Style Meat Pie | 2 | 2 | 是 |
| 1136 | Xiangxi Bandit Chicken | 4 | 4 | 是 |
| 1138 | Xiangxi Cured Beef | 3 | 3 | 是 |
| 1141 | Xiangxi Sour Meat | 7 | 5 | 是 |
| 1143 | Xiangyang Spicy Beef Rice Noodles | 5 | 5 | 是 |
| 1144 | Xiao Long Bao (Soup Dumplings) | 6 | 5 |  |
| 1145 | Xiaogan Rice Wine | 6 | 6 | 是 |
| 1147 | Xinjiang Baked Lamb Dumplings | 5 | 4 |  |
| 1148 | Xinjiang Big Plate Chicken | 4 | 4 | 是 |
| 1149 | Xinjiang Big Plate Fish | 4 | 3 |  |
| 1151 | Xinjiang Cannonball Noodles | 5 | 5 | 是 |
| 1152 | Xinjiang Big Plate Chicken with Noodles | 5 | 4 | 是 |
| 1153 | Xinjiang Fish-Shaped Noodles (Bo Yu Zi) | 2 | 1 |  |
| 1154 | Xinjiang Grand Plate Roast Goose | 4 | 3 |  |
| 1155 | Xinjiang Hand-Grabbed Lamb | 3 | 2 |  |
| 1156 | Xinjiang Hand-Grabbed Rice | 3 | 3 | 是 |
| 1157 | Xinjiang Jar Lamb | 6 | 4 |  |
| 1158 | Xinjiang Lamb Braised Flatbread | 4 | 4 | 是 |
| 1161 | Xinjiang Lamb Skewers | 1 | 1 | 是 |
| 1162 | Xinjiang Milk Tea | 6 | 5 |  |
| 1163 | Xinjiang Naan Bread | 3 | 3 | 是 |
| 1164 | Xinjiang Nut Bar (Maran Tang) | 5 | 5 | 是 |
| 1165 | Xinjiang Oil-Fried Mutton Noodles | 7 | 6 |  |
| 1166 | Xinjiang Style Sizzling Tripe Platter | 2 | 1 | 是 |
| 1167 | Xinjiang Spiced Lamb Offal | 5 | 5 | 是 |
| 1168 | Xinjiang Spicy Cucumber Salad | 2 | 2 | 是 |
| 1169 | Xinjiang Spicy Lamb Trotters | 4 | 4 | 是 |
| 1170 | Xinjiang Spicy Numbing Chicken | 6 | 5 | 是 |
| 1171 | Xinjiang Spicy Stir-Fried Rice Noodles | 6 | 6 | 是 |
| 1172 | Xinjiang Thin-Crust Lamb Dumplings | 3 | 2 | 是 |
| 1173 | Xuanwei Cured Ham | 5 | 4 |  |
| 1175 | Yangcheng Lake Hairy Crabs | 3 | 3 | 是 |
| 1176 | Yangzhi Ganlu Mango Dessert | 5 | 5 | 是 |
| 1177 | Yangzhou Dry Mixed Noodles | 3 | 3 | 是 |
| 1178 | Yangzhou Fried Rice | 5 | 4 | 是 |
| 1179 | Yangzhou Scalded Tofu Shreds | 4 | 2 |  |
| 1180 | Ye Er Ba (Leaf-Wrapped Rice Cake) | 5 | 5 | 是 |
| 1183 | Yibin Ranmian (Dry-Tossed Noodles) | 5 | 5 | 是 |
| 1185 | Yizi Rice Cake | 4 | 4 | 是 |
| 1186 | Yogurt Glutinous Rice Dumpling | 3 | 1 |  |
| 1189 | You Ta Zi | 3 | 2 |  |
| 1190 | You Tiao | 2 | 2 | 是 |
| 1191 | Yunnan Bean-Steamed Rice | 5 | 5 | 是 |
| 1193 | Yunnan Dipping Sauce Tilapia | 6 | 6 | 是 |
| 1194 | Yunnan Dried Beef | 5 | 5 | 是 |
| 1195 | Yunnan Grilled Rice Cakes | 3 | 3 | 是 |
| 1196 | Yunnan Milk Fan (Rushan) | 5 | 5 | 是 |
| 1197 | Yunnan Pea Jelly | 2 | 2 | 是 |
| 1198 | Yunnan Pineapple Rice | 4 | 3 | 是 |
| 1199 | Yunnan Rescue Bread with Sour Soup | 5 | 2 | 是 |
| 1201 | Yunnan Small Pot Rice Noodles | 3 | 2 | 是 |
| 1203 | Yunnan Wild Mushroom Hot Pot | 5 | 4 |  |
| 1204 | Yuxiang Eggplant | 3 | 2 | 是 |
| 1205 | Yuxiang Eggplant Patties | 6 | 4 | 是 |
| 1206 | Yu Xiang Rou Si | 1 | 1 | 是 |
| 1207 | Zha Jiang Mian | 6 | 3 |  |
| 1208 | Zhān Dōubāo (Sticky Bean Dumplings) | 6 | 6 | 是 |
| 1209 | Zhang Fei Spiced Beef | 4 | 3 |  |
| 1210 | Zhenjiang Preserved Pork Terrine | 1 | 1 | 是 |
| 1211 | Zhong Dumplings | 6 | 4 | 是 |
| 1212 | Zhonghe Medicinal Bird Soup | 2 | 2 | 是 |
| 1213 | Zhou Hei Ya Spiced Duck | 4 | 4 | 是 |
| 1214 | Zhoucun Crispy Sesame Cake | 5 | 2 |  |
| 1215 | Zucchini and Egg Pancake | 1 | 0 |  |
| 1216 | Zunyi Mutton Rice Noodles | 4 | 4 | 是 |

## 四、图归别步候选源表（终判 sN 但处置为无正确图待来源）

> 共 227 行（任务书记载 226 行，本表按终判步号≠本槽逐行复算得 227，差 1 行疑因某行终判步号带括号附注，全量列出不删减）。这些图真实属于别步，可作对应槽的源，本槽仍缺新图。

| 菜号 | 菜名 | 本行槽位 | 本图真实步号 | 可作源 |
|---:|---|---|---|---|
| 8 | 空气炸锅辣子鸡 | s3 | s2 | s2 |
| 10 | 空气炸锅烤鸡翅 | s4 | s2 | s2 |
| 40 | 奶油炸糕 | s4 | s3 | s3 |
| 44 | 北京豆汁儿 | s2 | s1 | s1 |
| 45 | 烧羊肉 | s5 | s4 | s4 |
| 45 | 烧羊肉 | s6 | s4 | s4 |
| 45 | 烧羊肉 | s7 | s4 | s4 |
| 51 | 抓炒鱼片 | s3 | s5 | s5 |
| 52 | 抓炒里脊 | s3 | s4 | s4 |
| 52 | 抓炒里脊 | s5 | s6 | s6 |
| 54 | 番茄鸡蛋面 | s3 | s2 | s2 |
| 54 | 番茄鸡蛋面 | s5 | s4 | s4 |
| 55 | 碧螺虾仁 | s5 | s4 | s4 |
| 61 | 白灼菜心 | s4 | s3 | s3 |
| 62 | 白灼花甲 | s3 | s4 | s4 |
| 65 | 血粑鸭 | s2 | s3 | s3 |
| 65 | 血粑鸭 | s4 | s5 | s5 |
| 72 | 博山豆腐箱 | s4 | s2 | s2 |
| 75 | 红烧牛肉 | s3 | s2 | s2 |
| 76 | 土豆牛腩 | s2 | s1 | s1 |
| 76 | 土豆牛腩 | s4 | s1 | s1 |
| 90 | 卤鸭翅 | s4 | s3 | s3 |
| 117 | 红烧鲴鱼 | s4 | s5 | s5 |
| 148 | 清蒸鲈鱼 | s2 | s5 | s5 |
| 201 | 砂锅豆腐煲 | s3 | s4 | s4 |
| 214 | 凉拌毛肚 | s3 | s5 | s5 |
| 221 | 蟹壳黄 | s2 | s4 | s4 |
| 224 | 鱼香脆皮鱼 | s2 | s3 | s3 |
| 225 | 溜肉段 | s3 | s2 | s2 |
| 242 | 孜然土豆片 | s3 | s4 | s4 |
| 242 | 孜然土豆片 | s5 | s6 | s6 |
| 244 | 咖喱牛腩 | s5 | s4 | s4 |
| 245 | 樟茶鸭子 | s3 | s5 | s5 |
| 272 | 干锅土豆片 | s3 | s1 | s1 |
| 272 | 干锅土豆片 | s5 | s4 | s4 |
| 273 | 鸭血 | s2 | s3 | s3 |
| 347 | 贵州肠旺面 | s1 | s2 | s2 |
| 347 | 贵州肠旺面 | s3 | s4 | s4 |
| 349 | 贵州糯米饭 | s4 | s3 | s3 |
| 356 | 锅烙 | s2 | s5 | s5 |
| 356 | 锅烙 | s3 | s5 | s5 |
| 356 | 锅烙 | s4 | s5 | s5 |
| 360 | 椰子鸡火锅 | s3 | s1 | s1 |
| 363 | 客家菜干煲 | s2 | s3 | s3 |
| 365 | 红焖猪肉 | s2 | s1 | s1 |
| 365 | 红焖猪肉 | s4 | s3 | s3 |
| 367 | 萝卜粄 | s2 | s3 | s3 |
| 369 | 客家猪脚姜 | s3 | s4 | s4 |
| 372 | 猪肚鸡 | s5 | s4 | s4 |
| 374 | 客家盆菜 | s5 | s3 | s3 |
| 375 | 老鼠粄 | s5 | s4 | s4 |
| 377 | 盐焗鸡爪 | s4 | s2 | s2 |
| 378 | 腌面 | s3 | s2 | s2 |
| 379 | 客家咸汤圆 | s3 | s5 | s5 |
| 380 | 薄饼 | s2 | s4 | s4 |
| 380 | 薄饼 | s3 | s4 | s4 |
| 382 | 开锅肉丸 | s3 | s1 | s1 |
| 382 | 开锅肉丸 | s4 | s1 | s1 |
| 383 | 客家咸鱼蒸肉饼 | s6 | s5 | s5 |
| 385 | 酿苦瓜 | s3 | s1 | s1 |
| 386 | 酿茄子 | s3 | s1 | s1 |
| 390 | 客家酿豆腐 | s3 | s2 | s2 |
| 390 | 客家酿豆腐 | s4 | s2 | s2 |
| 392 | 芋子包 | s4 | s2 | s2 |
| 392 | 芋子包 | s6 | s5 | s5 |
| 393 | 薯粉饺 | s1 | s2 | s2 |
| 396 | 客家黄酒鸡 | s3 | s4 | s4 |
| 398 | 清炖牛肉汤 | s3 | s2 | s2 |
| 403 | 红烧牛舌 | s1 | s2 | s2 |
| 404 | 清真黄焖鸡 | s4 | s3 | s3 |
| 408 | 栗子糕 | s3 | s1 | s1 |
| 409 | 清真凉拌牛肉 | s3 | s1 | s1 |
| 411 | 油香 | s6 | s7 | s7 |
| 415 | 羊蝎子 | s3 | s4 | s4 |
| 419 | 麻酱烧饼 | s4 | s2 | s2 |
| 419 | 麻酱烧饼 | s5 | s3 | s3 |
| 421 | 涮羊肉 | s2 | s1 | s1 |
| 423 | 芫爆散丹 | s4 | s5 | s5 |
| 424 | 醋溜木须 | s1 | s2 | s2 |
| 424 | 醋溜木须 | s3 | s4 | s4 |
| 426 | 韩包子 | s1 | s3 | s3 |
| 426 | 韩包子 | s2 | s5 | s5 |
| 426 | 韩包子 | s3 | s5 | s5 |
| 426 | 韩包子 | s4 | s6 | s6 |
| 426 | 韩包子 | s5 | s6 | s6 |
| 429 | 手作狮子头 | s4 | s2 | s2 |
| 430 | 杭州卤鸭 | s2 | s3 | s3 |
| 430 | 杭州卤鸭 | s5 | s3 | s3 |
| 430 | 杭州卤鸭 | s6 | s5 | s5 |
| 435 | 羊肉烩面 | s3 | s2 | s2 |
| 438 | 车仔面 | s1 | s2 | s2 |
| 440 | 家常凉菜 | s3 | s2 | s2 |
| 443 | 家常砂锅豆腐 | s5 | s3 | s3 |
| 443 | 家常砂锅豆腐 | s6 | s5 | s5 |
| 444 | 家常小馄饨 | s2 | s3 | s3 |
| 444 | 家常小馄饨 | s3 | s4 | s4 |
| 444 | 家常小馄饨 | s4 | s5 | s5 |
| 446 | 酸辣土豆丝 | s2 | s1 | s1 |
| 446 | 酸辣土豆丝 | s3 | s1 | s1 |
| 448 | 排骨萝卜汤 | s2 | s3 | s3 |
| 448 | 排骨萝卜汤 | s3 | s2 | s2 |
| 448 | 排骨萝卜汤 | s4 | s3 | s3 |
| 449 | 家常大盘鸡翅 | s3 | s4 | s4 |
| 449 | 家常大盘鸡翅 | s4 | s5 | s5 |
| 451 | 凉拌西兰花 House-Style Chilled Broccoli | s1 | s2 | s2 |
| 451 | 凉拌西兰花 | s3 | s4 | s4 |
| 451 | 凉拌西兰花 | s4 | s3 | s3 |
| 452 | 凉拌菠菜 | s4 | s6 | s6 |
| 452 | 凉拌菠菜 | s5 | s6 | s6 |
| 452 | 凉拌菠菜 | s6 | s7 | s7 |
| 453 | 凉拌腐竹 House-Style Cold Dried Tofu Skin | s1 | s4 | s4 |
| 453 | 凉拌腐竹 | s2 | s4 | s4 |
| 453 | 凉拌腐竹 | s3 | s4 | s4 |
| 455 | 口水鸡 | s2 | s1 | s1 |
| 455 | 口水鸡 | s4 | s3 | s3 |
| 456 | 凉拌鸡丝 | s3 | s4 | s4 |
| 459 | 淮扬鲫鱼奶汤 Huaiyang Bream in Spicy Broth | s1 | s2 | s2 |
| 459 | 淮扬鲫鱼奶汤 | s2 | s1 | s1 |
| 459 | 淮扬鲫鱼奶汤 | s3 | s2 | s2 |
| 459 | 淮扬鲫鱼奶汤 | s4 | s3 | s3 |
| 459 | 淮扬鲫鱼奶汤 | s5 | s3 | s3 |
| 460 | 淮扬藕粉圆子 Huaiyang Lotus Root Dumplings | s1 | s2 | s2 |
| 460 | 淮扬藕粉圆子 | s2 | s1 | s1 |
| 460 | 淮扬藕粉圆子 | s3 | s2 | s2 |
| 464 | 黄山烧饼 | s2 | s3 | s3 |
| 466 | 花溪牛肉粉 | s3 | s6 | s6 |
| 468 | 湖北藕夹 Hubei Lotus Root Fritters | s1 | s4 | s4 |
| 468 | 湖北藕夹 | s2 | s4 | s4 |
| 469 | 珍珠丸子 | s4 | s5 | s5 |
| 469 | 珍珠丸子 | s5 | s6 | s6 |
| 470 | 烧梅 | s2 | s3 | s3 |
| 470 | 烧梅 | s7 | s1 | s1 |
| 473 | 惠安地瓜粉团 | s4 | s3 | s3 |
| 474 | 毛豆腐 | s4 | s3 | s3 |
| 477 | 红煨土鸡 | s3 | s1 | s1 |
| 477 | 红煨土鸡 | s4 | s3 | s3 |
| 477 | 红煨土鸡 | s5 | s3 | s3 |
| 478 | 徽州馃 | s2 | s4 | s4 |
| 483 | 豆豉辣椒炒肉 Hunan Fermented Black Bean and Chili Pork | s1 | s4 | s4 |
| 485 | 湖南米粉 | s3 | s2 | s2 |
| 486 | 湖南腊肉炒笋 | s3 | s4 | s4 |
| 487 | 酸辣鸡胗 | s5 | s1 | s1 |
| 490 | 酱板鸭 | s3 | s5 | s5 |
| 490 | 酱板鸭 | s4 | s5 | s5 |
| 496 | 三套鸭 | s3 | s2 | s2 |
| 498 | 糖油粑粑 | s3 | s2 | s2 |
| 500 | 糊汤粉 | s2 | s4 | s4 |
| 547 | 老奶洋芋 | s2 | s1 | s1 |
| 549 | 深夜辣油拌面 Late-Night Chili Oil Noodles | s1 | s2 | s2 |
| 549 | 深夜辣油拌面 | s4 | s3 | s3 |
| 556 | 蚝油生菜 | s2 | s1 | s1 |
| 556 | 蚝油生菜 | s3 | s2 | s2 |
| 556 | 蚝油生菜 | s6 | s4 | s4 |
| 557 | 李鸿章杂烩 | s3 | s1 | s1 |
| 562 | 糯米鸡 | s5 | s4 | s4 |
| 562 | 糯米鸡 | s6 | s4 | s4 |
| 589 | Masterpiece Tofu Shreds Soup | s4 | s1 | s1 |
| 591 | Matsutake Mushroom Chicken Stew | s2 | s1 | s1 |
| 649 | Northwest Buckwheat Hele Noodles | s4 | s2 | s2 |
| 676 | Pan-Seared Yellow Croaker | s2 | s1 | s1 |
| 678 | Papaya Crucian Carp Soup | s4 | s1 | s1 |
| 679 | Paper-Thin Spiced Beef | s2 | s1 | s1 |
| 690 | Shanghai Pickled Vegetable & Yellow Croaker Soup | s5 | s1 | s1 |
| 697 | Sweet and Sour Pork Ribs with Plum | s2 | s4 | s4 |
| 699 | Poached Chicken Breast | s1 | s4 | s4 |
| 707 | Pork Steamed Buns with Preserved Vegetables | s1 | s4 | s4 |
| 708 | Portuguese Egg Tart | s1 | s2 | s2 |
|  | 冰红茶 | s1 | 无正确图 | s3 |
|  | 嘉兴粽子 | s1 | s2 | s2 |
|  | 靖远羊羔肉 | s1 | 无正确图 | s2 |
|  | 破酥包 | s1 | s3 | s3 |
|  | 昆明豆花米线 | s1 | 无正确图 | s4 |
|  | 腊八粥 | s1 | s2 | s2 |
|  | 赖汤圆 | s1 | s3 | s3 |
|  | 羊肉萝卜汤 | s1 | s2 | s2 |
|  | 羊杂汤 | s1 | s3 | s3 |
|  | 羊蝎子火锅 | s1 | s2 | s2 |
|  | Winter Bamboo Shoot and Pork Stir-Fry | s1 | s3 | s3 |
|  | Winter Melon Stir-Fried with Dried Shrimp | s1 | s2 | s2 |
|  | White Cut Chicken | s12 | s13 | s13 |
|  | 煎饼果子 | s2 | s1 | s1 |
|  | 江津肉片 | s2 | s1 | s1 |
|  | 葱姜炒梭子蟹 | s2 | s1 | s1 |
|  | 精武鸭脖 | s2 | 无正确图 | s4 |
|  | 破酥包 | s2 | s3 | s3 |
|  | 昆明豆花米线 | s2 | s5 | s5 |
|  | Wenzheng Mountain Bamboo Shoots | s2 | s4 | s4 |
|  | West Lake Vinegar Fish | s2 | s1 | s1 |
|  | Winter Melon and Pork Rib Soup | s2 | s1 | s1 |
|  | Stir-Fried Wood Ear Mushrooms and Cabbage | s2 | s1 | s1 |
|  | 丁丁炒面 | s2 | s4 | s4 |
| 1 | 鲍鱼捞饭 | s2 | s1 | s1 |
|  | 萝卜烧肉 | s3 | s1 | s1 |
|  | 虾爆鳝面 | s3 | s1 | s1 |
|  | 焦圈 | s3 | s1 | s1 |
|  | 精武鸭脖 | s3 | 无正确图 | s4 |
|  | 绩溪炒粉丝 | s3 | 无正确图 | s4 |
|  | 兰州牛肉面 | s3 | s2 | s2 |
|  | 兰州拉面 | s3 | 无正确图 | s1 |
|  | West Lake Duckweed Soup | s3 | s4 | s4 |
|  | White Fungus Lotus Seed Soup | s3 | s1 | s1 |
|  | Wife Cake | s3 | s2 | s2 |
|  | Wine-Soaked Szechwan Pepper Vine | s3 | s2 | s2 |
|  | Winter Melon with Dried Shrimp | s3 | s2 | s2 |
|  | Winter Melon and Meatball Soup | s3 | s4 | s4 |
|  | Stir-Fried Wood Ear Mushrooms and Eggs | s3 | s2 | s2 |
|  | 丁丁炒面 | s3 | s4 | s4 |
| 1 | 空气炸锅五花肉 | s3 | s2 | s2 |
|  | 翡翠烧卖 | s4 | s5 | s5 |
|  | 嘉兴粽子 | s4 | s2 | s2 |
|  | 鸡仔饼 | s4 | s3 | s3 |
|  | 葛粉圆子 | s4 | s1 | s1 |
|  | 兰州拉面 | s4 | 无正确图 | s2 |
|  | Wild Mushroom Hot Pot | s4 | s1 | s1 |
| 1 | 艾窝窝 | s4 | s5 | s5 |
|  | 煎饼果子 | s5 | s4 | s4 |
|  | 江津肉片 | s5 | 无正确图 | s7 |
|  | 嘉兴粽子 | s5 | s3 | s3 |
|  | 济南油旋 | s5 | 无正确图 | s6 |
|  | 鸡仔饼 | s5 | s3 | s3 |
|  | 军屯锅盔 | s5 | s4 | s4 |
|  | Wenzheng Mountain Bamboo Shoots | s5 | s4 | s4 |
|  | Wenzhou Fish Cake | s5 | s4 | s4 |
|  | Wild Mushroom Hot Pot | s5 | s6 | s6 |
|  | 煎饼果子 | s6 | s4 | s4 |
|  | Wenzheng Mountain Bamboo Shoots | s6 | s4 | s4 |
| 1 | 鲍鱼捞饭 | s6 | s5 | s5 |
| 201 | 砂锅豆腐煲 | s6 | s5 | s5 |
| 203 | 砂锅白肉 | s2 | s3 | s3 |
| 203 | 砂锅白肉 | s4 | s5 | s5 |
| 204 | 清炖牛肋条 | s1 | s2 | s2 |
| 205 | 清炖狮子头 | s2 | s1 | s1 |
| 210 | 椰汁西米露 | s2 | s4 | s4 |
| 214 | 凉拌毛肚 | s4 | s2 | s2 |
| 215 | 凉拌土豆丝 | s3 | s2 | s2 |
| 221 | 蟹壳黄 | s5 | s4 | s4 |
| 222 | 脆皮炸子鸡 | s2 | s1 | s1 |
| 223 | 榴莲酥 | s4 | s3 | s3 |
| 225 | 溜肉段 | s4 | s2 | s2 |
| 238 | 水晶肘子 | s5 | s3 | s3 |
| 238 | 水晶肘子 | s6 | s4 | s4 |
| 239 | 孜然牛肉 | s3 | s4 | s4 |
| 240 | 孜然羊肉 | s2 | s4 | s4 |
| 1141 | Xiangxi Sour Meat | s4 | s2 | s2 |
| 1141 | Xiangxi Sour Meat | s6 | s3 | s3 |
| 1141 | Xiangxi Sour Meat | s7 | s2 | s2 |
| 1142 | Xiangxi Spicy Pickled Vegetables | s1 | s4 | s4 |
| 1142 | Xiangxi Spicy Pickled Vegetables | s2 | s4 | s4 |
| 1143 | Xiangyang Spicy Beef Rice Noodles | s2 | s1 | s1 |
| 1143 | Xiangyang Spicy Beef Rice Noodles | s5 | s4 | s4 |
| 1144 | Xiao Long Bao (Soup Dumplings) | s1 | s4 | s4 |
| 1144 | Xiao Long Bao (Soup Dumplings) | s2 | s4 | s4 |
| 1144 | Xiao Long Bao (Soup Dumplings) | s3 | s4 | s4 |
| 1144 | Xiao Long Bao (Soup Dumplings) | s5 | s4 | s4 |
| 1144 | Xiao Long Bao (Soup Dumplings) | s6 | s4 | s4 |
| 1147 | Xinjiang Baked Lamb Dumplings | s5 | s2 | s2 |
| 1152 | Xinjiang Big Plate Chicken with Noodles | s2 | s1 | s1 |
| 1152 | Xinjiang Big Plate Chicken with Noodles | s4 | s5 | s5 |
| 1154 | Xinjiang Grand Plate Roast Goose | s2 | s3 | s3 |
| 1155 | Xinjiang Hand-Grabbed Lamb | s1 | s2 | s2 |
| 1155 | Xinjiang Hand-Grabbed Lamb | s4 | s3 | s3 |
| 1156 | Xinjiang Hand-Grabbed Rice | s2 | s4 | s4 |
| 1156 | Xinjiang Hand-Grabbed Rice | s3 | s4 | s4 |
| 1157 | Xinjiang Jar Lamb | s5 | s7 | s7 |
| 1158 | Xinjiang Lamb Braised Flatbread | s4 | s3 | s3 |
| 1159 | Xinjiang Lamb Kebabs | s2 | s3 | s3 |
| 1163 | Xinjiang Naan Bread | s3 | s4 | s4 |
| 1163 | Xinjiang Naan Bread | s5 | s6 | s6 |
| 1167 | Xinjiang Spiced Lamb Offal | s3 | s2 | s2 |
| 1170 | Xinjiang Spicy Numbing Chicken | s4 | s3 | s3 |
| 1172 | Xinjiang Thin-Crust Lamb Dumplings | s2 | s3 | s3 |
| 1174 | Yan Du Xian (Pork & Bamboo Shoot Stew) | s2 | s3 | s3 |
| 1175 | Yangcheng Lake Hairy Crabs | s2 | s3 | s3 |
| 1176 | Yangzhi Ganlu Mango Dessert | s3 | s1 | s1 |
| 1176 | Yangzhi Ganlu Mango Dessert | s5 | s1 | s1 |
| 1177 | Yangzhou Dry Mixed Noodles | s4 | s3 | s3 |
| 1178 | Yangzhou Fried Rice | s4 | s2 | s2 |
| 1178 | Yangzhou Fried Rice | s5 | s3 | s3 |
| 1179 | Yangzhou Scalded Tofu Shreds | s2 | s3 | s3 |

## 五、多源待判（变体 + S2 余项，逐条列出，不擅自择一）

变体多源待判 14 行：

| 菜号 | 菜名 | 槽位 | 候选源槽位 |
|---:|---|---|---|
|  | 煎饼果子 | s4 | s5,s6 |
|  | 嘉兴粽子 | s2 | s1,s4 |
|  | 精武鸭脖 | s4 | s2,s3 |
|  | 鸡仔饼 | s3 | s4,s5 |
|  | Wenzheng Mountain Bamboo Shoots | s4 | s2,s5,s6 |
|  | Winter Melon with Dried Shrimp | s2 | s1,s3 |
|  | Stir-Fried Wood Ear Mushrooms and Cabbage | s1 | s2,s3 |
| 242 | 孜然土豆片 | s6 | s4,s5 |
|  | 丁丁炒面 | s4 | s2,s3 |
| 76 | 土豆牛腩 | s1 | s2,s4 |
| 45 | 烧羊肉 | s4 | s5,s6,s7 |
| 54 | 番茄鸡蛋面 | s2 | s3,s4 |
| 380 | 薄饼 | s4 | s2（行73）、s3（行74）多源待判，本槽s4由二者补 |
| 382 | 开锅肉丸 | s1 | s3（行8）、s4（行9） |

S2 多源余项 30 行：

| 菜号 | 菜名 | 槽位 | 候选源槽位 |
|---:|---|---|---|
| 243 | 咖喱牛肉 | s2 |  |
| 246 | 老爸红烧带鱼 | s3 |  |
| 252 | 拆烩鲢鱼头 | s4 |  |
| 317 | 肉燕 | s4 |  |
| 328 | 嘎牙子炖茄子 | s3 |  |
| 330 | 姜撞奶 | s2 |  |
| 351 | 酸菜炒汤圆 | s2 |  |
| 355 | 锅包肉 | s4 |  |
| 632 | Northeast One-Pot Stew with Cornbread | s2 |  |
| 634 | Northeast Pickled Cabbage and Pork Bone Stew | s2 |  |
| 705 | Pork Aorta Slices | s2 |  |
| 730 | Quanzhou Braised Noodle Soup | s1 |  |
| 774 | Scallion Oil Noodles | s3 |  |
| 831 | Shanghai Soy Sauce Duck | s3 |  |
| 1032 | Stir-Fried Tri-Order (Halal) | s2 |  |
| 1096 | Water Chestnut Cake | s1 |  |
| 1125 | Wuhan Dry Mixed Noodles | s1 |  |
| 1130 | Wuxi Soy-Braised Pork Ribs | s2 |  |
| 1131 | Xiamen Ginger Duck | s1 |  |
| 1141 | Xiangxi Sour Meat | s2 |  |
| 1205 | Yuxiang Eggplant Patties | s3 |  |
| 1211 | Zhong Dumplings | s1 |  |
| 86 | 栗子烧鸡 | s2 |  |
| 98 | 红烧肉炖土豆 | s4 |  |
| 111 | 红烧甩水 | s3 |  |
| 115 | 红烧豆腐 | s2 |  |
| 149 | 豉汁蒸排骨 | s2 |  |
| 172 | 叉烧饭 | s1 |  |
| 174 | 叉烧拉面 | s3 |  |
| 176 | 甜水面 | s1 |  |

## 六、NOTFOUND（batch1–10 段，原样保留，不猜）

| 菜号 | 菜名 | 槽位 | 终判步号 |
|---:|---|---|---|
| 171 | 叉烧 | s2 | NOTFOUND |
| 171 | 叉烧 | s3 | NOTFOUND |
| 160 | 皮蛋豆腐 | s3 | NOTFOUND |
| 144 | 老火靓汤 | s1 | NOTFOUND |
| 144 | 老火靓汤 | s3 | NOTFOUND |

## 七、唯一源复制（来源槽位必填）

| 菜号 | 菜名 | 本槽 | 来源槽位 |
|---:|---|---|---|
|  | 翡翠烧卖 | s5 | s4 |
|  | 煎饼果子 | s3 | s4 |
|  | 萝卜烧肉 | s1 | s3 |
|  | 虾爆鳝面 | s1 | s3 |
|  | 虾爆鳝面 | s4 | s1 |
|  | 济南油旋 | s1 | s6 |
|  | 济南油旋 | s6 | s5 |
|  | 精武鸭脖 | s5 | s4 |
|  | 靖远羊羔肉 | s2 | s1 |
|  | 军屯锅盔 | s3 | s4 |
|  | 军屯锅盔 | s4 | s5 |
|  | 葛粉圆子 | s1 | s4 |
|  | 昆明豆花米线 | s4 | s1 |
|  | 腊八粥 | s2 | s1 |
|  | 羊杂汤 | s3 | s1 |
|  | 羊蝎子火锅 | s2 | s1 |
|  | 兰州牛肉面 | s2 | s3 |
|  | Wenzhou Fish Cake | s2 | s3 |
|  | Wenzhou Fish Cake | s3 | s4 |
|  | Wenzhou Fish Cake | s4 | s5 |
|  | Wild Mushroom Hot Pot | s1 | s4 |
|  | Wine-Soaked Szechwan Pepper Vine | s2 | s3 |
|  | Winter Bamboo Shoot and Pork Stir-Fry | s3 | s1 |
|  | Winter Bamboo Shoot and Pork Stir-Fry | s4 | s3 |
|  | Winter Bamboo Shoot and Pork Stir-Fry | s5 | s4 |
|  | Winter Melon with Dried Shrimp | s1 | s2 |
|  | Winter Melon and Pork Rib Soup | s1 | s2 |
|  | Winter Melon and Pork Rib Soup | s3 | s1 |
|  | Winter Melon and Pork Rib Soup | s5 | s3 |
|  | Stir-Fried Wood Ear Mushrooms and Cabbage | s3 | s1 |
|  | Stir-Fried Wood Ear Mushrooms and Eggs | s2 | s3 |
| 242 | 孜然土豆片 | s4 | s3 |
|  | 丁丁炒面 | s1 | s4 |
| 44 | 北京豆汁儿 | s1 | s2 |
| 72 | 博山豆腐箱 | s2 | s4 |
| 40 | 奶油炸糕 | s3 | s4 |
| 51 | 抓炒鱼片 | s5 | s3 |
| 54 | 番茄鸡蛋面 | s4 | s5 |
| 62 | 白灼花甲 | s4 | s3 |
| 61 | 白灼菜心 | s2 | s3 |
| 61 | 白灼菜心 | s3 | s4 |
| 19 | 石耳炖鸡 | s3 | s4 |
| 19 | 石耳炖鸡 | s4 | s3 |
| 55 | 碧螺虾仁 | s1 | s2 |
| 55 | 碧螺虾仁 | s2 | s3 |
| 55 | 碧螺虾仁 | s3 | s4 |
| 55 | 碧螺虾仁 | s4 | s5 |
| 1 | 空气炸锅五花肉 | s2 | s3 |
| 10 | 空气炸锅烤鸡翅 | s2 | s4 |
| 8 | 空气炸锅辣子鸡 | s2 | s3 |
| 75 | 红烧牛肉 | s2 | s3 |
| 117 | 红烧鲴鱼 | s5 | s4 |
| 117 | 红烧鲴鱼 | s6 | s5 |
| 1 | 鲍鱼捞饭 | s1 | s2 |
| 347 | 贵州肠旺面 | s2 | s1（行13） |
| 347 | 贵州肠旺面 | s4 | s3（行15） |
| 349 | 贵州糯米饭 | s3 | s4（行22） |
| 360 | 椰子鸡火锅 | s1 | s3（行58） |
| 365 | 红焖猪肉 | s3 | s4（行16） |
| 369 | 客家猪脚姜 | s4 | s3（行33） |
| 372 | 猪肚鸡 | s4 | s5（行43） |
| 374 | 客家盆菜 | s2 | s3（行53） |
| 374 | 客家盆菜 | s3 | s5（行55） |
| 377 | 盐焗鸡爪 | s2 | s4（行60） |
| 378 | 腌面 | s2 | s3（行65） |
| 383 | 客家咸鱼蒸肉饼 | s5 | s6（行15） |
| 385 | 酿苦瓜 | s1 | s3（行19） |
| 386 | 酿茄子 | s1 | s3（行22） |
| 392 | 芋子包 | s2 | s4（行41） |
| 398 | 清炖牛肉汤 | s2 | s3（行63） |
| 409 | 清真凉拌牛肉 | s1 | s1（行32） |
| 415 | 羊蝎子 | s4 | s4（行58） |
| 419 | 麻酱烧饼 | s2 | s2（行73） |
| 421 | 涮羊肉 | s1 | s1（行2） |
| 423 | 芫爆散丹 | s5 | s5（行12） |
| 424 | 醋溜木须 | s2 | s2（行14） |
| 443 | 家常砂锅豆腐 | s3 | s3（行9） |
| 455 | 口水鸡 | s3 | s3（行46） |
| 466 | 花溪牛肉粉 | s6 | s6（行11） |
| 496 | 三套鸭 | s2 | s2（行42） |

## 八、合并执行明细（一行一槽）

| 菜号 | 菜名 | 槽位 | 当前状态 | 来源槽位 | 备注 |
|---:|---|---|---|---|---|
|  | 冰红茶 | s1 | 无正确图待来源 |  | 图归s3 |
|  | 冰可乐 | s1 | 无正确图待来源 |  |  |
|  | 翡翠烧卖 | s1 | 不动 |  |  |
|  | 及第粥 | s1 | 无正确图待来源 |  |  |
|  | 江津肉片 | s1 | 无正确图待来源 |  |  |
|  | 萝卜烧肉 | s1 | 唯一源复制 | s3 |  |
|  | 虾爆鳝面 | s1 | 唯一源复制 | s3 |  |
|  | 焦圈 | s1 | 不动 |  |  |
|  | 嘉兴粽子 | s1 | 无正确图待来源 |  | 图归s2 |
|  | 济南油旋 | s1 | 唯一源复制 | s6 |  |
|  | 精武鸭脖 | s1 | 无正确图待来源 |  |  |
|  | 靖远羊羔肉 | s1 | 无正确图待来源 |  | 图归s2 |
|  | 绩溪炒粉丝 | s1 | 无正确图待来源 |  |  |
|  | 鸡仔饼 | s1 | 不动 |  |  |
|  | 发丝百叶 | s1 | 无正确图待来源 |  |  |
|  | 军屯锅盔 | s1 | 不动 |  |  |
|  | 葛粉圆子 | s1 | 唯一源复制 | s4 |  |
|  | 破酥包 | s1 | 无正确图待来源 |  | 图归s3 |
|  | 昆明豆花米线 | s1 | 无正确图待来源 |  | 图归s4 |
|  | 腊八粥 | s1 | 无正确图待来源 |  | 图归s2 |
|  | 赖汤圆 | s1 | 无正确图待来源 |  | 图归s3 |
|  | 羊肉萝卜汤 | s1 | 无正确图待来源 |  | 图归s2 |
|  | 羊杂汤 | s1 | 无正确图待来源 |  | 图归s3 |
|  | 羊蝎子火锅 | s1 | 无正确图待来源 |  | 图归s2 |
|  | 兰州牛肉面 | s1 | 无正确图待来源 |  |  |
|  | 老干妈炒肉 | s1 | 无正确图待来源 |  |  |
|  | Wenzhou Fish Cake | s1 | 不动 |  |  |
|  | White Congee | s1 | 不动 |  |  |
|  | White Cut Chicken | s1 | 无正确图待来源 |  |  |
|  | White Fungus Lotus Seed Soup | s1 | 不动 |  |  |
|  | Wild Mushroom Hot Pot | s1 | 唯一源复制 | s4 |  |
|  | Winter Bamboo Shoot and Pork Stir-Fry | s1 | 无正确图待来源 |  | 图归s3 |
|  | Winter Melon with Dried Shrimp | s1 | 唯一源复制 | s2 |  |
|  | Winter Melon Stir-Fried with Dried Shrimp | s1 | 无正确图待来源 |  | 图归s2 |
|  | Winter Melon and Pork Rib Soup | s1 | 唯一源复制 | s2 |  |
|  | Stir-Fried Wood Ear Mushrooms and Cabbage | s1 | 多源待判 | s2,s3 |  |
|  | Stir-Fried Wood Ear Mushrooms and Eggs | s1 | 不动 |  |  |
|  | 可口可乐 | s1 | 无正确图待来源 |  |  |
|  | 丁丁炒面 | s1 | 唯一源复制 | s4 |  |
| 1 | 空气炸锅五花肉 | s1 | 不动 |  |  |
| 1 | 空气炸锅叉烧 | s1 | 无正确图待来源 |  |  |
| 1 | 空气炸锅炸鸡翅 | s1 | 无正确图待来源 |  |  |
| 1 | 艾窝窝 | s1 | 不动 |  |  |
| 1 | 鲍鱼捞饭 | s1 | 唯一源复制 | s2 |  |
|  | White Cut Chicken | s12 | 无正确图待来源 |  | 图归s13 |
|  | White Cut Chicken | s14 | 不动 |  |  |
|  | 冰可乐 | s2 | 无正确图待来源 |  |  |
|  | 翡翠烧卖 | s2 | 无正确图待来源 |  |  |
|  | 及第粥 | s2 | 无正确图待来源 |  |  |
|  | 煎饼果子 | s2 | 无正确图待来源 |  | 图归s1 |
|  | 江津肉片 | s2 | 无正确图待来源 |  | 图归s1 |
|  | 萝卜烧肉 | s2 | 无正确图待来源 |  |  |
|  | 虾爆鳝面 | s2 | 不动 |  |  |
|  | 葱姜炒梭子蟹 | s2 | 无正确图待来源 |  | 图归s1 |
|  | 嘉兴粽子 | s2 | 多源待判 | s1,s4 |  |
|  | 济南油旋 | s2 | 无正确图待来源 |  |  |
|  | 精武鸭脖 | s2 | 无正确图待来源 |  | 图归s4 |
|  | 靖远羊羔肉 | s2 | 唯一源复制 | s1 |  |
|  | 绩溪炒粉丝 | s2 | 无正确图待来源 |  |  |
|  | 发丝百叶 | s2 | 无正确图待来源 |  |  |
|  | 军屯锅盔 | s2 | 不动 |  |  |
|  | 葛粉圆子 | s2 | 无正确图待来源 |  |  |
|  | 破酥包 | s2 | 无正确图待来源 |  | 图归s3 |
|  | 昆明豆花米线 | s2 | 无正确图待来源 |  | 图归s5 |
|  | 腊八粥 | s2 | 唯一源复制 | s1 |  |
|  | 赖汤圆 | s2 | 无正确图待来源 |  |  |
|  | 羊肉萝卜汤 | s2 | 不动 |  |  |
|  | 羊蝎子火锅 | s2 | 无正确图待来源 |  |  |
|  | 兰州牛肉面 | s2 | 无正确图待来源 |  |  |
|  | 兰州拉面 | s2 | 不动 |  |  |
|  | 老干妈炒肉 | s2 | 不动 |  |  |
|  | Wenzheng Mountain Bamboo Shoots | s2 | 无正确图待来源 |  | 图归s4 |
|  | Wenzhou Fish Cake | s2 | 唯一源复制 | s3 |  |
|  | West Lake Duckweed Soup | s2 | 不动 |  |  |
|  | West Lake Vinegar Fish | s2 | 无正确图待来源 |  | 图归s1 |
|  | White Fungus Lotus Seed Soup | s2 | 不动 |  |  |
|  | Wife Cake | s2 | 不动 |  |  |
|  | Wild Mushroom Hot Pot | s2 | 不动 |  |  |
|  | Wine-Soaked Szechwan Pepper Vine | s2 | 唯一源复制 | s3 |  |
|  | Winter Melon with Dried Shrimp | s2 | 多源待判 | s1,s3 |  |
|  | Winter Melon and Meatball Soup | s2 | 不动 |  |  |
|  | Winter Melon and Pork Rib Soup | s2 | 无正确图待来源 |  | 图归s1 |
|  | Stir-Fried Wood Ear Mushrooms and Cabbage | s2 | 无正确图待来源 |  | 图归s1 |
|  | Stir-Fried Wood Ear Mushrooms and Eggs | s2 | 唯一源复制 | s3 |  |
|  | 云雾肉 | s2 | 无正确图待来源 |  |  |
|  | 可口可乐 | s2 | 无正确图待来源 |  |  |
|  | 丁丁炒面 | s2 | 无正确图待来源 |  | 图归s4 |
| 1 | 空气炸锅五花肉 | s2 | 唯一源复制 | s3 |  |
| 1 | 空气炸锅叉烧 | s2 | 无正确图待来源 |  |  |
| 1 | 艾窝窝 | s2 | 无正确图待来源 |  |  |
| 1 | 鲍鱼捞饭 | s2 | 无正确图待来源 |  | 图归s1 |
|  | 冰可乐 | s3 | 无正确图待来源 |  |  |
|  | 翡翠烧卖 | s3 | 无正确图待来源 |  |  |
|  | 及第粥 | s3 | 无正确图待来源 |  |  |
|  | 煎饼果子 | s3 | 唯一源复制 | s4 |  |
|  | 江津肉片 | s3 | 无正确图待来源 |  |  |
|  | 萝卜烧肉 | s3 | 无正确图待来源 |  | 图归s1 |
|  | 虾爆鳝面 | s3 | 无正确图待来源 |  | 图归s1 |
|  | 焦圈 | s3 | 无正确图待来源 |  | 图归s1 |
|  | 嘉兴粽子 | s3 | 无正确图待来源 |  |  |
|  | 济南油旋 | s3 | 无正确图待来源 |  |  |
|  | 精武鸭脖 | s3 | 无正确图待来源 |  | 图归s4 |
|  | 靖远羊羔肉 | s3 | 无正确图待来源 |  |  |
|  | 绩溪炒粉丝 | s3 | 无正确图待来源 |  | 图归s4 |
|  | 鸡仔饼 | s3 | 无正确图待来源 |  |  |
|  | 发丝百叶 | s3 | 无正确图待来源 |  |  |
|  | 军屯锅盔 | s3 | 唯一源复制 | s4 |  |
|  | 葛粉圆子 | s3 | 无正确图待来源 |  |  |
|  | 破酥包 | s3 | 不动 |  |  |
|  | 腊八粥 | s3 | 无正确图待来源 |  |  |
|  | 赖汤圆 | s3 | 不动 |  |  |
|  | 羊杂汤 | s3 | 唯一源复制 | s1 |  |
|  | 兰州牛肉面 | s3 | 无正确图待来源 |  | 图归s2 |
|  | 兰州拉面 | s3 | 无正确图待来源 |  | 图归s1 |
|  | 老干妈炒肉 | s3 | 无正确图待来源 |  |  |
|  | Wenzheng Mountain Bamboo Shoots | s3 | 不动 |  |  |
|  | Wenzhou Fish Cake | s3 | 唯一源复制 | s4 |  |
|  | West Lake Duckweed Soup | s3 | 无正确图待来源 |  | 图归s4 |
|  | West Lake Vinegar Fish | s3 | 无正确图待来源 |  |  |
|  | White Fungus Lotus Seed Soup | s3 | 无正确图待来源 |  | 图归s1 |
|  | Wife Cake | s3 | 无正确图待来源 |  | 图归s2 |
|  | Wild Mushroom Hot Pot | s3 | 无正确图待来源 |  |  |
|  | Wine-Soaked Szechwan Pepper Vine | s3 | 无正确图待来源 |  | 图归s2 |
|  | Winter Bamboo Shoot and Pork Stir-Fry | s3 | 唯一源复制 | s1 |  |
|  | Winter Melon with Dried Shrimp | s3 | 无正确图待来源 |  | 图归s2 |
|  | Winter Melon and Meatball Soup | s3 | 无正确图待来源 |  | 图归s4 |
|  | Winter Melon and Pork Rib Soup | s3 | 唯一源复制 | s1 |  |
|  | Stir-Fried Wood Ear Mushrooms and Cabbage | s3 | 唯一源复制 | s1 |  |
|  | Stir-Fried Wood Ear Mushrooms and Eggs | s3 | 无正确图待来源 |  | 图归s2 |
|  | 云雾肉 | s3 | 不动 |  |  |
|  | 鸡尾包 | s3 | 不动 |  |  |
|  | 丁丁炒面 | s3 | 无正确图待来源 |  | 图归s4 |
| 1 | 空气炸锅五花肉 | s3 | 无正确图待来源 |  | 图归s2 |
| 1 | 艾窝窝 | s3 | 无正确图待来源 |  |  |
| 1 | 鲍鱼捞饭 | s3 | 无正确图待来源 |  |  |
|  | 翡翠烧卖 | s4 | 无正确图待来源 |  | 图归s5 |
|  | 及第粥 | s4 | 无正确图待来源 |  |  |
|  | 煎饼果子 | s4 | 多源待判 | s5,s6 |  |
|  | 江津肉片 | s4 | 无正确图待来源 |  |  |
|  | 虾爆鳝面 | s4 | 无正确图待来源 |  |  |
|  | 嘉兴粽子 | s4 | 无正确图待来源 |  | 图归s2 |
|  | 济南油旋 | s4 | 无正确图待来源 |  |  |
|  | 精武鸭脖 | s4 | 无正确图待来源 |  |  |
|  | 靖远羊羔肉 | s4 | 不动 |  |  |
|  | 鸡仔饼 | s4 | 无正确图待来源 |  | 图归s3 |
|  | 发丝百叶 | s4 | 无正确图待来源 |  |  |
|  | 军屯锅盔 | s4 | 唯一源复制 | s5 |  |
|  | 葛粉圆子 | s4 | 无正确图待来源 |  | 图归s1 |
|  | 破酥包 | s4 | 无正确图待来源 |  |  |
|  | 昆明豆花米线 | s4 | 唯一源复制 | s1 |  |
|  | 腊八粥 | s4 | 无正确图待来源 |  |  |
|  | 兰州拉面 | s4 | 无正确图待来源 |  | 图归s2 |
|  | 老干妈炒肉 | s4 | 无正确图待来源 |  |  |
|  | Wenzheng Mountain Bamboo Shoots | s4 | 多源待判 | s2,s5,s6 |  |
|  | Wenzhou Fish Cake | s4 | 唯一源复制 | s5 |  |
|  | West Lake Vinegar Fish | s4 | 无正确图待来源 |  |  |
|  | White Cut Chicken | s4 | 不动 |  |  |
|  | White Fungus Lotus Seed Soup | s4 | 不动 |  |  |
|  | Wild Mushroom Hot Pot | s4 | 无正确图待来源 |  | 图归s1 |
|  | Wine-Soaked Szechwan Pepper Vine | s4 | 不动 |  |  |
|  | Winter Bamboo Shoot and Pork Stir-Fry | s4 | 唯一源复制 | s3 |  |
|  | Winter Melon with Dried Shrimp | s4 | 不动 |  |  |
|  | 可乐鸡翅 | s4 | 不动 |  |  |
|  | 丁丁炒面 | s4 | 多源待判 | s2,s3 |  |
| 1 | 艾窝窝 | s4 | 无正确图待来源 |  | 图归s5 |
|  | 翡翠烧卖 | s5 | 唯一源复制 | s4 |  |
|  | 煎饼果子 | s5 | 无正确图待来源 |  | 图归s4 |
|  | 江津肉片 | s5 | 无正确图待来源 |  | 图归s7 |
|  | 虾爆鳝面 | s5 | 不动 |  |  |
|  | 嘉兴粽子 | s5 | 无正确图待来源 |  | 图归s3 |
|  | 济南油旋 | s5 | 无正确图待来源 |  | 图归s6 |
|  | 精武鸭脖 | s5 | 唯一源复制 | s4 |  |
|  | 鸡仔饼 | s5 | 无正确图待来源 |  | 图归s3 |
|  | 发丝百叶 | s5 | 无正确图待来源 |  |  |
|  | 军屯锅盔 | s5 | 无正确图待来源 |  | 图归s4 |
|  | 老干妈炒肉 | s5 | 无正确图待来源 |  |  |
|  | Wenzheng Mountain Bamboo Shoots | s5 | 无正确图待来源 |  | 图归s4 |
|  | Wenzhou Fish Cake | s5 | 无正确图待来源 |  | 图归s4 |
|  | White Fungus Lotus Seed Soup | s5 | 无正确图待来源 |  |  |
|  | Wild Mushroom Hot Pot | s5 | 无正确图待来源 |  | 图归s6 |
|  | Wine-Soaked Szechwan Pepper Vine | s5 | 不动 |  |  |
|  | Winter Bamboo Shoot and Pork Stir-Fry | s5 | 唯一源复制 | s4 |  |
|  | Winter Melon and Pork Rib Soup | s5 | 唯一源复制 | s3 |  |
|  | 丁丁炒面 | s5 | 无正确图待来源 |  |  |
| 1 | 艾窝窝 | s5 | 不动 |  |  |
|  | 煎饼果子 | s6 | 无正确图待来源 |  | 图归s4 |
|  | 济南油旋 | s6 | 无正确图待来源 |  |  |
|  | Wenzheng Mountain Bamboo Shoots | s6 | 无正确图待来源 |  | 图归s4 |
|  | Wild Mushroom Hot Pot | s6 | 不动 |  |  |
|  | Winter Bamboo Shoot and Pork Stir-Fry | s6 | 不动 |  |  |
|  | 丁丁炒面 | s6 | 无正确图待来源 |  |  |
| 1 | 艾窝窝 | s6 | 不动 |  |  |
| 1 | 鲍鱼捞饭 | s6 | 无正确图待来源 |  | 图归s5 |
|  | White Cut Chicken | s7 | 不动 |  |  |
|  | Winter Bamboo Shoot and Pork Stir-Fry | s7 | 不动 |  |  |
| 6 | 空气炸锅左宗棠鸡 | s1 | 无正确图待来源 |  |  |
| 6 | 空气炸锅左宗棠鸡 | s2 | 无正确图待来源 |  |  |
| 6 | 空气炸锅左宗棠鸡 | s3 | 无正确图待来源 |  |  |
| 7 | 空气炸锅干煸四季豆 | s1 | 无正确图待来源 |  |  |
| 7 | 空气炸锅干煸四季豆 | s3 | 无正确图待来源 |  |  |
| 8 | 空气炸锅辣子鸡 | s1 | 无正确图待来源 |  |  |
| 8 | 空气炸锅辣子鸡 | s2 | 唯一源复制 | s3 |  |
| 8 | 空气炸锅辣子鸡 | s3 | 无正确图待来源 |  | 图归s2 |
| 9 | 空气炸锅烧鸭 | s1 | 无正确图待来源 |  |  |
| 10 | 空气炸锅烤鸡翅 | s2 | 唯一源复制 | s4 |  |
| 10 | 空气炸锅烤鸡翅 | s4 | 无正确图待来源 |  | 图归s2 |
| 11 | 空气炸锅烤红薯 | s3 | 无正确图待来源 |  |  |
| 12 | 空气炸锅炸虾球 | s1 | 无正确图待来源 |  |  |
| 12 | 空气炸锅炸虾球 | s2 | 无正确图待来源 |  |  |
| 13 | 空气炸锅芝麻虾多士 | s1 | 无正确图待来源 |  |  |
| 14 | 空气炸锅烧肉 | s1 | 无正确图待来源 |  |  |
| 15 | 空气炸锅春卷 | s1 | 不动 |  |  |
| 15 | 空气炸锅春卷 | s2 | 无正确图待来源 |  |  |
| 16 | 空气炸锅糖醋里脊 | s1 | 无正确图待来源 |  |  |
| 16 | 空气炸锅糖醋里脊 | s2 | 无正确图待来源 |  |  |
| 16 | 空气炸锅糖醋里脊 | s3 | 不动 |  |  |
| 17 | 空气炸锅炸云吞 | s1 | 无正确图待来源 |  |  |
| 17 | 空气炸锅炸云吞 | s2 | 无正确图待来源 |  |  |
| 18 | 杏仁糊 | s3 | 不动 |  |  |
| 19 | 石耳炖鸡 | s1 | 无正确图待来源 |  |  |
| 19 | 石耳炖鸡 | s3 | 唯一源复制 | s4 |  |
| 19 | 石耳炖鸡 | s4 | 唯一源复制 | s3 |  |
| 19 | 石耳炖鸡 | s5 | 无正确图待来源 |  |  |
| 20 | 鸭脚包 | s1 | 无正确图待来源 |  |  |
| 20 | 鸭脚包 | s2 | 无正确图待来源 |  |  |
| 20 | 鸭脚包 | s3 | 无正确图待来源 |  |  |
| 20 | 鸭脚包 | s4 | 无正确图待来源 |  |  |
| 21 | 蚂蚁上树 | s1 | 无正确图待来源 |  |  |
| 21 | 蚂蚁上树 | s2 | 无正确图待来源 |  |  |
| 21 | 蚂蚁上树 | s3 | 无正确图待来源 |  |  |
| 21 | 蚂蚁上树 | s4 | 无正确图待来源 |  |  |
| 22 | 苹果汁 | s1 | 不动 |  |  |
| 24 | 蒜蓉娃娃菜 | s1 | 无正确图待来源 |  |  |
| 24 | 蒜蓉娃娃菜 | s2 | 无正确图待来源 |  |  |
| 24 | 蒜蓉娃娃菜 | s3 | 无正确图待来源 |  |  |
| 26 | 竹筒饭 | s1 | 无正确图待来源 |  |  |
| 26 | 竹筒饭 | s2 | 无正确图待来源 |  |  |
| 26 | 竹筒饭 | s3 | 不动 |  |  |
| 26 | 竹筒饭 | s4 | 无正确图待来源 |  |  |
| 26 | 竹筒饭 | s5 | 不动 |  |  |
| 27 | 油面筋塞肉 | s2 | 无正确图待来源 |  |  |
| 27 | 油面筋塞肉 | s3 | 无正确图待来源 |  |  |
| 27 | 油面筋塞肉 | s4 | 无正确图待来源 |  |  |
| 27 | 油面筋塞肉 | s5 | 无正确图待来源 |  |  |
| 28 | 包尔萨克 | s1 | 无正确图待来源 |  |  |
| 28 | 包尔萨克 | s2 | 无正确图待来源 |  |  |
| 29 | 腐竹炒芹菜 | s1 | 不动 |  |  |
| 29 | 腐竹炒芹菜 | s2 | 无正确图待来源 |  |  |
| 30 | 腐竹鸡蛋糖水 | s2 | 不动 |  |  |
| 30 | 腐竹鸡蛋糖水 | s3 | 不动 |  |  |
| 31 | 金钱肚 | s1 | 无正确图待来源 |  |  |
| 31 | 金钱肚 | s2 | 无正确图待来源 |  |  |
| 31 | 金钱肚 | s3 | 不动 |  |  |
| 31 | 金钱肚 | s4 | 无正确图待来源 |  |  |
| 31 | 金钱肚 | s5 | 无正确图待来源 |  |  |
| 32 | 炒肝 | s1 | 无正确图待来源 |  |  |
| 32 | 炒肝 | s2 | 无正确图待来源 |  |  |
| 32 | 炒肝 | s4 | 无正确图待来源 |  |  |
| 32 | 炒肝 | s5 | 无正确图待来源 |  |  |
| 32 | 炒肝 | s6 | 不动 |  |  |
| 33 | 牛肉面 | s1 | 无正确图待来源 |  |  |
| 33 | 牛肉面 | s2 | 无正确图待来源 |  |  |
| 33 | 牛肉面 | s3 | 无正确图待来源 |  |  |
| 34 | 蚝油牛肉 | s2 | 无正确图待来源 |  |  |
| 34 | 蚝油牛肉 | s3 | 无正确图待来源 |  |  |
| 34 | 蚝油牛肉 | s4 | 无正确图待来源 |  |  |
| 34 | 蚝油牛肉 | s5 | 无正确图待来源 |  |  |
| 35 | 牛肉饼 | s1 | 无正确图待来源 |  |  |
| 35 | 牛肉饼 | s2 | 无正确图待来源 |  |  |
| 35 | 牛肉饼 | s3 | 无正确图待来源 |  |  |
| 35 | 牛肉饼 | s4 | 无正确图待来源 |  |  |
| 35 | 牛肉饼 | s5 | 无正确图待来源 |  |  |
| 36 | 牛肉罩饼 | s1 | 无正确图待来源 |  |  |
| 36 | 牛肉罩饼 | s2 | 无正确图待来源 |  |  |
| 36 | 牛肉罩饼 | s3 | 无正确图待来源 |  |  |
| 36 | 牛肉罩饼 | s4 | 无正确图待来源 |  |  |
| 36 | 牛肉罩饼 | s5 | 无正确图待来源 |  |  |
| 37 | 爆肚 | s2 | 无正确图待来源 |  |  |
| 37 | 爆肚 | s3 | 无正确图待来源 |  |  |
| 37 | 爆肚 | s4 | 不动 |  |  |
| 37 | 爆肚 | s5 | 无正确图待来源 |  |  |
| 37 | 爆肚 | s6 | 无正确图待来源 |  |  |
| 37 | 爆肚 | s7 | 无正确图待来源 |  |  |
| 38 | 啤酒鸭 | s1 | 无正确图待来源 |  |  |
| 39 | 叫花鸡 | s1 | 无正确图待来源 |  |  |
| 39 | 叫花鸡 | s2 | 无正确图待来源 |  |  |
| 39 | 叫花鸡 | s3 | 无正确图待来源 |  |  |
| 39 | 叫花鸡 | s4 | 无正确图待来源 |  |  |
| 39 | 叫花鸡 | s5 | 无正确图待来源 |  |  |
| 39 | 叫花鸡 | s6 | 无正确图待来源 |  |  |
| 40 | 奶油炸糕 | s1 | 无正确图待来源 |  |  |
| 40 | 奶油炸糕 | s2 | 无正确图待来源 |  |  |
| 40 | 奶油炸糕 | s3 | 唯一源复制 | s4 |  |
| 40 | 奶油炸糕 | s4 | 无正确图待来源 |  | 图归s3 |
| 41 | 京味酥鱼 | s1 | 无正确图待来源 |  |  |
| 41 | 京味酥鱼 | s2 | 无正确图待来源 |  |  |
| 41 | 京味酥鱼 | s3 | 不动 |  |  |
| 41 | 京味酥鱼 | s4 | 无正确图待来源 |  |  |
| 42 | 凉拌苦菊 | s1 | 无正确图待来源 |  |  |
| 42 | 凉拌苦菊 | s2 | 无正确图待来源 |  |  |
| 43 | 门钉肉饼 | s2 | 无正确图待来源 |  |  |
| 43 | 门钉肉饼 | s3 | 无正确图待来源 |  |  |
| 43 | 门钉肉饼 | s4 | 无正确图待来源 |  |  |
| 43 | 门钉肉饼 | s5 | 无正确图待来源 |  |  |
| 43 | 门钉肉饼 | s6 | 无正确图待来源 |  |  |
| 43 | 门钉肉饼 | s7 | 无正确图待来源 |  |  |
| 44 | 北京豆汁儿 | s1 | 唯一源复制 | s2 |  |
| 44 | 北京豆汁儿 | s2 | 无正确图待来源 |  | 图归s1 |
| 45 | 烧羊肉 | s4 | 多源待判 | s5,s6,s7 |  |
| 45 | 烧羊肉 | s5 | 无正确图待来源 |  | 图归s4 |
| 45 | 烧羊肉 | s6 | 无正确图待来源 |  | 图归s4 |
| 45 | 烧羊肉 | s7 | 无正确图待来源 |  | 图归s4 |
| 46 | 坛子肉 | s1 | 不动 |  |  |
| 46 | 坛子肉 | s2 | 无正确图待来源 |  |  |
| 46 | 坛子肉 | s3 | 无正确图待来源 |  |  |
| 46 | 坛子肉 | s4 | 无正确图待来源 |  |  |
| 46 | 坛子肉 | s5 | 无正确图待来源 |  |  |
| 46 | 坛子肉 | s6 | 无正确图待来源 |  |  |
| 47 | 灌肠 | s1 | 无正确图待来源 |  |  |
| 47 | 灌肠 | s2 | 无正确图待来源 |  |  |
| 47 | 灌肠 | s3 | 无正确图待来源 |  |  |
| 47 | 灌肠 | s4 | 无正确图待来源 |  |  |
| 48 | 八宝酱菜 | s1 | 无正确图待来源 |  |  |
| 48 | 八宝酱菜 | s2 | 无正确图待来源 |  |  |
| 48 | 八宝酱菜 | s3 | 无正确图待来源 |  |  |
| 48 | 八宝酱菜 | s4 | 无正确图待来源 |  |  |
| 48 | 八宝酱菜 | s5 | 无正确图待来源 |  |  |
| 49 | 炒合菜 | s1 | 无正确图待来源 |  |  |
| 49 | 炒合菜 | s2 | 无正确图待来源 |  |  |
| 49 | 炒合菜 | s3 | 无正确图待来源 |  |  |
| 49 | 炒合菜 | s4 | 无正确图待来源 |  |  |
| 49 | 炒合菜 | s5 | 无正确图待来源 |  |  |
| 50 | 抓炒大虾 | s1 | 无正确图待来源 |  |  |
| 50 | 抓炒大虾 | s2 | 无正确图待来源 |  |  |
| 51 | 抓炒鱼片 | s2 | 无正确图待来源 |  |  |
| 51 | 抓炒鱼片 | s3 | 无正确图待来源 |  | 图归s5 |
| 51 | 抓炒鱼片 | s5 | 唯一源复制 | s3 |  |
| 52 | 抓炒里脊 | s2 | 不动 |  |  |
| 52 | 抓炒里脊 | s3 | 无正确图待来源 |  | 图归s4 |
| 52 | 抓炒里脊 | s5 | 无正确图待来源 |  | 图归s6 |
| 53 | 糖油饼 | s1 | 无正确图待来源 |  |  |
| 53 | 糖油饼 | s2 | 无正确图待来源 |  |  |
| 53 | 糖油饼 | s3 | 无正确图待来源 |  |  |
| 53 | 糖油饼 | s4 | 无正确图待来源 |  |  |
| 54 | 番茄鸡蛋面 | s2 | 多源待判 | s3,s4 |  |
| 54 | 番茄鸡蛋面 | s3 | 无正确图待来源 |  | 图归s2 |
| 54 | 番茄鸡蛋面 | s4 | 唯一源复制 | s5 |  |
| 54 | 番茄鸡蛋面 | s5 | 无正确图待来源 |  | 图归s4 |
| 55 | 碧螺虾仁 | s1 | 唯一源复制 | s2 |  |
| 55 | 碧螺虾仁 | s2 | 唯一源复制 | s3 |  |
| 55 | 碧螺虾仁 | s3 | 唯一源复制 | s4 |  |
| 55 | 碧螺虾仁 | s4 | 唯一源复制 | s5 |  |
| 55 | 碧螺虾仁 | s5 | 无正确图待来源 |  | 图归s4 |
| 56 | 冰粉 | s1 | 无正确图待来源 |  |  |
| 56 | 冰粉 | s2 | 无正确图待来源 |  |  |
| 56 | 冰粉 | s3 | 无正确图待来源 |  |  |
| 56 | 冰粉 | s4 | 不动 |  |  |
| 57 | 肉汁饼干 | s1 | 无正确图待来源 |  |  |
| 57 | 肉汁饼干 | s2 | 无正确图待来源 |  |  |
| 58 | 乌鱼蛋汤 | s1 | 无正确图待来源 |  |  |
| 59 | 芝麻糊 | s1 | 无正确图待来源 |  |  |
| 59 | 芝麻糊 | s2 | 无正确图待来源 |  |  |
| 59 | 芝麻糊 | s3 | 不动 |  |  |
| 59 | 芝麻糊 | s4 | 无正确图待来源 |  |  |
| 59 | 芝麻糊 | s5 | 不动 |  |  |
| 59 | 芝麻糊 | s6 | 无正确图待来源 |  |  |
| 60 | 水煮西兰花 | s4 | 无正确图待来源 |  |  |
| 60 | 水煮西兰花 | s5 | 无正确图待来源 |  |  |
| 61 | 白灼菜心 | s2 | 唯一源复制 | s3 |  |
| 61 | 白灼菜心 | s3 | 唯一源复制 | s4 |  |
| 61 | 白灼菜心 | s4 | 无正确图待来源 |  | 图归s3 |
| 62 | 白灼花甲 | s2 | 不动 |  |  |
| 62 | 白灼花甲 | s3 | 无正确图待来源 |  | 图归s4 |
| 62 | 白灼花甲 | s4 | 唯一源复制 | s3 |  |
| 62 | 白灼花甲 | s5 | 无正确图待来源 |  |  |
| 62 | 白灼花甲 | s6 | 不动 |  |  |
| 63 | 白灼生菜 | s3 | 无正确图待来源 |  |  |
| 63 | 白灼生菜 | s4 | 无正确图待来源 |  |  |
| 64 | 白灼秋葵 | s1 | 无正确图待来源 |  |  |
| 64 | 白灼秋葵 | s3 | 无正确图待来源 |  |  |
| 65 | 血粑鸭 | s1 | 无正确图待来源 |  |  |
| 65 | 血粑鸭 | s2 | 无正确图待来源 |  | 图归s3 |
| 65 | 血粑鸭 | s4 | 无正确图待来源 |  | 图归s5 |
| 66 | 钵钵鸡 | s1 | 无正确图待来源 |  |  |
| 66 | 钵钵鸡 | s2 | 无正确图待来源 |  |  |
| 66 | 钵钵鸡 | s4 | 无正确图待来源 |  |  |
| 67 | 开水白菜 | s1 | 无正确图待来源 |  |  |
| 67 | 开水白菜 | s2 | 无正确图待来源 |  |  |
| 67 | 开水白菜 | s3 | 无正确图待来源 |  |  |
| 67 | 开水白菜 | s4 | 无正确图待来源 |  |  |
| 68 | 韭菜鸡蛋水饺 | s1 | 无正确图待来源 |  |  |
| 68 | 韭菜鸡蛋水饺 | s3 | 无正确图待来源 |  |  |
| 70 | 氽白肉血肠 | s2 | 无正确图待来源 |  |  |
| 70 | 氽白肉血肠 | s3 | 无正确图待来源 |  |  |
| 70 | 氽白肉血肠 | s4 | 不动 |  |  |
| 71 | 博山酥锅 | s1 | 无正确图待来源 |  |  |
| 71 | 博山酥锅 | s2 | 无正确图待来源 |  |  |
| 71 | 博山酥锅 | s4 | 无正确图待来源 |  |  |
| 72 | 博山豆腐箱 | s2 | 唯一源复制 | s4 |  |
| 72 | 博山豆腐箱 | s3 | 无正确图待来源 |  |  |
| 72 | 博山豆腐箱 | s4 | 无正确图待来源 |  | 图归s2 |
| 72 | 博山豆腐箱 | s5 | 无正确图待来源 |  |  |
| 72 | 博山豆腐箱 | s6 | 无正确图待来源 |  |  |
| 73 | 油焖春笋 | s2 | 无正确图待来源 |  |  |
| 73 | 油焖春笋 | s3 | 无正确图待来源 |  |  |
| 73 | 油焖春笋 | s4 | 无正确图待来源 |  |  |
| 74 | 煨牛肉 | s2 | 无正确图待来源 |  |  |
| 75 | 红烧牛肉 | s2 | 唯一源复制 | s3 |  |
| 75 | 红烧牛肉 | s3 | 无正确图待来源 |  | 图归s2 |
| 75 | 红烧牛肉 | s4 | 不动 |  |  |
| 75 | 红烧牛肉 | s5 | 不动 |  |  |
| 76 | 土豆牛腩 | s1 | 多源待判 | s2,s4 |  |
| 76 | 土豆牛腩 | s2 | 无正确图待来源 |  | 图归s1 |
| 76 | 土豆牛腩 | s3 | 无正确图待来源 |  |  |
| 76 | 土豆牛腩 | s4 | 无正确图待来源 |  | 图归s1 |
| 76 | 土豆牛腩 | s5 | 无正确图待来源 |  |  |
| 77 | 烩牛肉丸子 | s3 | 无正确图待来源 |  |  |
| 77 | 烩牛肉丸子 | s4 | 无正确图待来源 |  |  |
| 78 | 红烧牛肉面 | s2 | 无正确图待来源 |  |  |
| 78 | 红烧牛肉面 | s3 | 无正确图待来源 |  |  |
| 78 | 红烧牛肉面 | s4 | 无正确图待来源 |  |  |
| 80 | 西红柿炖牛腩 | s2 | 无正确图待来源 |  |  |
| 86 | 栗子烧鸡 | s1 | 不动 |  |  |
| 86 | 栗子烧鸡 | s2 | 无正确图待来源 |  | S2补入 |
| 86 | 栗子烧鸡 | s3 | 无正确图待来源 |  | S2补入 |
| 86 | 栗子烧鸡 | s4 | 无正确图待来源 |  | S2补入 |
| 87 | 小鸡炖蘑菇 | s1 | 无正确图待来源 |  | S2补入 |
| 87 | 小鸡炖蘑菇 | s3 | 无正确图待来源 |  | S2补入 |
| 88 | 红烧鲫鱼 | s3 | 唯一源复制 | s4 | S2补入 |
| 88 | 红烧鲫鱼 | s4 | 唯一源复制 | s5 | S2补入 |
| 88 | 红烧鲫鱼 | s5 | 无正确图待来源 |  | S2补入 |
| 89 | 卤鸭头 | s1 | 无正确图待来源 |  | S2补入 |
| 89 | 卤鸭头 | s2 | 唯一源复制 | s1 | S2补入 |
| 89 | 卤鸭头 | s3 | 无正确图待来源 |  |  |
| 89 | 卤鸭头 | s4 | 不动 |  |  |
| 89 | 卤鸭头 | s5 | 无正确图待来源 |  | S2补入 |
| 90 | 卤鸭翅 | s4 | 无正确图待来源 |  | 图归s3 |
| 90 | 卤鸭翅 | s5 | 无正确图待来源 |  | S2补入 |
| 91 | 红烧划水 | s2 | 无正确图待来源 |  | S2补入 |
| 91 | 红烧划水 | s4 | 无正确图待来源 |  | S2补入 |
| 93 | 红烧大虾 | s2 | 唯一源复制 | s3 | S2补入 |
| 93 | 红烧大虾 | s3 | 唯一源复制 | s4 | S2补入 |
| 93 | 红烧大虾 | s4 | 无正确图待来源 |  | S2补入 |
| 94 | 红烧狮子头 | s1 | 无正确图待来源 |  |  |
| 94 | 红烧狮子头 | s2 | 唯一源复制 | s3 | S2补入 |
| 94 | 红烧狮子头 | s3 | 唯一源复制 | s4 | S2补入 |
| 94 | 红烧狮子头 | s4 | 无正确图待来源 |  | S2补入 |
| 95 | 卤藕片 | s1 | 无正确图待来源 |  | S2补入 |
| 95 | 卤藕片 | s3 | 无正确图待来源 |  |  |
| 95 | 卤藕片 | s4 | 无正确图待来源 |  | S2补入 |
| 96 | 笋衣烧肉 | s5 | 不动 |  |  |
| 97 | 腐竹烧肉 | s2 | 无正确图待来源 |  | S2补入 |
| 98 | 红烧肉炖土豆 | s2 | 无正确图待来源 |  | S2补入 |
| 98 | 红烧肉炖土豆 | s3 | 无正确图待来源 |  | S2补入 |
| 98 | 红烧肉炖土豆 | s4 | 无正确图待来源 |  | S2补入 |
| 98 | 红烧肉炖土豆 | s5 | 无正确图待来源 |  |  |
| 98 | 红烧肉炖土豆 | s6 | 无正确图待来源 |  | S2补入 |
| 99 | 梅菜扣肉 | s2 | 无正确图待来源 |  | S2补入 |
| 99 | 梅菜扣肉 | s4 | 无正确图待来源 |  | S2补入 |
| 99 | 梅菜扣肉 | s5 | 无正确图待来源 |  | S2补入 |
| 99 | 梅菜扣肉 | s6 | 无正确图待来源 |  | S2补入 |
| 100 | 红烧肉百叶结 | s4 | 无正确图待来源 |  | S2补入 |
| 103 | 卤大肠 | s2 | 无正确图待来源 |  | S2补入 |
| 103 | 卤大肠 | s3 | 无正确图待来源 |  | S2补入 |
| 103 | 卤大肠 | s4 | 无正确图待来源 |  | S2补入 |
| 103 | 卤大肠 | s5 | 无正确图待来源 |  | S2补入 |
| 103 | 卤大肠 | s6 | 无正确图待来源 |  | S2补入 |
| 103 | 卤大肠 | s7 | 无正确图待来源 |  | S2补入 |
| 104 | 九转大肠 | s2 | 唯一源复制 | s4 | S2补入 |
| 104 | 九转大肠 | s3 | 无正确图待来源 |  | S2补入 |
| 104 | 九转大肠 | s4 | 唯一源复制 | s5 | S2补入 |
| 104 | 九转大肠 | s5 | 唯一源复制 | s6 | S2补入 |
| 104 | 九转大肠 | s6 | 无正确图待来源 |  | S2补入 |
| 105 | 干菜焖肉 | s1 | 无正确图待来源 |  | S2补入 |
| 105 | 干菜焖肉 | s2 | 唯一源复制 | s1 | S2补入 |
| 105 | 干菜焖肉 | s3 | 不动 |  |  |
| 105 | 干菜焖肉 | s4 | 不动 |  |  |
| 106 | 红烧排骨 | s2 | 无正确图待来源 |  | S2补入 |
| 106 | 红烧排骨 | s4 | 唯一源复制 | s2 | S2补入 |
| 106 | 红烧排骨 | s5 | 唯一源复制 | s4 | S2补入 |
| 106 | 红烧排骨 | s6 | 不动 |  |  |
| 107 | 土豆烧排骨 | s1 | 无正确图待来源 |  | S2补入 |
| 107 | 土豆烧排骨 | s2 | 无正确图待来源 |  | S2补入 |
| 107 | 土豆烧排骨 | s4 | 无正确图待来源 |  |  |
| 108 | 卤肉饭 | s1 | 无正确图待来源 |  | S2补入 |
| 109 | 红烧肚裆 | s4 | 无正确图待来源 |  | S2补入 |
| 111 | 红烧甩水 | s2 | 无正确图待来源 |  |  |
| 111 | 红烧甩水 | s3 | 无正确图待来源 |  | S2补入 |
| 111 | 红烧甩水 | s4 | 唯一源复制 | s6 | S2补入 |
| 111 | 红烧甩水 | s5 | 无正确图待来源 |  | S2补入 |
| 111 | 红烧甩水 | s6 | 无正确图待来源 |  | S2补入 |
| 112 | 海参烩蹄筋 | s1 | 无正确图待来源 |  |  |
| 112 | 海参烩蹄筋 | s2 | 无正确图待来源 |  |  |
| 112 | 海参烩蹄筋 | s3 | 无正确图待来源 |  | S2补入 |
| 112 | 海参烩蹄筋 | s4 | 唯一源复制 | s3 | S2补入 |
| 112 | 海参烩蹄筋 | s5 | 无正确图待来源 |  | S2补入 |
| 113 | 红烧梭子蟹 | s2 | 唯一源复制 | s3 | S2补入 |
| 113 | 红烧梭子蟹 | s3 | 唯一源复制 | s2 | S2补入 |
| 114 | 红烧瓦块鱼 | s1 | 无正确图待来源 |  |  |
| 114 | 红烧瓦块鱼 | s3 | 无正确图待来源 |  |  |
| 114 | 红烧瓦块鱼 | s5 | 无正确图待来源 |  | S2补入 |
| 115 | 红烧豆腐 | s1 | 无正确图待来源 |  | S2补入 |
| 115 | 红烧豆腐 | s2 | 无正确图待来源 |  | S2补入 |
| 115 | 红烧豆腐 | s3 | 唯一源复制 | s0 | S2补入 |
| 116 | 红烧冬瓜 | s2 | 无正确图待来源 |  |  |
| 116 | 红烧冬瓜 | s3 | 唯一源复制 | s4 | S2补入 |
| 116 | 红烧冬瓜 | s4 | 无正确图待来源 |  | S2补入 |
| 117 | 红烧鲴鱼 | s1 | 无正确图待来源 |  |  |
| 117 | 红烧鲴鱼 | s2 | 无正确图待来源 |  | S2补入 |
| 117 | 红烧鲴鱼 | s3 | 不动 |  |  |
| 117 | 红烧鲴鱼 | s4 | 无正确图待来源 |  | 图归s5 |
| 117 | 红烧鲴鱼 | s5 | 唯一源复制 | s4 |  |
| 117 | 红烧鲴鱼 | s6 | 唯一源复制 | s5 |  |
| 117 | 红烧鲴鱼 | s7 | 不动 |  |  |
| 119 | 红糖糍粑 | s1 | 无正确图待来源 |  |  |
| 119 | 红糖糍粑 | s3 | 无正确图待来源 |  | S2补入 |
| 120 | 红糖馒头 | s1 | 无正确图待来源 |  | S2补入 |
| 121 | 珍珠奶茶 | s1 | 无正确图待来源 |  |  |
| 121 | 珍珠奶茶 | s3 | 无正确图待来源 |  | S2补入 |
| 122 | 黄油玉米拉面 | s1 | 无正确图待来源 |  | S2补入 |
| 122 | 黄油玉米拉面 | s2 | 无正确图待来源 |  |  |
| 122 | 黄油玉米拉面 | s3 | 无正确图待来源 |  |  |
| 123 | 白菜猪肉水饺 | s3 | 唯一源复制 | s4 | S2补入 |
| 123 | 白菜猪肉水饺 | s4 | 无正确图待来源 |  | S2补入 |
| 124 | 白菜炖豆腐 | s1 | 无正确图待来源 |  | S2补入 |
| 124 | 白菜炖豆腐 | s3 | 唯一源复制 | s0 | S2补入 |
| 126 | 拔丝红薯 | s2 | 不动 |  |  |
| 126 | 拔丝红薯 | s3 | 无正确图待来源 |  |  |
| 126 | 拔丝红薯 | s4 | 无正确图待来源 |  |  |
| 126 | 拔丝红薯 | s5 | 无正确图待来源 |  |  |
| 126 | 拔丝红薯 | s6 | 无正确图待来源 |  |  |
| 128 | 牛肉丸 | s3 | 无正确图待来源 |  | S2补入 |
| 128 | 牛肉丸 | s4 | 无正确图待来源 |  | S2补入 |
| 128 | 牛肉丸 | s5 | 唯一源复制 | s3 | S2补入 |
| 129 | 牛肉肠粉 | s1 | 无正确图待来源 |  |  |
| 129 | 牛肉肠粉 | s2 | 无正确图待来源 |  |  |
| 129 | 牛肉肠粉 | s3 | 无正确图待来源 |  |  |
| 129 | 牛肉肠粉 | s4 | 唯一源复制 | s5 | S2补入 |
| 129 | 牛肉肠粉 | s5 | 无正确图待来源 |  | S2补入 |
| 131 | 广式萝卜牛腩 | s1 | 无正确图待来源 |  |  |
| 131 | 广式萝卜牛腩 | s2 | 无正确图待来源 |  | S2补入 |
| 131 | 广式萝卜牛腩 | s4 | 无正确图待来源 |  |  |
| 132 | 广式牛杂 | s1 | 无正确图待来源 |  |  |
| 132 | 广式牛杂 | s2 | 不动 |  |  |
| 132 | 广式牛杂 | s3 | 无正确图待来源 |  | S2补入 |
| 132 | 广式牛杂 | s5 | 不动 |  |  |
| 133 | 萝卜炖排骨 | s1 | 无正确图待来源 |  | S2补入 |
| 134 | 广式烧腊 | s1 | 无正确图待来源 |  | S2补入 |
| 134 | 广式烧腊 | s2 | 无正确图待来源 |  |  |
| 134 | 广式烧腊 | s3 | 不动 |  |  |
| 134 | 广式烧腊 | s4 | 无正确图待来源 |  |  |
| 134 | 广式烧腊 | s5 | 无正确图待来源 |  |  |
| 134 | 广式烧腊 | s6 | 不动 |  |  |
| 135 | 广式鱼头煲 | s2 | 无正确图待来源 |  |  |
| 135 | 广式鱼头煲 | s3 | 不动 |  |  |
| 135 | 广式鱼头煲 | s4 | 无正确图待来源 |  | S2补入 |
| 136 | 广式腊味糯米饭 | s2 | 无正确图待来源 |  | S2补入 |
| 136 | 广式腊味糯米饭 | s3 | 唯一源复制 | s2 | S2补入 |
| 136 | 广式腊味糯米饭 | s5 | 无正确图待来源 |  |  |
| 137 | 广式月饼 | s5 | 无正确图待来源 |  | S2补入 |
| 138 | 凉粉 | s1 | 无正确图待来源 |  | S2补入 |
| 138 | 凉粉 | s2 | 无正确图待来源 |  | S2补入 |
| 138 | 凉粉 | s3 | 无正确图待来源 |  | S2补入 |
| 138 | 凉粉 | s4 | 唯一源复制 | s1 | S2补入 |
| 138 | 凉粉 | s5 | 不动 |  |  |
| 139 | 凤凰奶糊 | s3 | 无正确图待来源 |  | S2补入 |
| 140 | 排骨玉米汤 | s1 | 无正确图待来源 |  | S2补入 |
| 141 | 盐焗鸡翅 | s1 | 无正确图待来源 |  |  |
| 141 | 盐焗鸡翅 | s2 | 无正确图待来源 |  | S2补入 |
| 141 | 盐焗鸡翅 | s3 | 无正确图待来源 |  | S2补入 |
| 141 | 盐焗鸡翅 | s4 | 无正确图待来源 |  |  |
| 142 | 广式炒鲜奶 | s2 | 唯一源复制 | s3 | S2补入 |
| 142 | 广式炒鲜奶 | s3 | 无正确图待来源 |  | S2补入 |
| 143 | 广式啫啫鸡 | s1 | 不动 |  |  |
| 143 | 广式啫啫鸡 | s2 | 不动 |  |  |
| 143 | 广式啫啫鸡 | s3 | 无正确图待来源 |  | S2补入 |
| 143 | 广式啫啫鸡 | s4 | 不动 |  |  |
| 143 | 广式啫啫鸡 | s5 | 不动 |  |  |
| 144 | 老火靓汤 | s1 | NOTFOUND |  |  |
| 144 | 老火靓汤 | s2 | 无正确图待来源 |  | S2补入 |
| 144 | 老火靓汤 | s3 | NOTFOUND |  |  |
| 144 | 老火靓汤 | s4 | 无正确图待来源 |  | S2补入 |
| 145 | 豉油皇大肠 | s1 | 无正确图待来源 |  |  |
| 145 | 豉油皇大肠 | s2 | 唯一源复制 | s3 | S2补入 |
| 145 | 豉油皇大肠 | s3 | 无正确图待来源 |  | S2补入 |
| 145 | 豉油皇大肠 | s4 | 无正确图待来源 |  |  |
| 146 | 豉油鸡 | s1 | 无正确图待来源 |  | S2补入 |
| 146 | 豉油鸡 | s2 | 唯一源复制 | s1 | S2补入 |
| 146 | 豉油鸡 | s4 | 无正确图待来源 |  | S2补入 |
| 147 | 豉汁蒸白鳝 | s2 | 无正确图待来源 |  |  |
| 147 | 豉汁蒸白鳝 | s3 | 唯一源复制 | s4 | S2补入 |
| 147 | 豉汁蒸白鳝 | s4 | 无正确图待来源 |  | S2补入 |
| 148 | 清蒸鲈鱼 | s1 | 无正确图待来源 |  |  |
| 148 | 清蒸鲈鱼 | s2 | 无正确图待来源 |  | 图归s5 |
| 148 | 清蒸鲈鱼 | s3 | 唯一源复制 | s4 | S2补入 |
| 148 | 清蒸鲈鱼 | s4 | 无正确图待来源 |  | S2补入 |
| 149 | 豉汁蒸排骨 | s1 | 唯一源复制 | s4 | S2补入 |
| 149 | 豉汁蒸排骨 | s2 | 无正确图待来源 |  | S2补入 |
| 149 | 豉汁蒸排骨 | s3 | 无正确图待来源 |  | S2补入 |
| 149 | 豉汁蒸排骨 | s4 | 唯一源复制 | s2 | S2补入 |
| 149 | 豉汁蒸排骨 | s5 | 唯一源复制 | s3 | S2补入 |
| 150 | 广式萝卜糕 | s1 | 无正确图待来源 |  |  |
| 150 | 广式萝卜糕 | s3 | 不动 |  |  |
| 150 | 广式萝卜糕 | s4 | 无正确图待来源 |  | S2补入 |
| 150 | 广式萝卜糕 | s5 | 无正确图待来源 |  | S2补入 |
| 150 | 广式萝卜糕 | s6 | 无正确图待来源 |  | S2补入 |
| 151 | 糖醋带鱼 | s2 | 无正确图待来源 |  | S2补入 |
| 151 | 糖醋带鱼 | s3 | 唯一源复制 | s2 | S2补入 |
| 151 | 糖醋带鱼 | s5 | 无正确图待来源 |  |  |
| 151 | 糖醋带鱼 | s6 | 无正确图待来源 |  | S2补入 |
| 152 | 番薯糖水 | s2 | 无正确图待来源 |  | S2补入 |
| 152 | 番薯糖水 | s3 | 无正确图待来源 |  | S2补入 |
| 152 | 番薯糖水 | s4 | 唯一源复制 | s2 | S2补入 |
| 153 | 广式糖水 | s1 | 无正确图待来源 |  |  |
| 153 | 广式糖水 | s2 | 无正确图待来源 |  |  |
| 153 | 广式糖水 | s3 | 无正确图待来源 |  |  |
| 153 | 广式糖水 | s4 | 无正确图待来源 |  |  |
| 153 | 广式糖水 | s5 | 无正确图待来源 |  |  |
| 155 | 豆腐青菜汤 | s1 | 无正确图待来源 |  |  |
| 155 | 豆腐青菜汤 | s2 | 不动 |  |  |
| 155 | 豆腐青菜汤 | s3 | 无正确图待来源 |  | S2补入 |
| 156 | 拔丝苹果 | s2 | 无正确图待来源 |  |  |
| 156 | 拔丝苹果 | s3 | 唯一源复制 | s4 | S2补入 |
| 156 | 拔丝苹果 | s4 | 无正确图待来源 |  | S2补入 |
| 158 | 铁锅炖鱼 | s2 | 无正确图待来源 |  | S2补入 |
| 158 | 铁锅炖鱼 | s3 | 唯一源复制 | s2 | S2补入 |
| 159 | 皮蛋瘦肉粥 | s1 | 不动 |  |  |
| 159 | 皮蛋瘦肉粥 | s2 | 无正确图待来源 |  |  |
| 159 | 皮蛋瘦肉粥 | s4 | 无正确图待来源 |  | S2补入 |
| 160 | 皮蛋豆腐 | s2 | 无正确图待来源 |  | S2补入 |
| 160 | 皮蛋豆腐 | s3 | NOTFOUND |  |  |
| 160 | 皮蛋豆腐 | s4 | 唯一源复制 | s5 | S2补入 |
| 160 | 皮蛋豆腐 | s5 | 无正确图待来源 |  | S2补入 |
| 166 | 素火腿 | s2 | 无正确图待来源 |  | S2补入 |
| 166 | 素火腿 | s3 | 无正确图待来源 |  |  |
| 166 | 素火腿 | s4 | 无正确图待来源 |  | S2补入 |
| 167 | 潮汕牛肉丸汤 | s1 | 无正确图待来源 |  |  |
| 167 | 潮汕牛肉丸汤 | s2 | 不动 |  |  |
| 167 | 潮汕牛肉丸汤 | s3 | 无正确图待来源 |  | S2补入 |
| 168 | 潮汕牛肉丸 | s2 | 不动 |  |  |
| 168 | 潮汕牛肉丸 | s3 | 不动 |  |  |
| 168 | 潮汕牛肉丸 | s4 | 无正确图待来源 |  | S2补入 |
| 169 | 潮汕牛肉火锅 | s1 | 无正确图待来源 |  | S2补入 |
| 169 | 潮汕牛肉火锅 | s2 | 无正确图待来源 |  | S2补入 |
| 169 | 潮汕牛肉火锅 | s3 | 无正确图待来源 |  | S2补入 |
| 169 | 潮汕牛肉火锅 | s4 | 唯一源复制 | s2 | S2补入 |
| 170 | 潮汕砂锅粥 | s1 | 无正确图待来源 |  |  |
| 170 | 潮汕砂锅粥 | s2 | 无正确图待来源 |  |  |
| 170 | 潮汕砂锅粥 | s3 | 无正确图待来源 |  |  |
| 170 | 潮汕砂锅粥 | s4 | 无正确图待来源 |  | S2补入 |
| 170 | 潮汕砂锅粥 | s5 | 无正确图待来源 |  |  |
| 171 | 叉烧 | s1 | 无正确图待来源 |  | S2补入 |
| 171 | 叉烧 | s2 | NOTFOUND |  |  |
| 171 | 叉烧 | s3 | NOTFOUND |  |  |
| 171 | 叉烧 | s4 | 无正确图待来源 |  | S2补入 |
| 172 | 叉烧饭 | s1 | 无正确图待来源 |  | S2补入 |
| 172 | 叉烧饭 | s2 | 唯一源复制 | s4 | S2补入 |
| 172 | 叉烧饭 | s3 | 唯一源复制 | s1 | S2补入 |
| 172 | 叉烧饭 | s4 | 唯一源复制 | s5 | S2补入 |
| 172 | 叉烧饭 | s5 | 无正确图待来源 |  | S2补入 |
| 172 | 叉烧饭 | s6 | 不动 |  |  |
| 173 | 肠粉（叉烧） | s2 | 无正确图待来源 |  | S2补入 |
| 173 | 肠粉（叉烧） | s3 | 无正确图待来源 |  |  |
| 173 | 肠粉（叉烧） | s4 | 无正确图待来源 |  |  |
| 173 | 肠粉（叉烧） | s5 | 无正确图待来源 |  |  |
| 174 | 叉烧拉面 | s1 | 无正确图待来源 |  | S2补入 |
| 174 | 叉烧拉面 | s2 | 无正确图待来源 |  | S2补入 |
| 174 | 叉烧拉面 | s3 | 无正确图待来源 |  | S2补入 |
| 175 | 包公鱼 | s2 | 无正确图待来源 |  | S2补入 |
| 175 | 包公鱼 | s3 | 无正确图待来源 |  | S2补入 |
| 175 | 包公鱼 | s4 | 唯一源复制 | s3 | S2补入 |
| 175 | 包公鱼 | s5 | 无正确图待来源 |  | S2补入 |
| 175 | 包公鱼 | s6 | 无正确图待来源 |  | S2补入 |
| 175 | 包公鱼 | s7 | 不动 |  |  |
| 176 | 甜水面 | s1 | 无正确图待来源 |  | S2补入 |
| 176 | 甜水面 | s2 | 唯一源复制 | s4 | S2补入 |
| 176 | 甜水面 | s3 | 唯一源复制 | s1 | S2补入 |
| 176 | 甜水面 | s4 | 无正确图待来源 |  | S2补入 |
| 177 | 樱桃肉 | s3 | 唯一源复制 | s4 | S2补入 |
| 177 | 樱桃肉 | s4 | 无正确图待来源 |  | S2补入 |
| 178 | 板栗粥 | s1 | 无正确图待来源 |  | S2补入 |
| 178 | 板栗粥 | s3 | 唯一源复制 | s1 | S2补入 |
| 179 | 肠粉 | s7 | 无正确图待来源 |  | S2补入 |
| 180 | 香菇鸡肉粥 | s1 | 唯一源复制 | s3 | S2补入 |
| 180 | 香菇鸡肉粥 | s3 | 无正确图待来源 |  | S2补入 |
| 181 | 鸡冠饺 | s1 | 无正确图待来源 |  |  |
| 181 | 鸡冠饺 | s2 | 无正确图待来源 |  |  |
| 181 | 鸡冠饺 | s3 | 无正确图待来源 |  |  |
| 181 | 鸡冠饺 | s4 | 无正确图待来源 |  |  |
| 182 | 咖喱鸡饭 | s2 | 无正确图待来源 |  | S2补入 |
| 182 | 咖喱鸡饭 | s3 | 唯一源复制 | s2 | S2补入 |
| 182 | 咖喱鸡饭 | s5 | 无正确图待来源 |  |  |
| 183 | 鸡茸金丝笋 | s1 | 无正确图待来源 |  | S2补入 |
| 183 | 鸡茸金丝笋 | s3 | 无正确图待来源 |  | S2补入 |
| 183 | 鸡茸金丝笋 | s4 | 唯一源复制 | s3 | S2补入 |
| 184 | 香菇鸡汤 | s5 | 无正确图待来源 |  | S2补入 |
| 185 | 鸡白汤拉面 | s1 | 无正确图待来源 |  |  |
| 185 | 鸡白汤拉面 | s2 | 无正确图待来源 |  |  |
| 185 | 鸡白汤拉面 | s3 | 无正确图待来源 |  | S2补入 |
| 185 | 鸡白汤拉面 | s4 | 无正确图待来源 |  |  |
| 187 | 凉拌藕片 | s2 | 无正确图待来源 |  | S2补入 |
| 187 | 凉拌藕片 | s3 | 无正确图待来源 |  | S2补入 |
| 187 | 凉拌藕片 | s5 | 唯一源复制 | s6 | S2补入 |
| 187 | 凉拌藕片 | s6 | 无正确图待来源 |  | S2补入 |
| 188 | 凉拌茄子 | s2 | 无正确图待来源 |  | S2补入 |
| 188 | 凉拌茄子 | s3 | 唯一源复制 | s2 | S2补入 |
| 188 | 凉拌茄子 | s4 | 唯一源复制 | s3 | S2补入 |
| 188 | 凉拌茄子 | s5 | 唯一源复制 | s4 | S2补入 |
| 188 | 凉拌茄子 | s6 | 不动 |  |  |
| 189 | 凉拌秋葵 | s4 | 不动 |  |  |
| 189 | 凉拌秋葵 | s5 | 无正确图待来源 |  | S2补入 |
| 191 | 山药粥 | s1 | 无正确图待来源 |  |  |
| 191 | 山药粥 | s2 | 不动 |  |  |
| 191 | 山药粥 | s3 | 不动 |  |  |
| 191 | 山药粥 | s4 | 不动 |  |  |
| 192 | 山药排骨汤 | s1 | 无正确图待来源 |  | S2补入 |
| 192 | 山药排骨汤 | s2 | 无正确图待来源 |  |  |
| 192 | 山药排骨汤 | s4 | 无正确图待来源 |  | S2补入 |
| 193 | 重庆小面 | s1 | 无正确图待来源 |  |  |
| 193 | 重庆小面 | s2 | 无正确图待来源 |  |  |
| 193 | 重庆小面 | s3 | 无正确图待来源 |  | S2补入 |
| 195 | 臭鳜鱼 | s2 | 无正确图待来源 |  | S2补入 |
| 195 | 臭鳜鱼 | s3 | 唯一源复制 | s2 | S2补入 |
| 197 | 菊花茶 | s1 | 无正确图待来源 |  |  |
| 197 | 菊花茶 | s2 | 无正确图待来源 |  |  |
| 197 | 菊花茶 | s3 | 无正确图待来源 |  |  |
| 198 | 粢饭团 | s1 | 无正确图待来源 |  | S2补入 |
| 200 | 番茄牛腩煲 | s3 | 无正确图待来源 |  | S2补入 |
| 200 | 番茄牛腩煲 | s4 | 无正确图待来源 |  |  |
| 200 | 番茄牛腩煲 | s5 | 唯一源复制 | s6 | S2补入 |
| 200 | 番茄牛腩煲 | s6 | 无正确图待来源 |  | S2补入 |
| 201 | 砂锅豆腐煲 | s2 | 无正确图待来源 |  |  |
| 201 | 砂锅豆腐煲 | s3 | 无正确图待来源 |  | 图归s4 |
| 201 | 砂锅豆腐煲 | s4 | 唯一源复制 | s5 | S2补入 |
| 201 | 砂锅豆腐煲 | s5 | 唯一源复制 | s6 | S2补入 |
| 201 | 砂锅豆腐煲 | s6 | 无正确图待来源 |  | S2补入 |
| 203 | 砂锅白肉 | s1 | 无正确图待来源 |  |  |
| 203 | 砂锅白肉 | s2 | 无正确图待来源 |  | S2补入 |
| 203 | 砂锅白肉 | s4 | 无正确图待来源 |  | S2补入 |
| 203 | 砂锅白肉 | s5 | 无正确图待来源 |  |  |
| 204 | 清炖牛肋条 | s1 | 无正确图待来源 |  | S2补入 |
| 204 | 清炖牛肋条 | s2 | 唯一源复制 | s1 | S2补入 |
| 204 | 清炖牛肋条 | s3 | 唯一源复制 | s2 | S2补入 |
| 205 | 清炖狮子头 | s2 | 无正确图待来源 |  | S2补入 |
| 210 | 椰汁西米露 | s2 | 无正确图待来源 |  | S2补入 |
| 210 | 椰汁西米露 | s4 | 唯一源复制 | s2 | S2补入 |
| 210 | 椰汁西米露 | s5 | 不动 |  |  |
| 214 | 凉拌毛肚 | s1 | 无正确图待来源 |  |  |
| 214 | 凉拌毛肚 | s2 | 无正确图待来源 |  |  |
| 214 | 凉拌毛肚 | s3 | 无正确图待来源 |  | 图归s5 |
| 214 | 凉拌毛肚 | s4 | 无正确图待来源 |  | S2补入 |
| 214 | 凉拌毛肚 | s5 | 不动 |  |  |
| 215 | 凉拌土豆丝 | s2 | 唯一源复制 | s3 | S2补入 |
| 215 | 凉拌土豆丝 | s3 | 无正确图待来源 |  | S2补入 |
| 221 | 蟹壳黄 | s1 | 无正确图待来源 |  |  |
| 221 | 蟹壳黄 | s2 | 无正确图待来源 |  | 图归s4 |
| 221 | 蟹壳黄 | s4 | 唯一源复制 | s5 | S2补入 |
| 221 | 蟹壳黄 | s5 | 无正确图待来源 |  | S2补入 |
| 222 | 脆皮炸子鸡 | s1 | 唯一源复制 | s2 | S2补入 |
| 222 | 脆皮炸子鸡 | s2 | 无正确图待来源 |  | S2补入 |
| 222 | 脆皮炸子鸡 | s3 | 唯一源复制 | s1 | S2补入 |
| 223 | 榴莲酥 | s1 | 无正确图待来源 |  |  |
| 223 | 榴莲酥 | s2 | 无正确图待来源 |  |  |
| 223 | 榴莲酥 | s3 | 唯一源复制 | s4 | S2补入 |
| 223 | 榴莲酥 | s4 | 无正确图待来源 |  | S2补入 |
| 224 | 鱼香脆皮鱼 | s1 | 不动 |  |  |
| 224 | 鱼香脆皮鱼 | s2 | 无正确图待来源 |  | 图归s3 |
| 224 | 鱼香脆皮鱼 | s3 | 无正确图待来源 |  | S2补入 |
| 224 | 鱼香脆皮鱼 | s4 | 不动 |  |  |
| 224 | 鱼香脆皮鱼 | s5 | 不动 |  |  |
| 224 | 鱼香脆皮鱼 | s6 | 不动 |  |  |
| 225 | 溜肉段 | s3 | 无正确图待来源 |  | 图归s2 |
| 225 | 溜肉段 | s4 | 无正确图待来源 |  | S2补入 |
| 225 | 溜肉段 | s5 | 无正确图待来源 |  |  |
| 238 | 水晶肘子 | s1 | 无正确图待来源 |  |  |
| 238 | 水晶肘子 | s2 | 不动 |  |  |
| 238 | 水晶肘子 | s3 | 不动 |  |  |
| 238 | 水晶肘子 | s4 | 不动 |  |  |
| 238 | 水晶肘子 | s5 | 无正确图待来源 |  | S2补入 |
| 238 | 水晶肘子 | s6 | 无正确图待来源 |  | S2补入 |
| 239 | 孜然牛肉 | s1 | 无正确图待来源 |  |  |
| 239 | 孜然牛肉 | s2 | 无正确图待来源 |  |  |
| 239 | 孜然牛肉 | s3 | 无正确图待来源 |  | S2补入 |
| 240 | 孜然羊肉 | s2 | 无正确图待来源 |  | S2补入 |
| 241 | 孜然羊肉串 | s1 | 不动 |  |  |
| 241 | 孜然羊肉串 | s2 | 无正确图待来源 |  |  |
| 241 | 孜然羊肉串 | s3 | 无正确图待来源 |  | S2补入 |
| 242 | 孜然土豆片 | s2 | 无正确图待来源 |  | S2补入 |
| 242 | 孜然土豆片 | s3 | 无正确图待来源 |  | 图归s4 |
| 242 | 孜然土豆片 | s4 | 唯一源复制 | s3 |  |
| 242 | 孜然土豆片 | s5 | 无正确图待来源 |  | 图归s6 |
| 242 | 孜然土豆片 | s6 | 多源待判 | s4,s5 |  |
| 243 | 咖喱牛肉 | s1 | 无正确图待来源 |  |  |
| 243 | 咖喱牛肉 | s2 | 唯一源复制 | s4 | S2补入 |
| 243 | 咖喱牛肉 | s3 | 无正确图待来源 |  | S2补入 |
| 243 | 咖喱牛肉 | s4 | 唯一源复制 | s5 | S2补入 |
| 243 | 咖喱牛肉 | s5 | 无正确图待来源 |  | S2补入 |
| 244 | 咖喱牛腩 | s3 | 无正确图待来源 |  | S2补入 |
| 244 | 咖喱牛腩 | s4 | 无正确图待来源 |  | S2补入 |
| 244 | 咖喱牛腩 | s5 | 无正确图待来源 |  | 图归s4 |
| 244 | 咖喱牛腩 | s6 | 无正确图待来源 |  |  |
| 245 | 樟茶鸭子 | s1 | 无正确图待来源 |  | S2补入 |
| 245 | 樟茶鸭子 | s2 | 无正确图待来源 |  |  |
| 245 | 樟茶鸭子 | s3 | 无正确图待来源 |  | 图归s5 |
| 245 | 樟茶鸭子 | s4 | 无正确图待来源 |  |  |
| 245 | 樟茶鸭子 | s5 | 不动 |  |  |
| 246 | 老爸红烧带鱼 | s1 | 无正确图待来源 |  |  |
| 246 | 老爸红烧带鱼 | s3 | 唯一源复制 | s4 | S2补入 |
| 246 | 老爸红烧带鱼 | s4 | 唯一源复制 | s6 | S2补入 |
| 246 | 老爸红烧带鱼 | s5 | 无正确图待来源 |  | S2补入 |
| 246 | 老爸红烧带鱼 | s6 | 唯一源复制 | s7 | S2补入 |
| 246 | 老爸红烧带鱼 | s7 | 无正确图待来源 |  | S2补入 |
| 247 | 大理乳扇沙琪玛 | s2 | 唯一源复制 | s3 | S2补入 |
| 247 | 大理乳扇沙琪玛 | s3 | 唯一源复制 | s4 | S2补入 |
| 247 | 大理乳扇沙琪玛 | s4 | 无正确图待来源 |  | S2补入 |
| 249 | 担担面 | s2 | 唯一源复制 | s4 | S2补入 |
| 249 | 担担面 | s4 | 无正确图待来源 |  | S2补入 |
| 250 | 蛋烘糕 | s1 | 无正确图待来源 |  | S2补入 |
| 250 | 蛋烘糕 | s2 | 无正确图待来源 |  | S2补入 |
| 250 | 蛋烘糕 | s3 | 无正确图待来源 |  |  |
| 251 | 单县羊肉汤 | s1 | 无正确图待来源 |  | S2补入 |
| 251 | 单县羊肉汤 | s2 | 无正确图待来源 |  |  |
| 251 | 单县羊肉汤 | s3 | 无正确图待来源 |  |  |
| 251 | 单县羊肉汤 | s4 | 无正确图待来源 |  |  |
| 251 | 单县羊肉汤 | s5 | 无正确图待来源 |  |  |
| 251 | 单县羊肉汤 | s6 | 无正确图待来源 |  | S2补入 |
| 252 | 拆烩鲢鱼头 | s2 | 唯一源复制 | s7 | S2补入 |
| 252 | 拆烩鲢鱼头 | s3 | 无正确图待来源 |  | S2补入 |
| 252 | 拆烩鲢鱼头 | s4 | 唯一源复制 | s5 | S2补入 |
| 252 | 拆烩鲢鱼头 | s5 | 无正确图待来源 |  | S2补入 |
| 252 | 拆烩鲢鱼头 | s6 | 无正确图待来源 |  | S2补入 |
| 252 | 拆烩鲢鱼头 | s7 | 唯一源复制 | s4 | S2补入 |
| 253 | 得莫利炖鲫鱼 | s1 | 无正确图待来源 |  |  |
| 253 | 得莫利炖鲫鱼 | s2 | 不动 |  |  |
| 253 | 得莫利炖鲫鱼 | s3 | 不动 |  |  |
| 253 | 得莫利炖鲫鱼 | s4 | 不动 |  |  |
| 253 | 得莫利炖鲫鱼 | s5 | 无正确图待来源 |  | S2补入 |
| 254 | 地三鲜 | s2 | 无正确图待来源 |  | S2补入 |
| 254 | 地三鲜 | s4 | 无正确图待来源 |  | S2补入 |
| 254 | 地三鲜 | s5 | 唯一源复制 | s4 | S2补入 |
| 258 | 东安子鸡 | s2 | 无正确图待来源 |  | S2补入 |
| 258 | 东安子鸡 | s3 | 唯一源复制 | s4 | S2补入 |
| 258 | 东安子鸡 | s4 | 唯一源复制 | s3 | S2补入 |
| 258 | 东安子鸡 | s5 | 不动 |  |  |
| 260 | 东坡肉 | s10 | 不动 |  |  |
| 260 | 东坡肉 | s6 | 无正确图待来源 |  | S2补入 |
| 261 | 干烧四宝 | s1 | 无正确图待来源 |  |  |
| 261 | 干烧四宝 | s2 | 无正确图待来源 |  |  |
| 261 | 干烧四宝 | s3 | 无正确图待来源 |  |  |
| 261 | 干烧四宝 | s4 | 无正确图待来源 |  |  |
| 261 | 干烧四宝 | s5 | 无正确图待来源 |  |  |
| 261 | 干烧四宝 | s6 | 无正确图待来源 |  |  |
| 261 | 干烧四宝 | s7 | 无正确图待来源 |  |  |
| 262 | 干烧鲤鱼 | s2 | 无正确图待来源 |  | S2补入 |
| 262 | 干烧鲤鱼 | s3 | 无正确图待来源 |  |  |
| 263 | 干烧黄花鱼 | s2 | 唯一源复制 | s3 | S2补入 |
| 263 | 干烧黄花鱼 | s3 | 无正确图待来源 |  | S2补入 |
| 263 | 干烧黄花鱼 | s5 | 无正确图待来源 |  | S2补入 |
| 264 | 干炒牛河 | s3 | 无正确图待来源 |  |  |
| 264 | 干炒牛河 | s4 | 无正确图待来源 |  | S2补入 |
| 265 | 干煸杏鲍菇 | s2 | 无正确图待来源 |  | S2补入 |
| 267 | 干煸牛肉丝 | s2 | 无正确图待来源 |  |  |
| 267 | 干煸牛肉丝 | s3 | 无正确图待来源 |  |  |
| 267 | 干煸牛肉丝 | s4 | 无正确图待来源 |  |  |
| 267 | 干煸牛肉丝 | s5 | 无正确图待来源 |  |  |
| 268 | 干煸茧蛹 | s3 | 无正确图待来源 |  |  |
| 269 | 干锅花菜 | s2 | 无正确图待来源 |  |  |
| 269 | 干锅花菜 | s3 | 无正确图待来源 |  | S2补入 |
| 270 | 干锅干页豆腐 | s2 | 无正确图待来源 |  | S2补入 |
| 270 | 干锅干页豆腐 | s3 | 唯一源复制 | s2 | S2补入 |
| 271 | 干锅肥肠 | s2 | 无正确图待来源 |  | S2补入 |
| 272 | 干锅土豆片 | s2 | 唯一源复制 | s4 | S2补入 |
| 272 | 干锅土豆片 | s3 | 无正确图待来源 |  | 图归s1 |
| 272 | 干锅土豆片 | s4 | 无正确图待来源 |  | S2补入 |
| 272 | 干锅土豆片 | s5 | 无正确图待来源 |  | 图归s4 |
| 273 | 鸭血 | s1 | 不动 |  |  |
| 273 | 鸭血 | s2 | 无正确图待来源 |  | 图归s3 |
| 273 | 鸭血 | s3 | 无正确图待来源 |  | S2补入 |
| 273 | 鸭血 | s4 | 唯一源复制 | s3 | S2补入 |
| 275 | 鸡蛋灌饼 | s2 | 唯一源复制 | s4 | S2补入 |
| 275 | 鸡蛋灌饼 | s3 | 无正确图待来源 |  | S2补入 |
| 275 | 鸡蛋灌饼 | s4 | 无正确图待来源 |  | S2补入 |
| 277 | 蛋炒饭 | s4 | 无正确图待来源 |  |  |
| 278 | 八宝粥 | s2 | 不动 |  |  |
| 279 | 八宝红鲟饭 | s1 | 唯一源复制 | s2 | S2补入 |
| 279 | 八宝红鲟饭 | s2 | 唯一源复制 | s1 | S2补入 |
| 279 | 八宝红鲟饭 | s4 | 无正确图待来源 |  |  |
| 281 | 耳朵眼炸糕 | s2 | 无正确图待来源 |  | S2补入 |
| 283 | 家传卤味拼盘 | s1 | 不动 |  |  |
| 283 | 家传卤味拼盘 | s2 | 无正确图待来源 |  | S2补入 |
| 284 | 家传老鸭汤 | s3 | 无正确图待来源 |  |  |
| 284 | 家传老鸭汤 | s4 | 无正确图待来源 |  | S2补入 |
| 284 | 家传老鸭汤 | s5 | 无正确图待来源 |  |  |
| 284 | 家传老鸭汤 | s6 | 无正确图待来源 |  | S2补入 |
| 285 | 家传秘方烧鸡 | s1 | 无正确图待来源 |  |  |
| 285 | 家传秘方烧鸡 | s2 | 无正确图待来源 |  |  |
| 285 | 家传秘方烧鸡 | s3 | 无正确图待来源 |  |  |
| 285 | 家传秘方烧鸡 | s4 | 无正确图待来源 |  |  |
| 285 | 家传秘方烧鸡 | s5 | 无正确图待来源 |  |  |
| 285 | 家传秘方烧鸡 | s6 | 无正确图待来源 |  |  |
| 285 | 家传秘方烧鸡 | s7 | 无正确图待来源 |  |  |
| 286 | 家传糖醋里脊 | s1 | 无正确图待来源 |  | S2补入 |
| 286 | 家传糖醋里脊 | s3 | 唯一源复制 | s5 | S2补入 |
| 286 | 家传糖醋里脊 | s4 | 无正确图待来源 |  |  |
| 286 | 家传糖醋里脊 | s5 | 无正确图待来源 |  | S2补入 |
| 287 | 农家小炒肉 | s2 | 无正确图待来源 |  | S2补入 |
| 287 | 农家小炒肉 | s3 | 无正确图待来源 |  | S2补入 |
| 288 | 腐乳肉 | s1 | 无正确图待来源 |  |  |
| 288 | 腐乳肉 | s2 | 唯一源复制 | s4 | S2补入 |
| 288 | 腐乳肉 | s3 | 无正确图待来源 |  |  |
| 288 | 腐乳肉 | s4 | 无正确图待来源 |  | S2补入 |
| 288 | 腐乳肉 | s5 | 无正确图待来源 |  | S2补入 |
| 288 | 腐乳肉 | s6 | 无正确图待来源 |  |  |
| 289 | 糟毛豆 | s2 | 无正确图待来源 |  | S2补入 |
| 289 | 糟毛豆 | s3 | 无正确图待来源 |  |  |
| 289 | 糟毛豆 | s4 | 无正确图待来源 |  |  |
| 289 | 糟毛豆 | s5 | 无正确图待来源 |  |  |
| 289 | 糟毛豆 | s6 | 无正确图待来源 |  |  |
| 289 | 糟毛豆 | s7 | 不动 |  |  |
| 290 | 浆水鱼鱼 | s2 | 不动 |  |  |
| 293 | 鱼丸汤 | s1 | 无正确图待来源 |  |  |
| 294 | 鱼头豆腐汤 | s1 | 无正确图待来源 |  |  |
| 294 | 鱼头豆腐汤 | s2 | 无正确图待来源 |  | S2补入 |
| 295 | 鱼豆腐 | s1 | 不动 |  |  |
| 295 | 鱼豆腐 | s2 | 唯一源复制 | s3 | S2补入 |
| 295 | 鱼豆腐 | s3 | 唯一源复制 | s2 | S2补入 |
| 295 | 鱼豆腐 | s5 | 无正确图待来源 |  |  |
| 297 | 锡纸烤金针菇（Foil-Grilled Enoki Mushrooms） | s4 | 无正确图待来源 |  | S2补入 |
| 297 | 锡纸烤金针菇（Foil-Grilled Enoki Mushrooms） | s5 | 无正确图待来源 |  | S2补入 |
| 298 | 避风塘皮皮虾（Fortress Style Salted Egg Mantis Shrimp） | s2 | 无正确图待来源 |  | S2补入 |
| 298 | 避风塘皮皮虾（Fortress Style Salted Egg Mantis Shrimp） | s3 | 无正确图待来源 |  |  |
| 298 | 避风塘皮皮虾（Fortress Style Salted Egg Mantis Shrimp） | s4 | 无正确图待来源 |  | S2补入 |
| 299 | 四喜丸子（Four Joy Meatballs） | s1 | 无正确图待来源 |  | S2补入 |
| 299 | 四喜丸子（Four Joy Meatballs） | s4 | 无正确图待来源 |  | S2补入 |
| 299 | 四喜丸子（Four Joy Meatballs） | s5 | 无正确图待来源 |  | S2补入 |
| 300 | 四喜烤麸（Four Joy Roasted Gluten） | s2 | 唯一源复制 | s3 | S2补入 |
| 300 | 四喜烤麸（Four Joy Roasted Gluten） | s3 | 唯一源复制 | s5 | S2补入 |
| 300 | 四喜烤麸（Four Joy Roasted Gluten） | s5 | 无正确图待来源 |  | S2补入 |
| 301 | 鲜榨橙汁 | s3 | 无正确图待来源 |  | S2补入 |
| 302 | 干炸响铃 | s2 | 唯一源复制 | s3 | S2补入 |
| 302 | 干炸响铃 | s3 | 无正确图待来源 |  | S2补入 |
| 303 | 韭菜盒子 | s2 | 唯一源复制 | s3 | S2补入 |
| 303 | 韭菜盒子 | s3 | 无正确图待来源 |  | S2补入 |
| 303 | 韭菜盒子 | s5 | 无正确图待来源 |  | S2补入 |
| 303 | 韭菜盒子 | s6 | 唯一源复制 | s5 | S2补入 |
| 304 | 荷包蛋 | s1 | 无正确图待来源 |  |  |
| 304 | 荷包蛋 | s2 | 无正确图待来源 |  |  |
| 304 | 荷包蛋 | s3 | 唯一源复制 | s5 | S2补入 |
| 304 | 荷包蛋 | s4 | 无正确图待来源 |  |  |
| 304 | 荷包蛋 | s5 | 无正确图待来源 |  | S2补入 |
| 304 | 荷包蛋 | s6 | 无正确图待来源 |  |  |
| 305 | 炸鲜奶 | s2 | 无正确图待来源 |  | S2补入 |
| 305 | 炸鲜奶 | s3 | 唯一源复制 | s2 | S2补入 |
| 306 | 麻球 | s3 | 无正确图待来源 |  | S2补入 |
| 308 | 炸糍粑 | s1 | 无正确图待来源 |  | S2补入 |
| 308 | 炸糍粑 | s2 | 无正确图待来源 |  |  |
| 308 | 炸糍粑 | s3 | 无正确图待来源 |  | S2补入 |
| 308 | 炸糍粑 | s4 | 无正确图待来源 |  |  |
| 308 | 炸糍粑 | s5 | 无正确图待来源 |  |  |
| 308 | 炸糍粑 | s6 | 无正确图待来源 |  |  |
| 310 | 冻柠茶 | s2 | 无正确图待来源 |  | S2补入 |
| 310 | 冻柠茶 | s3 | 无正确图待来源 |  | S2补入 |
| 311 | 冻豆腐 | s2 | 无正确图待来源 |  | S2补入 |
| 311 | 冻豆腐 | s3 | 无正确图待来源 |  | S2补入 |
| 312 | 光饼 | s2 | 唯一源复制 | s3 | S2补入 |
| 312 | 光饼 | s3 | 无正确图待来源 |  | S2补入 |
| 313 | 紫菜虾皮汤 | s1 | 无正确图待来源 |  |  |
| 313 | 紫菜虾皮汤 | s2 | 无正确图待来源 |  |  |
| 313 | 紫菜虾皮汤 | s3 | 无正确图待来源 |  |  |
| 313 | 紫菜虾皮汤 | s4 | 不动 |  |  |
| 314 | 伏岭玫瑰酥 | s2 | 无正确图待来源 |  | S2补入 |
| 314 | 伏岭玫瑰酥 | s4 | 无正确图待来源 |  |  |
| 315 | 福州鱼丸 | s1 | 无正确图待来源 |  |  |
| 315 | 福州鱼丸 | s2 | 无正确图待来源 |  |  |
| 315 | 福州鱼丸 | s3 | 无正确图待来源 |  | S2补入 |
| 315 | 福州鱼丸 | s4 | 无正确图待来源 |  | S2补入 |
| 315 | 福州鱼丸 | s5 | 无正确图待来源 |  |  |
| 315 | 福州鱼丸 | s6 | 无正确图待来源 |  |  |
| 316 | 锅边糊 | s2 | 无正确图待来源 |  | S2补入 |
| 316 | 锅边糊 | s3 | 无正确图待来源 |  |  |
| 316 | 锅边糊 | s4 | 无正确图待来源 |  |  |
| 316 | 锅边糊 | s5 | 无正确图待来源 |  | S2补入 |
| 317 | 肉燕 | s1 | 无正确图待来源 |  | S2补入 |
| 317 | 肉燕 | s2 | 无正确图待来源 |  | S2补入 |
| 317 | 肉燕 | s3 | 唯一源复制 | s4 | S2补入 |
| 317 | 肉燕 | s4 | 唯一源复制 | s6 | S2补入 |
| 317 | 肉燕 | s5 | 无正确图待来源 |  | S2补入 |
| 317 | 肉燕 | s6 | 无正确图待来源 |  | S2补入 |
| 319 | 荷塘小炒 | s3 | 无正确图待来源 |  |  |
| 320 | 蒜蓉苋菜 | s2 | 唯一源复制 | s3 | S2补入 |
| 320 | 蒜蓉苋菜 | s3 | 无正确图待来源 |  | S2补入 |
| 321 | 蒜蓉烤生蚝 | s2 | 唯一源复制 | s3 | S2补入 |
| 321 | 蒜蓉烤生蚝 | s3 | 唯一源复制 | s4 | S2补入 |
| 321 | 蒜蓉烤生蚝 | s4 | 唯一源复制 | s5 | S2补入 |
| 321 | 蒜蓉烤生蚝 | s5 | 无正确图待来源 |  | S2补入 |
| 321 | 蒜蓉烤生蚝 | s6 | 无正确图待来源 |  |  |
| 322 | 蒜香鸡翅 | s2 | 唯一源复制 | s5 | S2补入 |
| 322 | 蒜香鸡翅 | s3 | 无正确图待来源 |  | S2补入 |
| 322 | 蒜香鸡翅 | s4 | 无正确图待来源 |  | S2补入 |
| 322 | 蒜香鸡翅 | s5 | 无正确图待来源 |  | S2补入 |
| 324 | 蒜香排骨 | s2 | 无正确图待来源 |  |  |
| 324 | 蒜香排骨 | s3 | 无正确图待来源 |  |  |
| 324 | 蒜香排骨 | s4 | 无正确图待来源 |  |  |
| 328 | 嘎牙子炖茄子 | s2 | 唯一源复制 | s3 | S2补入 |
| 328 | 嘎牙子炖茄子 | s3 | 唯一源复制 | s4 | S2补入 |
| 328 | 嘎牙子炖茄子 | s4 | 唯一源复制 | s5 | S2补入 |
| 328 | 嘎牙子炖茄子 | s5 | 无正确图待来源 |  | S2补入 |
| 328 | 嘎牙子炖茄子 | s6 | 不动 |  |  |
| 330 | 姜撞奶 | s1 | 无正确图待来源 |  | S2补入 |
| 330 | 姜撞奶 | s2 | 唯一源复制 | s1 | S2补入 |
| 330 | 姜撞奶 | s3 | 无正确图待来源 |  | S2补入 |
| 330 | 姜撞奶 | s4 | 唯一源复制 | s2 | S2补入 |
| 330 | 姜撞奶 | s5 | 不动 |  |  |
| 330 | 姜撞奶 | s6 | 唯一源复制 | s4 | S2补入 |
| 332 | 金汤肥牛 | s1 | 无正确图待来源 |  |  |
| 332 | 金汤肥牛 | s2 | 无正确图待来源 |  | S2补入 |
| 332 | 金汤肥牛 | s6 | 无正确图待来源 |  | S2补入 |
| 333 | 黄金糕 | s1 | 无正确图待来源 |  |  |
| 333 | 黄金糕 | s2 | 无正确图待来源 |  | S2补入 |
| 334 | 公安牛肉 | s1 | 无正确图待来源 |  | S2补入 |
| 335 | 宫保鸡丁 | s2 | 唯一源复制 | s3 | S2补入 |
| 335 | 宫保鸡丁 | s3 | 无正确图待来源 |  | S2补入 |
| 336 | 大丰收 | s1 | 无正确图待来源 |  |  |
| 336 | 大丰收 | s2 | 无正确图待来源 |  | S2补入 |
| 337 | 外婆红烧肉 | s1 | 无正确图待来源 |  |  |
| 337 | 外婆红烧肉 | s2 | 无正确图待来源 |  | S2补入 |
| 337 | 外婆红烧肉 | s3 | 唯一源复制 | s6 | S2补入 |
| 337 | 外婆红烧肉 | s4 | 无正确图待来源 |  |  |
| 337 | 外婆红烧肉 | s5 | 唯一源复制 | s3 | S2补入 |
| 337 | 外婆红烧肉 | s6 | 无正确图待来源 |  | S2补入 |
| 338 | 西柚汁 | s1 | 无正确图待来源 |  |  |
| 338 | 西柚汁 | s3 | 无正确图待来源 |  | S2补入 |
| 340 | 绿茶 | s1 | 无正确图待来源 |  |  |
| 341 | 青菜粥 | s1 | 无正确图待来源 |  |  |
| 341 | 青菜粥 | s3 | 无正确图待来源 |  | S2补入 |
| 343 | 烤面筋 | s1 | 无正确图待来源 |  |  |
| 343 | 烤面筋 | s2 | 无正确图待来源 |  |  |
| 343 | 烤面筋 | s3 | 无正确图待来源 |  |  |
| 343 | 烤面筋 | s4 | 无正确图待来源 |  |  |
| 344 | 烤猪蹄 | s2 | 无正确图待来源 |  |  |
| 344 | 烤猪蹄 | s3 | 无正确图待来源 |  |  |
| 344 | 烤猪蹄 | s4 | 无正确图待来源 |  |  |
| 345 | 钵仔糕 | s1 | 不动 |  |  |
| 345 | 钵仔糕 | s2 | 无正确图待来源 |  |  |
| 345 | 钵仔糕 | s3 | 无正确图待来源 |  |  |
| 346 | 桂林米粉 | s1 | 无正确图待来源 |  |  |
| 347 | 贵州肠旺面 | s1 | 无正确图待来源 |  | 图归s2 |
| 347 | 贵州肠旺面 | s2 | 唯一源复制 | s1（行13） |  |
| 347 | 贵州肠旺面 | s3 | 无正确图待来源 |  | 图归s4 |
| 347 | 贵州肠旺面 | s4 | 唯一源复制 | s3（行15） |  |
| 348 | 糟辣鱼 | s2 | 无正确图待来源 |  |  |
| 348 | 糟辣鱼 | s3 | 无正确图待来源 |  | S2补入 |
| 348 | 糟辣鱼 | s4 | 无正确图待来源 |  |  |
| 348 | 糟辣鱼 | s5 | 无正确图待来源 |  |  |
| 349 | 贵州糯米饭 | s2 | 无正确图待来源 |  |  |
| 349 | 贵州糯米饭 | s3 | 唯一源复制 | s4（行22） |  |
| 349 | 贵州糯米饭 | s4 | 无正确图待来源 |  | 图归s3 |
| 349 | 贵州糯米饭 | s5 | 无正确图待来源 |  |  |
| 349 | 贵州糯米饭 | s6 | 无正确图待来源 |  |  |
| 350 | 恋爱豆腐果 | s1 | 无正确图待来源 |  |  |
| 350 | 恋爱豆腐果 | s2 | 无正确图待来源 |  |  |
| 350 | 恋爱豆腐果 | s3 | 无正确图待来源 |  | S2补入 |
| 350 | 恋爱豆腐果 | s4 | 无正确图待来源 |  |  |
| 350 | 恋爱豆腐果 | s5 | 无正确图待来源 |  |  |
| 351 | 酸菜炒汤圆 | s2 | 唯一源复制 | s5 | S2补入 |
| 351 | 酸菜炒汤圆 | s3 | 唯一源复制 | s2 | S2补入 |
| 351 | 酸菜炒汤圆 | s4 | 无正确图待来源 |  |  |
| 351 | 酸菜炒汤圆 | s5 | 无正确图待来源 |  | S2补入 |
| 352 | 豆花烤鱼 | s1 | 无正确图待来源 |  |  |
| 352 | 豆花烤鱼 | s3 | 无正确图待来源 |  | S2补入 |
| 352 | 豆花烤鱼 | s4 | 唯一源复制 | s3 | S2补入 |
| 352 | 豆花烤鱼 | s5 | 无正确图待来源 |  |  |
| 353 | 酸汤鱼 | s1 | 无正确图待来源 |  |  |
| 353 | 酸汤鱼 | s2 | 无正确图待来源 |  |  |
| 353 | 酸汤鱼 | s3 | 无正确图待来源 |  |  |
| 353 | 酸汤鱼 | s4 | 无正确图待来源 |  |  |
| 353 | 酸汤鱼 | s5 | 无正确图待来源 |  |  |
| 353 | 酸汤鱼 | s6 | 无正确图待来源 |  |  |
| 354 | 贵州辣子鸡 | s2 | 无正确图待来源 |  |  |
| 354 | 贵州辣子鸡 | s4 | 无正确图待来源 |  |  |
| 355 | 锅包肉 | s1 | 不动 |  |  |
| 355 | 锅包肉 | s2 | 不动 |  |  |
| 355 | 锅包肉 | s3 | 无正确图待来源 |  |  |
| 355 | 锅包肉 | s4 | 唯一源复制 | s5 | S2补入 |
| 355 | 锅包肉 | s5 | 无正确图待来源 |  | S2补入 |
| 355 | 锅包肉 | s6 | 无正确图待来源 |  | S2补入 |
| 355 | 锅包肉 | s7 | 无正确图待来源 |  | S2补入 |
| 356 | 锅烙 | s1 | 无正确图待来源 |  | S2补入 |
| 356 | 锅烙 | s2 | 无正确图待来源 |  | 图归s5 |
| 356 | 锅烙 | s3 | 无正确图待来源 |  | 图归s5 |
| 356 | 锅烙 | s4 | 无正确图待来源 |  | 图归s5 |
| 357 | 锅巴菜 | s1 | 无正确图待来源 |  |  |
| 357 | 锅巴菜 | s3 | 无正确图待来源 |  | S2补入 |
| 358 | 锅盔 | s2 | 无正确图待来源 |  |  |
| 358 | 锅盔 | s3 | 无正确图待来源 |  |  |
| 358 | 锅盔 | s4 | 无正确图待来源 |  |  |
| 358 | 锅盔 | s5 | 无正确图待来源 |  |  |
| 358 | 锅盔 | s6 | 无正确图待来源 |  |  |
| 359 | 固原燕面揉揉 | s1 | 无正确图待来源 |  |  |
| 359 | 固原燕面揉揉 | s2 | 无正确图待来源 |  |  |
| 359 | 固原燕面揉揉 | s3 | 无正确图待来源 |  |  |
| 359 | 固原燕面揉揉 | s4 | 无正确图待来源 |  |  |
| 360 | 椰子鸡火锅 | s1 | 唯一源复制 | s3（行58） |  |
| 360 | 椰子鸡火锅 | s2 | 无正确图待来源 |  |  |
| 360 | 椰子鸡火锅 | s3 | 无正确图待来源 |  | 图归s1 |
| 360 | 椰子鸡火锅 | s4 | 无正确图待来源 |  |  |
| 360 | 椰子鸡火锅 | s5 | 无正确图待来源 |  |  |
| 361 | 客家苦笋煲 | s1 | 无正确图待来源 |  |  |
| 362 | 客家萝卜牛腩煲 | s1 | 无正确图待来源 |  |  |
| 362 | 客家萝卜牛腩煲 | s2 | 无正确图待来源 |  |  |
| 362 | 客家萝卜牛腩煲 | s3 | 无正确图待来源 |  |  |
| 362 | 客家萝卜牛腩煲 | s4 | 无正确图待来源 |  |  |
| 363 | 客家菜干煲 | s1 | 无正确图待来源 |  |  |
| 363 | 客家菜干煲 | s2 | 无正确图待来源 | —（s3本批367已归本步） | 图归s3 |
| 364 | 客家卤鹅 | s1 | 无正确图待来源 |  |  |
| 364 | 客家卤鹅 | s2 | 无正确图待来源 |  |  |
| 364 | 客家卤鹅 | s3 | 无正确图待来源 |  | S2补入 |
| 364 | 客家卤鹅 | s4 | 无正确图待来源 |  |  |
| 364 | 客家卤鹅 | s5 | 无正确图待来源 |  |  |
| 364 | 客家卤鹅 | s6 | 无正确图待来源 |  |  |
| 365 | 红焖猪肉 | s1 | 不动 |  |  |
| 365 | 红焖猪肉 | s2 | 无正确图待来源 | —（s1本批已有归本步图） | 图归s1 |
| 365 | 红焖猪肉 | s3 | 唯一源复制 | s4（行16） |  |
| 365 | 红焖猪肉 | s4 | 无正确图待来源 | —（供365 s3补图见下） | 图归s3 |
| 365 | 红焖猪肉 | s5 | 无正确图待来源 |  |  |
| 365 | 红焖猪肉 | s6 | 无正确图待来源 |  |  |
| 366 | 客家红焖肉 | s2 | 不动 |  |  |
| 366 | 客家红焖肉 | s3 | 无正确图待来源 |  |  |
| 366 | 客家红焖肉 | s4 | 无正确图待来源 |  |  |
| 367 | 萝卜粄 | s1 | 无正确图待来源 |  |  |
| 367 | 萝卜粄 | s2 | 无正确图待来源 | —（s3本批已归本步） | 图归s3 |
| 367 | 萝卜粄 | s3 | 不动 |  |  |
| 367 | 萝卜粄 | s4 | 无正确图待来源 |  |  |
| 367 | 萝卜粄 | s5 | 无正确图待来源 |  |  |
| 367 | 萝卜粄 | s6 | 无正确图待来源 |  |  |
| 368 | 客家炸肉丸 | s1 | 无正确图待来源 |  |  |
| 368 | 客家炸肉丸 | s2 | 无正确图待来源 |  |  |
| 368 | 客家炸肉丸 | s3 | 不动 |  |  |
| 368 | 客家炸肉丸 | s4 | 无正确图待来源 |  |  |
| 369 | 客家猪脚姜 | s1 | 无正确图待来源 |  |  |
| 369 | 客家猪脚姜 | s3 | 无正确图待来源 | —（供369 s4补图见下） | 图归s4 |
| 369 | 客家猪脚姜 | s4 | 唯一源复制 | s3（行33） |  |
| 370 | 客家腌粉 | s1 | 无正确图待来源 |  |  |
| 371 | 猪肉汤 | s1 | 无正确图待来源 |  |  |
| 371 | 猪肉汤 | s2 | 无正确图待来源 |  |  |
| 371 | 猪肉汤 | s3 | 无正确图待来源 |  |  |
| 371 | 猪肉汤 | s4 | 无正确图待来源 |  |  |
| 372 | 猪肚鸡 | s1 | 无正确图待来源 |  |  |
| 372 | 猪肚鸡 | s3 | 无正确图待来源 |  |  |
| 372 | 猪肚鸡 | s4 | 唯一源复制 | s5（行43） |  |
| 372 | 猪肚鸡 | s5 | 无正确图待来源 | —（供372 s4补图见下） | 图归s4 |
| 372 | 猪肚鸡 | s6 | 无正确图待来源 |  |  |
| 373 | 客家擂茶 | s1 | 无正确图待来源 |  |  |
| 373 | 客家擂茶 | s2 | 无正确图待来源 |  |  |
| 373 | 客家擂茶 | s3 | 无正确图待来源 |  |  |
| 373 | 客家擂茶 | s4 | 无正确图待来源 |  |  |
| 373 | 客家擂茶 | s5 | 无正确图待来源 |  |  |
| 373 | 客家擂茶 | s6 | 无正确图待来源 |  |  |
| 374 | 客家盆菜 | s1 | 无正确图待来源 |  |  |
| 374 | 客家盆菜 | s2 | 唯一源复制 | s3（行53） |  |
| 374 | 客家盆菜 | s3 | 唯一源复制 | s5（行55） |  |
| 374 | 客家盆菜 | s4 | 无正确图待来源 |  |  |
| 374 | 客家盆菜 | s5 | 无正确图待来源 | —（供374 s3补图见下） | 图归s3 |
| 375 | 老鼠粄 | s2 | 不动 |  |  |
| 375 | 老鼠粄 | s3 | 无正确图待来源 |  | S2补入 |
| 375 | 老鼠粄 | s5 | 无正确图待来源 | —（s4不在本批清单） | 图归s4 |
| 377 | 盐焗鸡爪 | s2 | 唯一源复制 | s4（行60） |  |
| 377 | 盐焗鸡爪 | s3 | 无正确图待来源 |  |  |
| 377 | 盐焗鸡爪 | s4 | 无正确图待来源 | —（供377 s2补图见下） | 图归s2 |
| 377 | 盐焗鸡爪 | s5 | 无正确图待来源 |  |  |
| 377 | 盐焗鸡爪 | s6 | 无正确图待来源 |  |  |
| 378 | 腌面 | s1 | 无正确图待来源 |  |  |
| 378 | 腌面 | s2 | 唯一源复制 | s3（行65） |  |
| 378 | 腌面 | s3 | 无正确图待来源 | —（供378 s2补图见下） | 图归s2 |
| 379 | 客家咸汤圆 | s1 | 无正确图待来源 |  |  |
| 379 | 客家咸汤圆 | s2 | 无正确图待来源 |  |  |
| 379 | 客家咸汤圆 | s3 | 无正确图待来源 | —（s5本批已归本步） | 图归s5 |
| 379 | 客家咸汤圆 | s4 | 无正确图待来源 |  |  |
| 379 | 客家咸汤圆 | s5 | 不动 |  |  |
| 379 | 客家咸汤圆 | s6 | 无正确图待来源 |  |  |
| 380 | 薄饼 | s1 | 无正确图待来源 |  |  |
| 380 | 薄饼 | s2 | 无正确图待来源 | —（供380 s4多源待判） | 图归s4 |
| 380 | 薄饼 | s3 | 无正确图待来源 | —（供380 s4多源待判） | 图归s4 |
| 380 | 薄饼 | s4 | 多源待判 | s2（行73）、s3（行74）多源待判，本槽s4由二者补 |  |
| 380 | 薄饼 | s5 | 不动 |  |  |
| 380 | 薄饼 | s6 | 无正确图待来源 |  |  |
| 381 | 客家牛肉汤 | s2 | 无正确图待来源 |  |  |
| 381 | 客家牛肉汤 | s3 | 无正确图待来源 |  |  |
| 381 | 客家牛肉汤 | s4 | 无正确图待来源 |  |  |
| 381 | 客家牛肉汤 | s5 | 无正确图待来源 |  |  |
| 381 | 客家牛肉汤 | s6 | 无正确图待来源 |  |  |
| 382 | 开锅肉丸 | s1 | 多源待判 | s3（行8）、s4（行9） |  |
| 382 | 开锅肉丸 | s2 | 无正确图待来源 |  |  |
| 382 | 开锅肉丸 | s3 | 无正确图待来源 | —（供382 s1补图，与行9多源） | 图归s1 |
| 382 | 开锅肉丸 | s4 | 无正确图待来源 | —（供382 s1补图，与行8多源） | 图归s1 |
| 382 | 开锅肉丸 | s5 | 无正确图待来源 |  |  |
| 382 | 开锅肉丸 | s6 | 无正确图待来源 |  |  |
| 383 | 客家咸鱼蒸肉饼 | s1 | 无正确图待来源 |  |  |
| 383 | 客家咸鱼蒸肉饼 | s2 | 无正确图待来源 |  |  |
| 383 | 客家咸鱼蒸肉饼 | s5 | 唯一源复制 | s6（行15） |  |
| 383 | 客家咸鱼蒸肉饼 | s6 | 无正确图待来源 | —（供383 s5补图见行14） | 图归s5 |
| 384 | 客家萝卜丸 | s1 | 无正确图待来源 |  |  |
| 384 | 客家萝卜丸 | s3 | 唯一源复制 | s5 | S2补入 |
| 384 | 客家萝卜丸 | s4 | 无正确图待来源 |  |  |
| 384 | 客家萝卜丸 | s5 | 无正确图待来源 |  | S2补入 |
| 385 | 酿苦瓜 | s1 | 唯一源复制 | s3（行19） |  |
| 385 | 酿苦瓜 | s2 | 无正确图待来源 |  | S2补入 |
| 385 | 酿苦瓜 | s3 | 无正确图待来源 | —（供385 s1补图见行18） | 图归s1 |
| 385 | 酿苦瓜 | s4 | 不动 |  |  |
| 386 | 酿茄子 | s1 | 唯一源复制 | s3（行22） |  |
| 386 | 酿茄子 | s2 | 无正确图待来源 |  | S2补入 |
| 386 | 酿茄子 | s3 | 无正确图待来源 | —（供386 s1补图见行21） | 图归s1 |
| 386 | 酿茄子 | s4 | 不动 |  |  |
| 386 | 酿茄子 | s5 | 不动 |  |  |
| 387 | 客家酿蛋 | s2 | 无正确图待来源 |  | S2补入 |
| 387 | 客家酿蛋 | s3 | 不动 |  |  |
| 387 | 客家酿蛋 | s4 | 不动 |  |  |
| 388 | 酿青椒 | s4 | 无正确图待来源 |  | S2补入 |
| 389 | 酿香菇 | s2 | 无正确图待来源 |  |  |
| 390 | 客家酿豆腐 | s1 | 无正确图待来源 |  |  |
| 390 | 客家酿豆腐 | s2 | 无正确图待来源 |  | S2补入 |
| 390 | 客家酿豆腐 | s3 | 无正确图待来源 | —（供390 s2，本批无该槽行） | 图归s2 |
| 390 | 客家酿豆腐 | s4 | 无正确图待来源 | —（供390 s2） | 图归s2 |
| 391 | 客家娘酒鸡 | s1 | 无正确图待来源 |  |  |
| 391 | 客家娘酒鸡 | s2 | 无正确图待来源 |  |  |
| 391 | 客家娘酒鸡 | s3 | 无正确图待来源 |  |  |
| 391 | 客家娘酒鸡 | s4 | 无正确图待来源 |  |  |
| 391 | 客家娘酒鸡 | s5 | 无正确图待来源 |  |  |
| 391 | 客家娘酒鸡 | s6 | 无正确图待来源 |  |  |
| 391 | 客家娘酒鸡 | s7 | 无正确图待来源 |  |  |
| 392 | 芋子包 | s1 | 无正确图待来源 |  |  |
| 392 | 芋子包 | s2 | 唯一源复制 | s4（行41） |  |
| 392 | 芋子包 | s3 | 无正确图待来源 |  |  |
| 392 | 芋子包 | s4 | 无正确图待来源 | —（供392 s2补图见行39） | 图归s2 |
| 392 | 芋子包 | s5 | 不动 |  |  |
| 392 | 芋子包 | s6 | 无正确图待来源 | —（s5槽已由行42满足） | 图归s5 |
| 392 | 芋子包 | s7 | 不动 |  |  |
| 393 | 薯粉饺 | s1 | 无正确图待来源 | —（s2槽已由行46满足） | 图归s2 |
| 393 | 薯粉饺 | s2 | 不动 |  |  |
| 393 | 薯粉饺 | s3 | 无正确图待来源 |  | S2补入 |
| 394 | 客家豆腐煲 | s1 | 不动 |  |  |
| 394 | 客家豆腐煲 | s2 | 无正确图待来源 |  |  |
| 394 | 客家豆腐煲 | s3 | 无正确图待来源 |  |  |
| 394 | 客家豆腐煲 | s4 | 不动 |  |  |
| 394 | 客家豆腐煲 | s5 | 不动 |  |  |
| 395 | 客家黄粄 | s1 | 无正确图待来源 |  |  |
| 395 | 客家黄粄 | s2 | 无正确图待来源 |  |  |
| 395 | 客家黄粄 | s3 | 无正确图待来源 |  |  |
| 395 | 客家黄粄 | s4 | 不动 |  |  |
| 396 | 客家黄酒鸡 | s1 | 无正确图待来源 |  | S2补入 |
| 396 | 客家黄酒鸡 | s2 | 唯一源复制 | s1 | S2补入 |
| 396 | 客家黄酒鸡 | s3 | 无正确图待来源 | —（s4槽已由行57满足） | 图归s4 |
| 396 | 客家黄酒鸡 | s4 | 不动 |  |  |
| 396 | 客家黄酒鸡 | s5 | 不动 |  |  |
| 397 | 牛肉馅饼 | s2 | 无正确图待来源 |  |  |
| 397 | 牛肉馅饼 | s3 | 无正确图待来源 |  |  |
| 397 | 牛肉馅饼 | s4 | 无正确图待来源 |  |  |
| 398 | 清炖牛肉汤 | s2 | 唯一源复制 | s3（行63） |  |
| 398 | 清炖牛肉汤 | s3 | 无正确图待来源 | —（供398 s2补图见行62） | 图归s2 |
| 398 | 清炖牛肉汤 | s4 | 无正确图待来源 |  |  |
| 399 | 清真牛肉面 | s2 | 无正确图待来源 |  |  |
| 399 | 清真牛肉面 | s3 | 无正确图待来源 |  |  |
| 399 | 清真牛肉面 | s4 | 无正确图待来源 |  |  |
| 400 | 紫米糕 | s1 | 无正确图待来源 |  |  |
| 400 | 紫米糕 | s2 | 无正确图待来源 |  |  |
| 400 | 紫米糕 | s3 | 无正确图待来源 |  |  |
| 400 | 紫米糕 | s4 | 无正确图待来源 |  |  |
| 400 | 紫米糕 | s5 | 无正确图待来源 |  |  |
| 401 | 白水羊头肉 | s1 | 无正确图待来源 |  |  |
| 401 | 白水羊头肉 | s2 | 无正确图待来源 |  |  |
| 401 | 白水羊头肉 | s3 | 无正确图待来源 |  |  |
| 401 | 白水羊头肉 | s4 | 无正确图待来源 |  |  |
| 401 | 白水羊头肉 | s5 | 无正确图待来源 |  |  |
| 402 | 红烧牛尾 | s1 | 不动 |  |  |
| 402 | 红烧牛尾 | s2 | 无正确图待来源 |  |  |
| 402 | 红烧牛尾 | s3 | 无正确图待来源 |  |  |
| 402 | 红烧牛尾 | s4 | 无正确图待来源 |  |  |
| 402 | 红烧牛尾 | s5 | 无正确图待来源 |  |  |
| 402 | 红烧牛尾 | s6 | 不动 |  |  |
| 403 | 红烧牛舌 | s1 | 无正确图待来源 | —（供403 s2补图，本批无该槽行） | 图归s2 |
| 403 | 红烧牛舌 | s2 | 无正确图待来源 |  | S2补入 |
| 403 | 红烧牛舌 | s3 | 无正确图待来源 |  | S2补入 |
| 404 | 清真黄焖鸡 | s1 | 无正确图待来源 |  |  |
| 404 | 清真黄焖鸡 | s2 | 无正确图待来源 |  |  |
| 404 | 清真黄焖鸡 | s3 | 无正确图待来源 |  | S2补入 |
| 404 | 清真黄焖鸡 | s4 | 无正确图待来源 | —（供404 s3补图，本批无该槽行） | 图归s3 |
| 404 | 清真黄焖鸡 | s5 | 不动 |  |  |
| 405 | 红焖羊肉 | s1 | 无正确图待来源 |  |  |
| 405 | 红焖羊肉 | s3 | 不动 |  |  |
| 405 | 红焖羊肉 | s4 | 不动 |  |  |
| 406 | 酱羊肉 | s1 | 无正确图待来源 |  | S2补入 |
| 406 | 酱羊肉 | s2 | 无正确图待来源 |  |  |
| 406 | 酱羊肉 | s3 | 无正确图待来源 |  |  |
| 407 | 扒肉条 | s1 | 无正确图待来源 |  |  |
| 407 | 扒肉条 | s2 | 不动 |  |  |
| 407 | 扒肉条 | s3 | 无正确图待来源 |  |  |
| 407 | 扒肉条 | s4 | 无正确图待来源 |  |  |
| 407 | 扒肉条 | s5 | 无正确图待来源 |  | S2补入 |
| 407 | 扒肉条 | s6 | 不动 |  |  |
| 408 | 栗子糕 | s1 | 不动 |  |  |
| 408 | 栗子糕 | s2 | 无正确图待来源 |  |  |
| 408 | 栗子糕 | s3 | 无正确图待来源 | —（供408 s1，s1槽已由行27满足） | 图归s1 |
| 409 | 清真凉拌牛肉 | s1 | 唯一源复制 | s1（行32） |  |
| 409 | 清真凉拌牛肉 | s2 | 无正确图待来源 |  |  |
| 409 | 清真凉拌牛肉 | s3 | 无正确图待来源 | —（供409 s1补图见行30） | 图归s1 |
| 409 | 清真凉拌牛肉 | s4 | 无正确图待来源 |  | S2补入 |
| 410 | 清真焦溜肉片 | s1 | 无正确图待来源 |  |  |
| 410 | 清真焦溜肉片 | s2 | 无正确图待来源 |  |  |
| 410 | 清真焦溜肉片 | s3 | 无正确图待来源 |  |  |
| 410 | 清真焦溜肉片 | s4 | 无正确图待来源 |  |  |
| 410 | 清真焦溜肉片 | s5 | 不动 |  |  |
| 411 | 油香 | s1 | 无正确图待来源 |  | S2补入 |
| 411 | 油香 | s2 | 不动 |  |  |
| 411 | 油香 | s3 | 无正确图待来源 |  |  |
| 411 | 油香 | s4 | 不动 |  |  |
| 411 | 油香 | s6 | 无正确图待来源 | —（供411 s7，s7槽已由行42满足） | 图归s7 |
| 411 | 油香 | s7 | 不动 |  |  |
| 412 | 糖耳朵 | s1 | 无正确图待来源 |  |  |
| 412 | 糖耳朵 | s2 | 无正确图待来源 |  |  |
| 412 | 糖耳朵 | s3 | 无正确图待来源 |  |  |
| 412 | 糖耳朵 | s4 | 无正确图待来源 |  |  |
| 413 | 牛肉拉面 | s1 | 无正确图待来源 |  |  |
| 413 | 牛肉拉面 | s2 | 无正确图待来源 |  |  |
| 413 | 牛肉拉面 | s3 | 无正确图待来源 |  |  |
| 413 | 牛肉拉面 | s4 | 无正确图待来源 |  |  |
| 413 | 牛肉拉面 | s5 | 无正确图待来源 |  |  |
| 413 | 牛肉拉面 | s6 | 不动 |  |  |
| 414 | 羊肉烩菜 | s1 | 无正确图待来源 |  |  |
| 414 | 羊肉烩菜 | s2 | 无正确图待来源 |  |  |
| 414 | 羊肉烩菜 | s3 | 无正确图待来源 |  |  |
| 414 | 羊肉烩菜 | s4 | 无正确图待来源 |  |  |
| 415 | 羊蝎子 | s1 | 不动 |  |  |
| 415 | 羊蝎子 | s3 | 无正确图待来源 | —（供415 s4补图见行58） | 图归s4 |
| 415 | 羊蝎子 | s4 | 唯一源复制 | s4（行58） |  |
| 415 | 羊蝎子 | s5 | 不动 |  |  |
| 416 | 葱爆羊肉 | s1 | 无正确图待来源 |  |  |
| 416 | 葱爆羊肉 | s2 | 无正确图待来源 |  |  |
| 416 | 葱爆羊肉 | s3 | 无正确图待来源 |  |  |
| 416 | 葱爆羊肉 | s4 | 无正确图待来源 |  |  |
| 417 | 清真红烧牛蹄筋 | s1 | 无正确图待来源 |  |  |
| 417 | 清真红烧牛蹄筋 | s2 | 无正确图待来源 |  |  |
| 417 | 清真红烧牛蹄筋 | s3 | 无正确图待来源 |  |  |
| 417 | 清真红烧牛蹄筋 | s4 | 不动 |  |  |
| 417 | 清真红烧牛蹄筋 | s5 | 不动 |  |  |
| 418 | 烤羊腿 | s1 | 无正确图待来源 |  |  |
| 418 | 烤羊腿 | s3 | 无正确图待来源 |  | S2补入 |
| 419 | 麻酱烧饼 | s1 | 不动 |  |  |
| 419 | 麻酱烧饼 | s2 | 唯一源复制 | s2（行73） |  |
| 419 | 麻酱烧饼 | s3 | 唯一源复制 | s6 | S2补入 |
| 419 | 麻酱烧饼 | s4 | 无正确图待来源 | —（供419 s2补图见行72） | 图归s2 |
| 419 | 麻酱烧饼 | s5 | 无正确图待来源 | —（供419 s3补图，本批无该槽行） | 图归s3 |
| 419 | 麻酱烧饼 | s6 | 无正确图待来源 |  | S2补入 |
| 420 | 馓子 | s1 | 无正确图待来源 |  |  |
| 420 | 馓子 | s2 | 无正确图待来源 |  |  |
| 420 | 馓子 | s3 | 无正确图待来源 |  |  |
| 421 | 涮羊肉 | s1 | 唯一源复制 | s1（行2） |  |
| 421 | 涮羊肉 | s2 | 无正确图待来源 | —（供421 s1补图，本槽s2待来源） | 图归s1 |
| 421 | 涮羊肉 | s3 | 无正确图待来源 |  |  |
| 421 | 涮羊肉 | s4 | 无正确图待来源 |  |  |
| 422 | 清真酱牛肉 | s1 | 无正确图待来源 |  |  |
| 422 | 清真酱牛肉 | s2 | 无正确图待来源 |  |  |
| 422 | 清真酱牛肉 | s3 | 不动 |  |  |
| 422 | 清真酱牛肉 | s4 | 无正确图待来源 |  |  |
| 423 | 芫爆散丹 | s1 | 无正确图待来源 |  |  |
| 423 | 芫爆散丹 | s2 | 不动 |  |  |
| 423 | 芫爆散丹 | s3 | 无正确图待来源 |  |  |
| 423 | 芫爆散丹 | s4 | 无正确图待来源 | —（供423 s5补图，本槽s4待来源） | 图归s5 |
| 423 | 芫爆散丹 | s5 | 唯一源复制 | s5（行12） |  |
| 423 | 芫爆散丹 | s6 | 无正确图待来源 |  | S2补入 |
| 424 | 醋溜木须 | s1 | 无正确图待来源 | —（供424 s2补图，本槽s1待来源） | 图归s2 |
| 424 | 醋溜木须 | s2 | 唯一源复制 | s2（行14） |  |
| 424 | 醋溜木须 | s3 | 无正确图待来源 | —（供424 s4补图，本槽s3待来源） | 图归s4 |
| 424 | 醋溜木须 | s4 | 不动 |  |  |
| 425 | 火腿通粉 | s1 | 无正确图待来源 |  |  |
| 425 | 火腿通粉 | s3 | 无正确图待来源 |  |  |
| 426 | 韩包子 | s1 | 无正确图待来源 | —（供426 s3补图，本槽s1待来源） | 图归s3 |
| 426 | 韩包子 | s2 | 无正确图待来源 | —（供426 s5补图，本槽s2待来源） | 图归s5 |
| 426 | 韩包子 | s3 | 无正确图待来源 | —（供426 s5补图，本槽s3待来源） | 图归s5 |
| 426 | 韩包子 | s4 | 无正确图待来源 | —（供426 s6补图，本槽s4待来源） | 图归s6 |
| 426 | 韩包子 | s5 | 无正确图待来源 | —（供426 s6补图，本槽s5待来源） | 图归s6 |
| 426 | 韩包子 | s6 | 无正确图待来源 |  |  |
| 428 | 手撕包菜 | s2 | 无正确图待来源 |  |  |
| 429 | 手作狮子头 | s2 | 无正确图待来源 |  |  |
| 429 | 手作狮子头 | s3 | 无正确图待来源 |  |  |
| 429 | 手作狮子头 | s4 | 无正确图待来源 | —（供429 s2补图，本槽s4待来源） | 图归s2 |
| 430 | 杭州卤鸭 | s1 | 不动 |  |  |
| 430 | 杭州卤鸭 | s2 | 无正确图待来源 | —（供430 s3补图，本槽s2待来源） | 图归s3 |
| 430 | 杭州卤鸭 | s3 | 无正确图待来源 |  |  |
| 430 | 杭州卤鸭 | s4 | 不动 |  |  |
| 430 | 杭州卤鸭 | s5 | 无正确图待来源 | —（供430 s3补图，本槽s5待来源） | 图归s3 |
| 430 | 杭州卤鸭 | s6 | 无正确图待来源 | —（供430 s5补图，本槽s6待来源） | 图归s5 |
| 431 | 虾饺 | s1 | 不动 |  |  |
| 431 | 虾饺 | s5 | 不动 |  |  |
| 433 | 山楂汁 | s1 | 不动 |  |  |
| 434 | 合川肉片 | s1 | 无正确图待来源 |  |  |
| 434 | 合川肉片 | s2 | 无正确图待来源 |  |  |
| 434 | 合川肉片 | s3 | 无正确图待来源 |  |  |
| 434 | 合川肉片 | s4 | 无正确图待来源 |  |  |
| 434 | 合川肉片 | s5 | 无正确图待来源 |  |  |
| 435 | 羊肉烩面 | s1 | 无正确图待来源 |  |  |
| 435 | 羊肉烩面 | s2 | 无正确图待来源 |  |  |
| 435 | 羊肉烩面 | s3 | 无正确图待来源 | —（供435 s2补图，本槽s3待来源） | 图归s2 |
| 435 | 羊肉烩面 | s4 | 不动 |  |  |
| 436 | 衡东脆肚 | s1 | 无正确图待来源 |  |  |
| 436 | 衡东脆肚 | s2 | 无正确图待来源 |  |  |
| 436 | 衡东脆肚 | s3 | 无正确图待来源 |  |  |
| 437 | 港式丝袜奶茶 | s1 | 不动 |  |  |
| 437 | 港式丝袜奶茶 | s2 | 不动 |  |  |
| 437 | 港式丝袜奶茶 | s4 | 无正确图待来源 |  |  |
| 438 | 车仔面 | s1 | 无正确图待来源 | —（供438 s2补图，本槽s1待来源） | 图归s2 |
| 440 | 家常凉菜 | s1 | 无正确图待来源 |  |  |
| 440 | 家常凉菜 | s2 | 无正确图待来源 |  |  |
| 440 | 家常凉菜 | s3 | 无正确图待来源 | —（供440 s2补图，本槽s3待来源） | 图归s2 |
| 440 | 家常凉菜 | s4 | 不动 |  |  |
| 442 | 家常烧大黄鱼 Home-Style Braised Large Yellow Croaker | s1 | 无正确图待来源 |  |  |
| 442 | 家常烧大黄鱼 | s2 | 无正确图待来源 |  |  |
| 442 | 家常烧大黄鱼 | s3 | 无正确图待来源 |  |  |
| 442 | 家常烧大黄鱼 | s6 | 无正确图待来源 |  |  |
| 443 | 家常砂锅豆腐 Home-Style Clay Pot Tofu | s1 | 无正确图待来源 |  |  |
| 443 | 家常砂锅豆腐 | s2 | 无正确图待来源 |  |  |
| 443 | 家常砂锅豆腐 | s3 | 唯一源复制 | s3（行9） |  |
| 443 | 家常砂锅豆腐 | s4 | 无正确图待来源 |  |  |
| 443 | 家常砂锅豆腐 | s5 | 无正确图待来源 | —（供443 s3补图，本槽s5待来源） | 图归s3 |
| 443 | 家常砂锅豆腐 | s6 | 无正确图待来源 | —（供443 s5补图，本槽s6待来源） | 图归s5 |
| 444 | 家常小馄饨 Home-Style Small Wontons | s1 | 不动 |  |  |
| 444 | 家常小馄饨 | s2 | 无正确图待来源 | —（供444 s3补图，本槽s2待来源） | 图归s3 |
| 444 | 家常小馄饨 | s3 | 无正确图待来源 | —（供444 s4补图，本槽s3待来源） | 图归s4 |
| 444 | 家常小馄饨 | s4 | 无正确图待来源 | —（供444 s5补图，本批无该槽行，本槽s4待来源） | 图归s5 |
| 445 | 洪湖莲藕汤 Hong Lake Lotus Root Soup | s1 | 无正确图待来源 |  |  |
| 445 | 洪湖莲藕汤 | s2 | 无正确图待来源 |  |  |
| 445 | 洪湖莲藕汤 | s3 | 无正确图待来源 |  |  |
| 446 | 酸辣土豆丝 | s2 | 无正确图待来源 | —（供446 s1补图，本槽s2待来源） | 图归s1 |
| 446 | 酸辣土豆丝 | s3 | 无正确图待来源 | —（供446 s1补图，本槽s3待来源） | 图归s1 |
| 446 | 酸辣土豆丝 | s5 | 无正确图待来源 |  |  |
| 447 | 酸辣汤 Hot and Sour Soup | s1 | 不动 |  |  |
| 447 | 酸辣汤 | s2 | 无正确图待来源 |  |  |
| 448 | 排骨萝卜汤 | s2 | 无正确图待来源 | —（供448 s3补图，本槽s2待来源） | 图归s3 |
| 448 | 排骨萝卜汤 | s3 | 无正确图待来源 | —（供448 s2补图，本槽s3待来源） | 图归s2 |
| 448 | 排骨萝卜汤 | s4 | 无正确图待来源 | —（供448 s3补图，本槽s4待来源） | 图归s3 |
| 449 | 家常大盘鸡翅 House-Style Big Plate Chicken Wings | s1 | 无正确图待来源 |  |  |
| 449 | 家常大盘鸡翅 | s2 | 不动 |  |  |
| 449 | 家常大盘鸡翅 | s3 | 无正确图待来源 | —（供449 s4补图，本槽s3待来源） | 图归s4 |
| 449 | 家常大盘鸡翅 | s4 | 无正确图待来源 | —（供449 s5补图，本槽s4待来源） | 图归s5 |
| 450 | 凉拌苦瓜 House-Style Chilled Bitter Melon | s1 | 无正确图待来源 |  |  |
| 450 | 凉拌苦瓜 | s2 | 不动 |  |  |
| 450 | 凉拌苦瓜 | s3 | 无正确图待来源 |  |  |
| 450 | 凉拌苦瓜 | s5 | 无正确图待来源 |  | S2补入 |
| 451 | 凉拌西兰花 House-Style Chilled Broccoli | s1 | 无正确图待来源 | —（供451 s2补图，本槽s1待来源） | 图归s2 |
| 451 | 凉拌西兰花 | s3 | 无正确图待来源 | —（供451 s4补图，本槽s3待来源） | 图归s4 |
| 451 | 凉拌西兰花 | s4 | 无正确图待来源 | —（供451 s3补图，本槽s4待来源） | 图归s3 |
| 452 | 凉拌菠菜 | s4 | 无正确图待来源 | —（供452 s6补图，本槽s4待来源） | 图归s6 |
| 452 | 凉拌菠菜 | s5 | 无正确图待来源 | —（供452 s6补图，本槽s5待来源） | 图归s6 |
| 452 | 凉拌菠菜 | s6 | 无正确图待来源 | —（供452 s7补图，本槽s6待来源） | 图归s7 |
| 453 | 凉拌腐竹 House-Style Cold Dried Tofu Skin | s1 | 无正确图待来源 | —（供453 s4补图，本槽s1待来源） | 图归s4 |
| 453 | 凉拌腐竹 | s2 | 无正确图待来源 | —（供453 s4补图，本槽s2待来源） | 图归s4 |
| 453 | 凉拌腐竹 | s3 | 无正确图待来源 | —（供453 s4补图，本槽s3待来源） | 图归s4 |
| 454 | 凉拌猪肚 House-Style Cold Pig Tripe | s1 | 无正确图待来源 |  |  |
| 454 | 凉拌猪肚 | s2 | 无正确图待来源 |  |  |
| 455 | 口水鸡 | s2 | 无正确图待来源 | —（供455 s1补图，本槽s2待来源） | 图归s1 |
| 455 | 口水鸡 | s3 | 唯一源复制 | s3（行46） |  |
| 455 | 口水鸡 | s4 | 无正确图待来源 | —（供455 s3补图，本槽s4待来源） | 图归s3 |
| 456 | 凉拌鸡丝 | s3 | 无正确图待来源 | —（供456 s4补图，本槽s3待来源） | 图归s4 |
| 456 | 凉拌鸡丝 | s5 | 不动 |  |  |
| 457 | 花雕醉鸡 Huadiao Wine Poached Chicken | s1 | 无正确图待来源 |  |  |
| 457 | 花雕醉鸡 | s2 | 无正确图待来源 |  |  |
| 457 | 花雕醉鸡 | s3 | 无正确图待来源 |  |  |
| 457 | 花雕醉鸡 | s4 | 无正确图待来源 |  |  |
| 457 | 花雕醉鸡 | s5 | 无正确图待来源 |  |  |
| 457 | 花雕醉鸡 | s6 | 无正确图待来源 |  |  |
| 458 | 淮南牛肉汤 Huainan Beef Soup | s1 | 无正确图待来源 |  |  |
| 458 | 淮南牛肉汤 | s2 | 无正确图待来源 |  |  |
| 459 | 淮扬鲫鱼奶汤 Huaiyang Bream in Spicy Broth | s1 | 无正确图待来源 | —（供459 s2补图，本槽s1待来源） | 图归s2 |
| 459 | 淮扬鲫鱼奶汤 | s2 | 无正确图待来源 | —（供459 s1补图，本槽s2待来源） | 图归s1 |
| 459 | 淮扬鲫鱼奶汤 | s3 | 无正确图待来源 | —（供459 s2补图，本槽s3待来源） | 图归s2 |
| 459 | 淮扬鲫鱼奶汤 | s4 | 无正确图待来源 | —（供459 s3补图，本槽s4待来源） | 图归s3 |
| 459 | 淮扬鲫鱼奶汤 | s5 | 无正确图待来源 | —（供459 s3补图，本槽s5待来源） | 图归s3 |
| 460 | 淮扬藕粉圆子 Huaiyang Lotus Root Dumplings | s1 | 无正确图待来源 | —（供460 s2补图，本槽s1待来源） | 图归s2 |
| 460 | 淮扬藕粉圆子 | s2 | 无正确图待来源 | —（供460 s1补图，本槽s2待来源） | 图归s1 |
| 460 | 淮扬藕粉圆子 | s3 | 无正确图待来源 | —（供460 s2补图，本槽s3待来源） | 图归s2 |
| 463 | 黄陂三鲜 Huangpi Three Delicacies | s1 | 无正确图待来源 |  |  |
| 463 | 黄陂三鲜 | s2 | 无正确图待来源 |  |  |
| 463 | 黄陂三鲜 | s3 | 无正确图待来源 |  |  |
| 463 | 黄陂三鲜 | s4 | 无正确图待来源 |  |  |
| 464 | 黄山烧饼 Huangshan Roasted Meat Pie | s1 | 无正确图待来源 |  | S2补入 |
| 464 | 黄山烧饼 | s2 | 无正确图待来源 | —（供464 s3补图，本槽s2待来源） | 图归s3 |
| 464 | 黄山烧饼 | s3 | 不动 |  |  |
| 465 | 黄山炖鸽 Huangshan Stewed Squab | s1 | 不动 |  |  |
| 465 | 黄山炖鸽 | s2 | 不动 |  |  |
| 466 | 花溪牛肉粉 Huaxi Beef Rice Noodles | s1 | 无正确图待来源 |  |  |
| 466 | 花溪牛肉粉 | s2 | 无正确图待来源 |  |  |
| 466 | 花溪牛肉粉 | s3 | 无正确图待来源 | —（供466 s6补图，本槽s3待来源） | 图归s6 |
| 466 | 花溪牛肉粉 | s4 | 无正确图待来源 |  |  |
| 466 | 花溪牛肉粉 | s6 | 唯一源复制 | s6（行11） |  |
| 467 | 什锦豆腐脑 Hubei-Style Assorted Tofu Pudding | s1 | 无正确图待来源 |  |  |
| 467 | 什锦豆腐脑 | s2 | 无正确图待来源 |  |  |
| 467 | 什锦豆腐脑 | s3 | 无正确图待来源 |  |  |
| 467 | 什锦豆腐脑 | s4 | 不动 |  |  |
| 467 | 什锦豆腐脑 | s5 | 无正确图待来源 |  |  |
| 467 | 什锦豆腐脑 | s6 | 无正确图待来源 |  |  |
| 468 | 湖北藕夹 Hubei Lotus Root Fritters | s1 | 无正确图待来源 | —（供468 s4补图，本槽s1待来源） | 图归s4 |
| 468 | 湖北藕夹 | s2 | 无正确图待来源 | —（供468 s4补图，本槽s2待来源） | 图归s4 |
| 469 | 珍珠丸子 | s2 | 不动 |  |  |
| 469 | 珍珠丸子 | s3 | 无正确图待来源 |  |  |
| 469 | 珍珠丸子 | s4 | 无正确图待来源 | —（供469 s5补图，本槽s4待来源） | 图归s5 |
| 469 | 珍珠丸子 | s5 | 无正确图待来源 | —（供469 s6补图，本批无该槽行，本槽s5待来源） | 图归s6 |
| 470 | 烧梅 | s2 | 无正确图待来源 | —（供470 s3补图，本槽s2待来源） | 图归s3 |
| 470 | 烧梅 | s4 | 不动 |  |  |
| 470 | 烧梅 | s5 | 无正确图待来源 |  |  |
| 470 | 烧梅 | s6 | 无正确图待来源 |  |  |
| 470 | 烧梅 | s7 | 无正确图待来源 | —（供470 s1补图，本批无该槽行，本槽s7待来源） | 图归s1 |
| 471 | 湖北炒豆丝 Hubei Stir-Fried Bean & Rice Vermicelli | s1 | 无正确图待来源 |  |  |
| 471 | 湖北炒豆丝 | s3 | 不动 |  |  |
| 473 | 惠安地瓜粉团 | s2 | 不动 |  |  |
| 473 | 惠安地瓜粉团 | s3 | 无正确图待来源 |  |  |
| 473 | 惠安地瓜粉团 | s4 | 无正确图待来源 | —（供473 s3补图，本槽s4待来源） | 图归s3 |
| 473 | 惠安地瓜粉团 | s5 | 无正确图待来源 |  |  |
| 473 | 惠安地瓜粉团 | s6 | 无正确图待来源 |  |  |
| 474 | 毛豆腐 | s2 | 无正确图待来源 |  |  |
| 474 | 毛豆腐 | s3 | 无正确图待来源 |  |  |
| 474 | 毛豆腐 | s4 | 无正确图待来源 | —（供474 s3补图，本槽s4待来源） | 图归s3 |
| 474 | 毛豆腐 | s5 | 无正确图待来源 |  |  |
| 475 | 如意鸡 Hui Style Ruyi Chicken | s1 | 无正确图待来源 |  |  |
| 475 | 如意鸡 | s2 | 无正确图待来源 |  |  |
| 475 | 如意鸡 | s3 | 无正确图待来源 |  |  |
| 475 | 如意鸡 | s4 | 无正确图待来源 |  |  |
| 475 | 如意鸡 | s5 | 无正确图待来源 |  |  |
| 476 | 徽式炒面 Hui-Style Stir-Fried Noodles | s1 | 无正确图待来源 |  |  |
| 476 | 徽式炒面 | s2 | 无正确图待来源 |  |  |
| 476 | 徽式炒面 | s3 | 无正确图待来源 |  |  |
| 476 | 徽式炒面 | s4 | 无正确图待来源 |  |  |
| 477 | 红煨土鸡 | s2 | 无正确图待来源 |  |  |
| 477 | 红煨土鸡 | s3 | 无正确图待来源 | —（供477 s1补图，本批无该槽行，本槽s3待来源） | 图归s1 |
| 477 | 红煨土鸡 | s4 | 无正确图待来源 | —（供477 s3补图，本槽s4待来源） | 图归s3 |
| 477 | 红煨土鸡 | s5 | 无正确图待来源 | —（供477 s3补图，本槽s5待来源） | 图归s3 |
| 478 | 徽州馃 | s2 | 无正确图待来源 | —（供478 s4补图，本槽s2待来源） | 图归s4 |
| 478 | 徽州馃 | s3 | 不动 |  |  |
| 480 | 徽州刀板香 | s3 | 不动 |  |  |
| 480 | 徽州刀板香 | s4 | 不动 |  |  |
| 482 | 糊米酒 Humi Jiu (Baked Rice Wine) | s1 | 无正确图待来源 |  |  |
| 482 | 糊米酒 | s2 | 无正确图待来源 |  |  |
| 482 | 糊米酒 | s3 | 无正确图待来源 |  |  |
| 483 | 豆豉辣椒炒肉 Hunan Fermented Black Bean and Chili Pork | s1 | 无正确图待来源 | —（供483 s4补图，本批无该槽行，本槽s1待来源） | 图归s4 |
| 483 | 豆豉辣椒炒肉 | s3 | 无正确图待来源 |  |  |
| 484 | 豆豉辣椒炒油渣 Hunan Fermented Black Bean and Chili Pork Rinds | s1 | 无正确图待来源 |  |  |
| 484 | 豆豉辣椒炒油渣 | s2 | 不动 |  |  |
| 484 | 豆豉辣椒炒油渣 | s4 | 无正确图待来源 |  | S2补入 |
| 485 | 湖南米粉 Hunan Rice Noodles | s1 | 不动 |  |  |
| 485 | 湖南米粉 | s3 | 无正确图待来源 | —（供485 s2补图，本批无该槽行，本槽s3待来源） | 图归s2 |
| 485 | 湖南米粉 | s4 | 无正确图待来源 |  |  |
| 485 | 湖南米粉 | s5 | 无正确图待来源 |  |  |
| 485 | 湖南米粉 | s6 | 无正确图待来源 |  |  |
| 486 | 湖南腊肉炒笋 Hunan Smoked Bacon with Bamboo Shoots | s1 | 唯一源复制 | s4 | S2补入 |
| 486 | 湖南腊肉炒笋 | s3 | 无正确图待来源 | —（供486 s4补图，本批无该槽行，本槽s3待来源） | 图归s4 |
| 486 | 湖南腊肉炒笋 | s4 | 无正确图待来源 |  | S2补入 |
| 486 | 湖南腊肉炒笋 | s5 | 无正确图待来源 |  |  |
| 486 | 湖南腊肉炒笋 | s6 | 不动 |  |  |
| 487 | 酸辣鸡胗 Hunan-Style Sour and Spicy Chicken Gizzards | s1 | 不动 |  |  |
| 487 | 酸辣鸡胗 | s2 | 无正确图待来源 |  |  |
| 487 | 酸辣鸡胗 | s3 | 无正确图待来源 |  |  |
| 487 | 酸辣鸡胗 | s4 | 无正确图待来源 |  |  |
| 487 | 酸辣鸡胗 | s5 | 无正确图待来源 | —（供487 s1补图，本槽s5待来源） | 图归s1 |
| 488 | 酸辣鸡杂 Hunan-Style Sour and Spicy Chicken Offal | s1 | 无正确图待来源 |  |  |
| 488 | 酸辣鸡杂 | s2 | 无正确图待来源 |  |  |
| 488 | 酸辣鸡杂 | s3 | 无正确图待来源 |  |  |
| 488 | 酸辣鸡杂 | s4 | 不动 |  |  |
| 489 | 酸辣鸭掌 Hunan-Style Sour and Spicy Duck Feet | s1 | 无正确图待来源 |  |  |
| 489 | 酸辣鸭掌 | s2 | 无正确图待来源 |  |  |
| 489 | 酸辣鸭掌 | s3 | 无正确图待来源 |  |  |
| 489 | 酸辣鸭掌 | s4 | 无正确图待来源 |  |  |
| 490 | 酱板鸭 Hunan Spiced Duck | s1 | 不动 |  |  |
| 490 | 酱板鸭 | s2 | 无正确图待来源 |  | S2补入 |
| 490 | 酱板鸭 | s3 | 无正确图待来源 | —（供490 s5补图，本批无该槽行，本槽s3待来源） | 图归s5 |
| 490 | 酱板鸭 | s4 | 无正确图待来源 | —（供490 s5补图，本批无该槽行，本槽s4待来源） | 图归s5 |
| 491 | 口味蟹 Hunan-Style Spicy Crab | s1 | 不动 |  |  |
| 491 | 口味蟹 | s2 | 唯一源复制 | s3 | S2补入 |
| 491 | 口味蟹 | s3 | 无正确图待来源 |  | S2补入 |
| 491 | 口味蟹 | s4 | 不动 |  |  |
| 491 | 口味蟹 | s5 | 无正确图待来源 |  |  |
| 491 | 口味蟹 | s6 | 无正确图待来源 |  |  |
| 492 | 辣椒萝卜 Hunan Spicy Pickled Radish | s1 | 无正确图待来源 |  | S2补入 |
| 492 | 辣椒萝卜 | s3 | 无正确图待来源 |  | S2补入 |
| 492 | 辣椒萝卜 | s5 | 不动 |  |  |
| 493 | 湖南蒸腊肉 Hunan Steamed Smoked Bacon | s1 | 无正确图待来源 |  | S2补入 |
| 494 | 酸豆角炒肉 Hunan-Style Stir-Fried Pork with Pickled Long Beans | s1 | 无正确图待来源 |  | S2补入 |
| 494 | 酸豆角炒肉 | s2 | 无正确图待来源 |  |  |
| 494 | 酸豆角炒肉 | s3 | 无正确图待来源 |  |  |
| 494 | 酸豆角炒肉 | s5 | 无正确图待来源 |  |  |
| 495 | 攸县香干炒肉 Hunan Stir-Fried Youxian Dried Tofu with Pork | s1 | 无正确图待来源 |  | S2补入 |
| 495 | 攸县香干炒肉 | s3 | 无正确图待来源 |  |  |
| 496 | 三套鸭 | s2 | 唯一源复制 | s2（行42） |  |
| 496 | 三套鸭 | s3 | 无正确图待来源 | —（供496 s2补图，本槽s3待来源） | 图归s2 |
| 497 | 芙蓉鲫鱼 | s3 | 无正确图待来源 |  | S2补入 |
| 497 | 芙蓉鲫鱼 | s4 | 不动 |  |  |
| 497 | 芙蓉鲫鱼 | s6 | 无正确图待来源 |  |  |
| 498 | 糖油粑粑 | s2 | 不动 |  |  |
| 498 | 糖油粑粑 | s3 | 无正确图待来源 | —（供498 s2补图，本槽s3待来源） | 图归s2 |
| 499 | 子龙脱袍 Hunan Zilong Depao (Eel & Pork Skin) | s1 | 无正确图待来源 |  |  |
| 499 | 子龙脱袍 | s3 | 无正确图待来源 |  |  |
| 500 | 糊汤粉 Hutang Fen (Thick Fish Noodle Soup) | s1 | 无正确图待来源 |  | S2补入 |
| 500 | 糊汤粉 | s2 | 无正确图待来源 | —（供500 s4补图，本批无该槽行，本槽s2待来源） | 图归s4 |
| 500 | 糊汤粉 | s4 | 无正确图待来源 |  | S2补入 |
| 500 | 糊汤粉 | s5 | 无正确图待来源 |  |  |
| 546 | 老虎菜 Lao Hu Spicy Salad | s1 | 无正确图待来源 |  | S2补入 |
| 546 | 老虎菜 | s2 | 无正确图待来源 |  | S2补入 |
| 546 | 老虎菜 | s3 | 不动 |  |  |
| 547 | 老奶洋芋 Lao Nai Mashed Potatoes | s1 | 无正确图待来源 |  |  |
| 547 | 老奶洋芋 | s2 | 无正确图待来源 | —（供547 s1补图，本槽s2待来源） | 图归s1 |
| 547 | 老奶洋芋 | s4 | 无正确图待来源 |  | S2补入 |
| 548 | 老坛酸菜炒饭 Lao Tan Pickled Veggie Fried Rice | s1 | 无正确图待来源 |  | S2补入 |
| 548 | 老坛酸菜炒饭 | s2 | 无正确图待来源 |  |  |
| 548 | 老坛酸菜炒饭 | s3 | 不动 |  |  |
| 549 | 深夜辣油拌面 Late-Night Chili Oil Noodles | s1 | 无正确图待来源 | —（供549 s2补图，本槽s1待来源） | 图归s2 |
| 549 | 深夜辣油拌面 | s4 | 无正确图待来源 | —（供549 s3补图，本槽s4待来源） | 图归s3 |
| 550 | 深夜蛋盖饭 | s2 | 无正确图待来源 |  |  |
| 550 | 深夜蛋盖饭 | s3 | 无正确图待来源 |  |  |
| 550 | 深夜蛋盖饭 | s4 | 无正确图待来源 |  |  |
| 552 | 青菜瘦肉粥 Lean Meat and Vegetable Congee | s1 | 无正确图待来源 |  |  |
| 552 | 青菜瘦肉粥 | s2 | 不动 |  |  |
| 552 | 青菜瘦肉粥 | s3 | 无正确图待来源 |  | S2补入 |
| 552 | 青菜瘦肉粥 | s4 | 无正确图待来源 |  |  |
| 553 | 柠檬蜂蜜水 Lemon Honey Water | s1 | 不动 |  |  |
| 553 | 柠檬蜂蜜水 | s2 | 无正确图待来源 |  |  |
| 553 | 柠檬蜂蜜水 | s3 | 无正确图待来源 |  |  |
| 554 | 柠檬水 Lemon Water | s1 | 无正确图待来源 |  |  |
| 554 | 柠檬水 | s2 | 无正确图待来源 |  |  |
| 555 | 香茅草烤鱼 Lemongrass Grilled Fish | s1 | 不动 |  |  |
| 555 | 香茅草烤鱼 | s2 | 无正确图待来源 |  |  |
| 555 | 香茅草烤鱼 | s3 | 唯一源复制 | s4 | S2补入 |
| 555 | 香茅草烤鱼 | s4 | 无正确图待来源 |  | S2补入 |
| 555 | 香茅草烤鱼 | s5 | 不动 |  |  |
| 556 | 蚝油生菜 Lettuce with Oyster Sauce | s1 | 无正确图待来源 |  |  |
| 556 | 蚝油生菜 | s2 | 无正确图待来源 | —（供556 s1补图，本槽s2待来源） | 图归s1 |
| 556 | 蚝油生菜 | s3 | 无正确图待来源 | —（供556 s2补图，本槽s3待来源） | 图归s2 |
| 556 | 蚝油生菜 | s4 | 无正确图待来源 |  | S2补入 |
| 556 | 蚝油生菜 | s5 | 无正确图待来源 |  | S2补入 |
| 556 | 蚝油生菜 | s6 | 无正确图待来源 | —（供556 s4补图，本槽s6待来源） | 图归s4 |
| 557 | 李鸿章杂烩 | s3 | 无正确图待来源 | —（供557 s1补图，本槽s3待来源） | 图归s1 |
| 557 | 李鸿章杂烩 | s4 | 无正确图待来源 |  |  |
| 559 | 梁溪脆鳝 Liangxi Crisp Eel | s1 | 无正确图待来源 |  |  |
| 560 | 丽江腊排骨 | s2 | 无正确图待来源 |  |  |
| 560 | 丽江腊排骨 | s3 | 无正确图待来源 |  |  |
| 561 | 浏阳蒸菜 | s1 | 无正确图待来源 |  |  |
| 561 | 浏阳蒸菜 | s2 | 无正确图待来源 |  |  |
| 561 | 浏阳蒸菜 | s3 | 无正确图待来源 |  |  |
| 561 | 浏阳蒸菜 | s4 | 无正确图待来源 |  |  |
| 561 | 浏阳蒸菜 | s5 | 无正确图待来源 |  |  |
| 562 | 糯米鸡 | s1 | 不动 |  |  |
| 562 | 糯米鸡 | s2 | 无正确图待来源 |  | S2补入 |
| 562 | 糯米鸡 | s3 | 无正确图待来源 |  |  |
| 562 | 糯米鸡 | s4 | 无正确图待来源 |  |  |
| 562 | 糯米鸡 | s5 | 无正确图待来源 | —（供562 s4补图，与行10同目标步多源待Muse定夺；本槽s5待来源） | 图归s4 |
| 562 | 糯米鸡 | s6 | 无正确图待来源 | —（供562 s4补图，与行9同目标步多源待Muse定夺；本槽s6待来源） | 图归s4 |
| 564 | 深夜豪华泡面 | s1 | 不动 |  |  |
| 564 | 深夜豪华泡面 | s2 | 无正确图待来源 |  |  |
| 564 | 深夜豪华泡面 | s3 | 无正确图待来源 |  | S2补入 |
| 564 | 深夜豪华泡面 | s4 | 无正确图待来源 |  |  |
| 565 | 罗汉斋 | s1 | 无正确图待来源 |  | S2补入 |
| 565 | 罗汉斋 | s2 | 无正确图待来源 |  | S2补入 |
| 565 | 罗汉斋 | s4 | 无正确图待来源 |  | S2补入 |
| 565 | 罗汉斋 | s5 | 无正确图待来源 |  | S2补入 |
| 566 | 龙抄手 | s1 | 无正确图待来源 |  |  |
| 566 | 龙抄手 | s2 | 无正确图待来源 |  |  |
| 566 | 龙抄手 | s3 | 无正确图待来源 |  |  |
| 566 | 龙抄手 | s4 | 无正确图待来源 |  |  |
| 566 | 龙抄手 | s5 | 无正确图待来源 |  |  |
| 568 | 龙井虾仁 | s1 | 无正确图待来源 |  |  |
| 568 | 龙井虾仁 | s2 | 无正确图待来源 |  |  |
| 568 | 龙井虾仁 | s3 | 无正确图待来源 |  | S2补入 |
| 568 | 龙井虾仁 | s4 | 无正确图待来源 |  | S2补入 |
| 569 | 陇西腊肉 | s1 | 无正确图待来源 |  | S2补入 |
| 569 | 陇西腊肉 | s2 | 唯一源复制 | s1 | S2补入 |
| 569 | 陇西腊肉 | s3 | 无正确图待来源 |  | S2补入 |
| 569 | 陇西腊肉 | s4 | 唯一源复制 | s2 | S2补入 |
| 569 | 陇西腊肉 | s5 | 无正确图待来源 |  |  |
| 570 | 荷叶饼 | s2 | 唯一源复制 | s3 | S2补入 |
| 570 | 荷叶饼 | s3 | 无正确图待来源 |  | S2补入 |
| 571 | 藕粉羹 | s1 | 无正确图待来源 |  |  |
| 572 | 莲子百合粥 | s1 | 无正确图待来源 |  |  |
| 572 | 莲子百合粥 | s2 | 无正确图待来源 |  |  |
| 573 | 莲子百合糖水 | s1 | 无正确图待来源 |  | S2补入 |
| 573 | 莲子百合糖水 | s2 | 唯一源复制 | s1 | S2补入 |
| 573 | 莲子百合糖水 | s3 | 无正确图待来源 |  | S2补入 |
| 573 | 莲子百合糖水 | s4 | 无正确图待来源 |  |  |
| 573 | 莲子百合糖水 | s5 | 唯一源复制 | s2 | S2补入 |
| 573 | 莲子百合糖水 | s6 | 无正确图待来源 |  |  |
| 574 | 莲蓉包 | s1 | 无正确图待来源 |  |  |
| 574 | 莲蓉包 | s2 | 无正确图待来源 |  |  |
| 575 | 丝瓜炒毛豆 | s1 | 无正确图待来源 |  |  |
| 575 | 丝瓜炒毛豆 | s2 | 唯一源复制 | s3 | S2补入 |
| 575 | 丝瓜炒毛豆 | s3 | 无正确图待来源 |  | S2补入 |
| 576 | 丝瓜炒蛋 | s1 | 无正确图待来源 |  |  |
| 576 | 丝瓜炒蛋 | s2 | 无正确图待来源 |  | S2补入 |
| 576 | 丝瓜炒蛋 | s6 | 无正确图待来源 |  |  |
| 577 | 丝瓜炒肉 | s1 | 无正确图待来源 |  |  |
| 577 | 丝瓜炒肉 | s2 | 唯一源复制 | s3 | S2补入 |
| 577 | 丝瓜炒肉 | s3 | 无正确图待来源 |  | S2补入 |
| 577 | 丝瓜炒肉 | s6 | 无正确图待来源 |  |  |
| 578 | 丝瓜汤 | s1 | 无正确图待来源 |  | S2补入 |
| 578 | 丝瓜汤 | s3 | 无正确图待来源 |  | S2补入 |
| 578 | 丝瓜汤 | s5 | 不动 |  |  |
| 579 | 卤煮 | s1 | 无正确图待来源 |  | S2补入 |
| 579 | 卤煮 | s2 | 无正确图待来源 |  |  |
| 579 | 卤煮 | s3 | 无正确图待来源 |  | S2补入 |
| 579 | 卤煮 | s4 | 不动 |  |  |
| 581 | Lychee-Rose Punch | s1 | 无正确图待来源 |  |  |
| 581 | Lychee-Rose Punch | s2 | 无正确图待来源 |  |  |
| 581 | Lychee-Rose Punch | s3 | 无正确图待来源 |  |  |
| 581 | Lychee-Rose Punch | s4 | 无正确图待来源 |  | S2补入 |
| 582 | Mala Tang (DIY Spicy Hot Pot) | s1 | 无正确图待来源 |  |  |
| 582 | Mala Tang (DIY Spicy Hot Pot) | s2 | 不动 |  |  |
| 582 | Mala Tang (DIY Spicy Hot Pot) | s4 | 无正确图待来源 |  |  |
| 583 | Malao Cake | s1 | 无正确图待来源 |  | S2补入 |
| 583 | Malao Cake | s2 | 无正确图待来源 |  | S2补入 |
| 583 | Malao Cake | s4 | 唯一源复制 | s2 | S2补入 |
| 583 | Malao Cake | s5 | 无正确图待来源 |  |  |
| 583 | Malao Cake | s6 | 无正确图待来源 |  |  |
| 583 | Malao Cake | s7 | 不动 |  |  |
| 584 | Mango Pudding | s1 | 无正确图待来源 |  |  |
| 584 | Mango Pudding | s2 | 不动 |  |  |
| 584 | Mango Pudding | s3 | 无正确图待来源 |  | S2补入 |
| 584 | Mango Pudding | s4 | 无正确图待来源 |  |  |
| 585 | Mao-Style Red-Braised Pork | s1 | 无正确图待来源 |  |  |
| 585 | Mao-Style Red-Braised Pork | s3 | 无正确图待来源 |  | S2补入 |
| 585 | Mao-Style Red-Braised Pork | s4 | 无正确图待来源 |  |  |
| 586 | Mapo Tofu | s2 | 无正确图待来源 |  |  |
| 586 | Mapo Tofu | s3 | 无正确图待来源 |  |  |
| 586 | Mapo Tofu | s4 | 无正确图待来源 |  |  |
| 586 | Mapo Tofu | s5 | 无正确图待来源 |  |  |
| 586 | Mapo Tofu | s6 | 无正确图待来源 |  |  |
| 587 | Mashed Eggplant Salad | s2 | 无正确图待来源 |  |  |
| 587 | Mashed Eggplant Salad | s3 | 无正确图待来源 |  |  |
| 587 | Mashed Eggplant Salad | s4 | 无正确图待来源 |  |  |
| 588 | Mashed Purple Sweet Potato | s1 | 无正确图待来源 |  |  |
| 588 | Mashed Purple Sweet Potato | s3 | 无正确图待来源 |  |  |
| 588 | Mashed Purple Sweet Potato | s4 | 无正确图待来源 |  |  |
| 589 | Masterpiece Tofu Shreds Soup | s1 | 无正确图待来源 |  |  |
| 589 | Masterpiece Tofu Shreds Soup | s2 | 无正确图待来源 |  | S2补入 |
| 589 | Masterpiece Tofu Shreds Soup | s3 | 无正确图待来源 |  | S2补入 |
| 589 | Masterpiece Tofu Shreds Soup | s4 | 无正确图待来源 | —（供589 s1补图候选；本行槽s4待来源） | 图归s1 |
| 589 | Masterpiece Tofu Shreds Soup | s5 | 无正确图待来源 |  |  |
| 590 | Matcha Latte | s1 | 不动 |  |  |
| 590 | Matcha Latte | s2 | 无正确图待来源 |  |  |
| 591 | Matsutake Mushroom Chicken Stew | s1 | 无正确图待来源 |  |  |
| 591 | Matsutake Mushroom Chicken Stew | s2 | 无正确图待来源 | —（供591 s1补图候选；本行槽s2待来源） | 图归s1 |
| 591 | Matsutake Mushroom Chicken Stew | s4 | 无正确图待来源 |  |  |
| 591 | Matsutake Mushroom Chicken Stew | s5 | 无正确图待来源 |  |  |
| 592 | Mi Doufu (Rice Tofu Jelly) | s1 | 无正确图待来源 |  | S2补入 |
| 592 | Mi Doufu (Rice Tofu Jelly) | s2 | 无正确图待来源 |  | S2补入 |
| 592 | Mi Doufu (Rice Tofu Jelly) | s3 | 无正确图待来源 |  | S2补入 |
| 592 | Mi Doufu (Rice Tofu Jelly) | s4 | 唯一源复制 | s1 | S2补入 |
| 593 | Miancha (Savory Millet Porridge) | s1 | 无正确图待来源 |  |  |
| 593 | Miancha (Savory Millet Porridge) | s2 | 无正确图待来源 |  |  |
| 593 | Miancha (Savory Millet Porridge) | s3 | 无正确图待来源 |  | S2补入 |
| 593 | Miancha (Savory Millet Porridge) | s4 | 无正确图待来源 |  |  |
| 593 | Miancha (Savory Millet Porridge) | s5 | 无正确图待来源 |  |  |
| 593 | Miancha (Savory Millet Porridge) | s6 | 无正确图待来源 |  |  |
| 593 | Miancha (Savory Millet Porridge) | s7 | 无正确图待来源 |  |  |
| 594 | Mianxianhu (Min Nan Thin Noodle Soup) | s1 | 无正确图待来源 |  | S2补入 |
| 594 | Mianxianhu (Min Nan Thin Noodle Soup) | s2 | 无正确图待来源 |  |  |
| 594 | Mianxianhu (Min Nan Thin Noodle Soup) | s3 | 无正确图待来源 |  |  |
| 594 | Mianxianhu (Min Nan Thin Noodle Soup) | s4 | 无正确图待来源 |  |  |
| 594 | Mianxianhu (Min Nan Thin Noodle Soup) | s5 | 无正确图待来源 |  |  |
| 594 | Mianxianhu (Min Nan Thin Noodle Soup) | s6 | 无正确图待来源 |  |  |
| 595 | Mianyang Rice Noodles | s2 | 无正确图待来源 |  | S2补入 |
| 595 | Mianyang Rice Noodles | s3 | 无正确图待来源 |  |  |
| 595 | Mianyang Rice Noodles | s4 | 无正确图待来源 |  |  |
| 595 | Mianyang Rice Noodles | s5 | 无正确图待来源 |  | S2补入 |
| 596 | Mianyang Triple Steamed Dish | s1 | 无正确图待来源 |  |  |
| 596 | Mianyang Triple Steamed Dish | s2 | 无正确图待来源 |  |  |
| 596 | Mianyang Triple Steamed Dish | s3 | 无正确图待来源 |  |  |
| 596 | Mianyang Triple Steamed Dish | s4 | 无正确图待来源 |  | S2补入 |
| 598 | Mifanzi and Mianfeizi (Rice Sausage and Wheat Stomach) | s1 | 无正确图待来源 |  |  |
| 598 | Mifanzi and Mianfeizi (Rice Sausage and Wheat Stomach) | s2 | 无正确图待来源 |  |  |
| 598 | Mifanzi and Mianfeizi (Rice Sausage and Wheat Stomach) | s3 | 无正确图待来源 |  |  |
| 598 | Mifanzi and Mianfeizi (Rice Sausage and Wheat Stomach) | s4 | 不动 |  |  |
| 598 | Mifanzi and Mianfeizi (Rice Sausage and Wheat Stomach) | s5 | 无正确图待来源 |  |  |
| 598 | Mifanzi and Mianfeizi (Rice Sausage and Wheat Stomach) | s6 | 无正确图待来源 |  |  |
| 598 | Mifanzi and Mianfeizi (Rice Sausage and Wheat Stomach) | s7 | 不动 |  |  |
| 600 | White-Cut Chicken | s1 | 无正确图待来源 |  |  |
| 600 | White-Cut Chicken | s3 | 无正确图待来源 |  |  |
| 600 | White-Cut Chicken | s4 | 无正确图待来源 |  |  |
| 601 | Mineral Water | s1 | 无正确图待来源 |  |  |
| 601 | Mineral Water | s2 | 无正确图待来源 |  |  |
| 601 | Mineral Water | s3 | 无正确图待来源 |  |  |
| 602 | Minnan Fried Cake | s2 | 不动 |  |  |
| 602 | Minnan Fried Cake | s3 | 无正确图待来源 |  |  |
| 604 | Mount Tai Three Delicacies Soup | s1 | 无正确图待来源 |  | S2补入 |
| 604 | Mount Tai Three Delicacies Soup | s2 | 唯一源复制 | s1 | S2补入 |
| 605 | Mu Shu Pork | s1 | 不动 |  |  |
| 605 | Mu Shu Pork | s2 | 无正确图待来源 |  | S2补入 |
| 605 | Mu Shu Pork | s3 | 无正确图待来源 |  |  |
| 606 | Multigrain Rice | s1 | 不动 |  |  |
| 606 | Multigrain Rice | s2 | 无正确图待来源 |  | S2补入 |
| 607 | Mung Bean Congee | s2 | 不动 |  |  |
| 607 | Mung Bean Congee | s4 | 无正确图待来源 |  |  |
| 608 | Mung Bean Paste | s1 | 无正确图待来源 |  |  |
| 608 | Mung Bean Paste | s2 | 无正确图待来源 |  | S2补入 |
| 608 | Mung Bean Paste | s3 | 无正确图待来源 |  |  |
| 608 | Mung Bean Paste | s4 | 无正确图待来源 |  |  |
| 609 | Mung Bean Soup | s1 | 不动 |  |  |
| 609 | Mung Bean Soup | s2 | 唯一源复制 | s3 | S2补入 |
| 609 | Mung Bean Soup | s3 | 无正确图待来源 |  | S2补入 |
| 609 | Mung Bean Soup | s4 | 无正确图待来源 |  |  |
| 609 | Mung Bean Soup | s5 | 无正确图待来源 |  | S2补入 |
| 609 | Mung Bean Soup | s6 | 无正确图待来源 |  |  |
| 611 | Mushroom Soup | s1 | 不动 |  |  |
| 611 | Mushroom Soup | s2 | 唯一源复制 | s3 | S2补入 |
| 611 | Mushroom Soup | s3 | 唯一源复制 | s4 | S2补入 |
| 611 | Mushroom Soup | s4 | 无正确图待来源 |  | S2补入 |
| 611 | Mushroom Soup | s6 | 无正确图待来源 |  |  |
| 611 | Mushroom Soup | s7 | 不动 |  |  |
| 613 | Mushrooms with Rape | s2 | 无正确图待来源 |  | S2补入 |
| 613 | Mushrooms with Rape | s3 | 无正确图待来源 |  |  |
| 613 | Mushrooms with Rape | s4 | 不动 |  |  |
| 614 | Nanjing Duck Blood and Vermicelli Soup | s1 | 无正确图待来源 |  | S2补入 |
| 614 | Nanjing Duck Blood and Vermicelli Soup | s2 | 无正确图待来源 |  |  |
| 614 | Nanjing Duck Blood and Vermicelli Soup | s3 | 唯一源复制 | s1 | S2补入 |
| 614 | Nanjing Duck Blood and Vermicelli Soup | s4 | 无正确图待来源 |  |  |
| 614 | Nanjing Duck Blood and Vermicelli Soup | s5 | 无正确图待来源 |  |  |
| 615 | Nanjing Pan-Fried Liver | s1 | 无正确图待来源 |  |  |
| 615 | Nanjing Pan-Fried Liver | s2 | 无正确图待来源 |  | S2补入 |
| 615 | Nanjing Pan-Fried Liver | s3 | 无正确图待来源 |  |  |
| 615 | Nanjing Pan-Fried Liver | s4 | 无正确图待来源 |  |  |
| 616 | Nanning Laoyou Rice Noodles | s1 | 不动 |  |  |
| 616 | Nanning Laoyou Rice Noodles | s3 | 不动 |  |  |
| 616 | Nanning Laoyou Rice Noodles | s4 | 无正确图待来源 |  | S2补入 |
| 618 | Ningbo Tangyuan (Sweet Rice Balls) | s3 | 不动 |  |  |
| 618 | Ningbo Tangyuan (Sweet Rice Balls) | s4 | 无正确图待来源 |  | S2补入 |
| 619 | Ningbo-Style Taro & Pork (Crispy Squares) | s1 | 不动 |  |  |
| 619 | Ningbo-Style Taro & Pork (Crispy Squares) | s2 | 无正确图待来源 |  | S2补入 |
| 619 | Ningbo-Style Taro & Pork (Crispy Squares) | s3 | 无正确图待来源 |  |  |
| 619 | Ningbo-Style Taro & Pork (Crispy Squares) | s4 | 无正确图待来源 |  | S2补入 |
| 620 | Noodles with Shredded Pork and Preserved Greens | s1 | 不动 |  |  |
| 620 | Noodles with Shredded Pork and Preserved Greens | s2 | 不动 |  |  |
| 620 | Noodles with Shredded Pork and Preserved Greens | s4 | 无正确图待来源 |  |  |
| 621 | Northeast Braised Beef with Potatoes | s4 | 无正确图待来源 |  | S2补入 |
| 622 | Northeastern Braised Beef with Radish | s1 | 无正确图待来源 |  | S2补入 |
| 622 | Northeastern Braised Beef with Radish | s2 | 无正确图待来源 |  | S2补入 |
| 623 | Northeast Braised Eggplant with Potatoes | s3 | 无正确图待来源 |  | S2补入 |
| 623 | Northeast Braised Eggplant with Potatoes | s5 | 无正确图待来源 |  | S2补入 |
| 624 | Northeast Braised Green Beans in Soy Sauce | s4 | 无正确图待来源 |  | S2补入 |
| 625 | Northeast Braised Assorted Medley | s2 | 无正确图待来源 |  |  |
| 625 | Northeast Braised Assorted Medley | s3 | 无正确图待来源 |  | S2补入 |
| 626 | Northeast Braised Pork Bones | s1 | 不动 |  |  |
| 626 | Northeast Braised Pork Bones | s4 | 唯一源复制 | s5 | S2补入 |
| 626 | Northeast Braised Pork Bones | s5 | 无正确图待来源 |  | S2补入 |
| 627 | Northeast Cabbage and Vermicelli Stew | s1 | 无正确图待来源 |  | S2补入 |
| 627 | Northeast Cabbage and Vermicelli Stew | s3 | 无正确图待来源 |  | S2补入 |
| 628 | Northeast Cabbage Rice Wraps | s1 | 无正确图待来源 |  |  |
| 628 | Northeast Cabbage Rice Wraps | s2 | 无正确图待来源 |  |  |
| 628 | Northeast Cabbage Rice Wraps | s5 | 无正确图待来源 |  | S2补入 |
| 629 | Northeast Cold Tofu Skin Salad | s2 | 无正确图待来源 |  | S2补入 |
| 629 | Northeast Cold Tofu Skin Salad | s3 | 无正确图待来源 |  | S2补入 |
| 629 | Northeast Cold Tofu Skin Salad | s4 | 无正确图待来源 |  | S2补入 |
| 629 | Northeast Cold Tofu Skin Salad | s5 | 唯一源复制 | s3 | S2补入 |
| 630 | Northeast Crudités with Soy Bean Paste | s1 | 无正确图待来源 |  |  |
| 630 | Northeast Crudités with Soy Bean Paste | s2 | 无正确图待来源 |  | S2补入 |
| 630 | Northeast Crudités with Soy Bean Paste | s3 | 无正确图待来源 |  |  |
| 631 | Northeast Dough Drop Soup | s3 | 无正确图待来源 |  | S2补入 |
| 632 | Northeast One-Pot Stew with Cornbread | s1 | 无正确图待来源 |  | S2补入 |
| 632 | Northeast One-Pot Stew with Cornbread | s2 | 唯一源复制 | s1 | S2补入 |
| 632 | Northeast One-Pot Stew with Cornbread | s3 | 无正确图待来源 |  | S2补入 |
| 632 | Northeast One-Pot Stew with Cornbread | s4 | 无正确图待来源 |  | S2补入 |
| 632 | Northeast One-Pot Stew with Cornbread | s5 | 唯一源复制 | s2 | S2补入 |
| 632 | Northeast One-Pot Stew with Cornbread | s6 | 不动 |  |  |
| 632 | Northeast One-Pot Stew with Cornbread | s7 | 无正确图待来源 |  |  |
| 634 | Northeast Pickled Cabbage and Pork Bone Stew | s2 | 唯一源复制 | s4 | S2补入 |
| 634 | Northeast Pickled Cabbage and Pork Bone Stew | s3 | 无正确图待来源 |  | S2补入 |
| 634 | Northeast Pickled Cabbage and Pork Bone Stew | s4 | 无正确图待来源 |  | S2补入 |
| 634 | Northeast Pickled Cabbage and Pork Bone Stew | s5 | 无正确图待来源 |  | S2补入 |
| 635 | Northeast Pickled Cabbage and Pork Belly | s1 | 无正确图待来源 |  | S2补入 |
| 635 | Northeast Pickled Cabbage and Pork Belly | s2 | 无正确图待来源 |  |  |
| 635 | Northeast Pickled Cabbage and Pork Belly | s4 | 无正确图待来源 |  | S2补入 |
| 636 | Northeast Pickled Cabbage, Pork Belly and Blood Sausage | s4 | 无正确图待来源 |  | S2补入 |
| 637 | Northeast Pickled Cabbage and Pork Hot Pot | s1 | 不动 |  |  |
| 637 | Northeast Pickled Cabbage and Pork Hot Pot | s4 | 无正确图待来源 |  | S2补入 |
| 638 | Northeast Shredded Potato and Pork Stir-Fry | s2 | 无正确图待来源 |  |  |
| 638 | Northeast Shredded Potato and Pork Stir-Fry | s5 | 无正确图待来源 |  | S2补入 |
| 639 | Northeast Rustic Stew | s2 | 无正确图待来源 |  | S2补入 |
| 639 | Northeast Rustic Stew | s3 | 无正确图待来源 |  | S2补入 |
| 640 | Northeast Soy-Braised Pork Ribs | s2 | 无正确图待来源 |  |  |
| 640 | Northeast Soy-Braised Pork Ribs | s4 | 无正确图待来源 |  |  |
| 641 | Northeast Steamed Pork Belly | s1 | 无正确图待来源 |  | S2补入 |
| 641 | Northeast Steamed Pork Belly | s4 | 无正确图待来源 |  | S2补入 |
| 642 | Northeast-Style Scrambled Tofu | s3 | 唯一源复制 | s4 | S2补入 |
| 642 | Northeast-Style Scrambled Tofu | s4 | 无正确图待来源 |  | S2补入 |
| 643 | Northeast Tomato Beef Brisket Soup | s3 | 无正确图待来源 |  |  |
| 644 | Northeastern Braised Pork Ribs with Green Beans | s1 | 无正确图待来源 |  | S2补入 |
| 644 | Northeastern Braised Pork Ribs with Green Beans | s2 | 唯一源复制 | s1 | S2补入 |
| 644 | Northeastern Braised Pork Ribs with Green Beans | s3 | 唯一源复制 | s2 | S2补入 |
| 645 | Northeastern Braised Pork with Glass Noodles | s1 | 无正确图待来源 |  |  |
| 647 | Northern Vegetable Corn Dumplings | s1 | 无正确图待来源 |  | S2补入 |
| 647 | Northern Vegetable Corn Dumplings | s3 | 无正确图待来源 |  | S2补入 |
| 648 | Northwest Braised Lamb with Potatoes | s2 | 无正确图待来源 |  | S2补入 |
| 648 | Northwest Braised Lamb with Potatoes | s4 | 唯一源复制 | s2 | S2补入 |
| 648 | Northwest Braised Lamb with Potatoes | s5 | 无正确图待来源 |  |  |
| 649 | Northwest Buckwheat Hele Noodles | s1 | 无正确图待来源 |  |  |
| 649 | Northwest Buckwheat Hele Noodles | s2 | 唯一源复制 | s4 |  |
| 649 | Northwest Buckwheat Hele Noodles | s3 | 无正确图待来源 |  | S2补入 |
| 649 | Northwest Buckwheat Hele Noodles | s4 | 无正确图待来源 | —（供649 s2补图候选；本行槽s4待来源） | 图归s2 |
| 649 | Northwest Buckwheat Hele Noodles | s5 | 无正确图待来源 |  |  |
| 650 | Northwest Lamb Pan-Fried Bread | s1 | 无正确图待来源 |  |  |
| 650 | Northwest Lamb Pan-Fried Bread | s2 | 无正确图待来源 |  |  |
| 650 | Northwest Lamb Pan-Fried Bread | s4 | 无正确图待来源 |  |  |
| 650 | Northwest Lamb Pan-Fried Bread | s5 | 无正确图待来源 |  |  |
| 651 | Northwestern Beef Noodle Flakes Soup | s1 | 无正确图待来源 |  |  |
| 651 | Northwestern Beef Noodle Flakes Soup | s2 | 无正确图待来源 |  | S2补入 |
| 652 | Northwestern Lamb and Carrot Stew | s1 | 不动 |  |  |
| 652 | Northwestern Lamb and Carrot Stew | s3 | 无正确图待来源 |  | S2补入 |
| 653 | Oil-Splashed Noodles | s1 | 无正确图待来源 |  |  |
| 653 | Oil-Splashed Noodles | s2 | 无正确图待来源 |  |  |
| 653 | Oil-Splashed Noodles | s3 | 无正确图待来源 |  | S2补入 |
| 654 | Okra and Tofu Salad | s1 | 无正确图待来源 |  | S2补入 |
| 654 | Okra and Tofu Salad | s3 | 无正确图待来源 |  | S2补入 |
| 654 | Okra and Tofu Salad | s5 | 无正确图待来源 |  |  |
| 655 | Okra with Garlic Sauce | s3 | 无正确图待来源 |  | S2补入 |
| 656 | Old Beijing Sugar-Flatbread | s3 | 无正确图待来源 |  | S2补入 |
| 656 | Old Beijing Sugar-Flatbread | s6 | 无正确图待来源 |  | S2补入 |
| 657 | Old Hen Chicken Soup | s1 | 不动 |  |  |
| 657 | Old Hen Chicken Soup | s2 | 无正确图待来源 |  |  |
| 658 | Old Jinan Braised Pork Strips | s1 | 不动 |  |  |
| 658 | Old Jinan Braised Pork Strips | s3 | 无正确图待来源 |  | S2补入 |
| 659 | Oolong Tea | s1 | 无正确图待来源 |  |  |
| 659 | Oolong Tea | s2 | 无正确图待来源 |  |  |
| 659 | Oolong Tea | s3 | 无正确图待来源 |  |  |
| 659 | Oolong Tea | s4 | 无正确图待来源 |  |  |
| 659 | Oolong Tea | s5 | 无正确图待来源 |  |  |
| 661 | Osmanthus Cake | s3 | 无正确图待来源 |  | S2补入 |
| 663 | Oven-Baked Spicy Fish | s2 | 无正确图待来源 |  |  |
| 663 | Oven-Baked Spicy Fish | s3 | 无正确图待来源 |  | S2补入 |
| 663 | Oven-Baked Spicy Fish | s4 | 不动 |  |  |
| 663 | Oven-Baked Spicy Fish | s6 | 无正确图待来源 |  | S2补入 |
| 664 | Oven-Roasted Chicken Legs | s1 | 不动 |  |  |
| 664 | Oven-Roasted Chicken Legs | s3 | 无正确图待来源 |  | S2补入 |
| 665 | Oyster Cake | s3 | 无正确图待来源 |  | S2补入 |
| 666 | Oyster Omelet | s2 | 无正确图待来源 |  | S2补入 |
| 666 | Oyster Omelet | s3 | 无正确图待来源 |  |  |
| 666 | Oyster Omelet | s4 | 无正确图待来源 |  |  |
| 666 | Oyster Omelet | s5 | 无正确图待来源 |  |  |
| 667 | King Oyster Mushrooms in Oyster Sauce | s2 | 无正确图待来源 |  | S2补入 |
| 667 | King Oyster Mushrooms in Oyster Sauce | s3 | 唯一源复制 | s2 | S2补入 |
| 668 | Oyster & Tofu Soup | s2 | 无正确图待来源 |  |  |
| 668 | Oyster & Tofu Soup | s3 | 无正确图待来源 |  |  |
| 669 | Pan-Fried Beef Buns | s1 | 无正确图待来源 |  |  |
| 669 | Pan-Fried Beef Buns | s2 | 无正确图待来源 |  |  |
| 669 | Pan-Fried Beef Buns | s3 | 无正确图待来源 |  |  |
| 669 | Pan-Fried Beef Buns | s4 | 无正确图待来源 |  |  |
| 672 | Pan-Fried Pork Loin | s1 | 无正确图待来源 |  | S2补入 |
| 672 | Pan-Fried Pork Loin | s2 | 无正确图待来源 |  |  |
| 672 | Pan-Fried Pork Loin | s4 | 无正确图待来源 |  |  |
| 673 | Pan-Fried Pork Meatballs | s2 | 无正确图待来源 |  | S2补入 |
| 673 | Pan-Fried Pork Meatballs | s3 | 无正确图待来源 |  | S2补入 |
| 673 | Pan-Fried Pork Meatballs | s4 | 无正确图待来源 |  | S2补入 |
| 673 | Pan-Fried Pork Meatballs | s5 | 无正确图待来源 |  | S2补入 |
| 673 | Pan-Fried Pork Meatballs | s6 | 无正确图待来源 |  | S2补入 |
| 673 | Pan-Fried Pork Meatballs | s7 | 无正确图待来源 |  | S2补入 |
| 674 | Pan-Fried Tofu | s1 | 无正确图待来源 |  |  |
| 674 | Pan-Fried Tofu | s2 | 无正确图待来源 |  |  |
| 674 | Pan-Fried Tofu | s4 | 无正确图待来源 |  |  |
| 675 | Pan-Seared Hairtail | s3 | 无正确图待来源 |  | S2补入 |
| 675 | Pan-Seared Hairtail | s4 | 无正确图待来源 |  | S2补入 |
| 676 | Pan-Seared Yellow Croaker | s2 | 无正确图待来源 | —（供676 s1补图候选；本行槽s2待来源） | 图归s1 |
| 676 | Pan-Seared Yellow Croaker | s3 | 无正确图待来源 |  | S2补入 |
| 676 | Pan-Seared Yellow Croaker | s4 | 无正确图待来源 |  | S2补入 |
| 677 | Pao Huang Bao (Milk Custard Bun) | s1 | 唯一源复制 | s3 | S2补入 |
| 677 | Pao Huang Bao (Milk Custard Bun) | s2 | 唯一源复制 | s1 | S2补入 |
| 677 | Pao Huang Bao (Milk Custard Bun) | s3 | 无正确图待来源 |  | S2补入 |
| 678 | Papaya Crucian Carp Soup | s1 | 无正确图待来源 |  | S2补入 |
| 678 | Papaya Crucian Carp Soup | s4 | 无正确图待来源 | —（供678 s1补图候选；本行槽s4待来源） | 图归s1 |
| 679 | Paper-Thin Spiced Beef | s2 | 无正确图待来源 | —（供679 s1补图候选；本行槽s2待来源） | 图归s1 |
| 679 | Paper-Thin Spiced Beef | s3 | 无正确图待来源 |  |  |
| 679 | Paper-Thin Spiced Beef | s4 | 无正确图待来源 |  |  |
| 679 | Paper-Thin Spiced Beef | s1 | 唯一源复制 | s2 | v82 第6条补行：图归别步配对落到目标槽位 |
| 680 | Paper-Thin Sweet Potato Chips | s1 | 无正确图待来源 |  |  |
| 680 | Paper-Thin Sweet Potato Chips | s2 | 唯一源复制 | s3 | S2补入 |
| 680 | Paper-Thin Sweet Potato Chips | s3 | 无正确图待来源 |  | S2补入 |
| 681 | Peanut & Pork Trotter Soup | s1 | 不动 |  |  |
| 681 | Peanut & Pork Trotter Soup | s2 | 无正确图待来源 |  |  |
| 681 | Peanut & Pork Trotter Soup | s3 | 无正确图待来源 |  | S2补入 |
| 682 | Peanut Sweet Soup | s2 | 无正确图待来源 |  |  |
| 684 | Peking Braised Pork Trotter | s1 | 无正确图待来源 |  |  |
| 684 | Peking Braised Pork Trotter | s2 | 无正确图待来源 |  | S2补入 |
| 684 | Peking Braised Pork Trotter | s4 | 无正确图待来源 |  |  |
| 684 | Peking Braised Pork Trotter | s5 | 无正确图待来源 |  | S2补入 |
| 685 | Peking Roast Duck | s2 | 不动 |  |  |
| 685 | Peking Roast Duck | s3 | 无正确图待来源 |  | S2补入 |
| 685 | Peking Roast Duck | s4 | 无正确图待来源 |  | S2补入 |
| 686 | Peking-Style Shredded Pork in Sweet Bean Sauce | s2 | 无正确图待来源 |  |  |
| 686 | Peking-Style Shredded Pork in Sweet Bean Sauce | s3 | 无正确图待来源 |  |  |
| 686 | Peking-Style Shredded Pork in Sweet Bean Sauce | s4 | 唯一源复制 | s5 | S2补入 |
| 686 | Peking-Style Shredded Pork in Sweet Bean Sauce | s5 | 无正确图待来源 |  | S2补入 |
| 687 | Peking-Style Boiled Pork | s1 | 无正确图待来源 |  | S2补入 |
| 688 | Peking Style Roasted Lamb | s1 | 无正确图待来源 |  |  |
| 688 | Peking Style Roasted Lamb | s4 | 无正确图待来源 |  |  |
| 688 | Peking Style Roasted Lamb | s5 | 无正确图待来源 |  |  |
| 689 | Pepper Meat Flatbread | s1 | 无正确图待来源 |  |  |
| 689 | Pepper Meat Flatbread | s2 | 唯一源复制 | s3 | S2补入 |
| 689 | Pepper Meat Flatbread | s3 | 无正确图待来源 |  | S2补入 |
| 690 | Shanghai Pickled Vegetable & Yellow Croaker Soup | s2 | 无正确图待来源 |  |  |
| 690 | Shanghai Pickled Vegetable & Yellow Croaker Soup | s3 | 无正确图待来源 |  | S2补入 |
| 690 | Shanghai Pickled Vegetable & Yellow Croaker Soup | s5 | 无正确图待来源 | —（供690 s1补图候选；本行槽s5待来源） | 图归s1 |
| 690 | Shanghai Pickled Vegetable & Yellow Croaker Soup | s1 | 唯一源复制 | s5 | v82 第6条补行：图归别步配对落到目标槽位 |
| 693 | Pine Nut Fish Roe Stir-fry | s1 | 无正确图待来源 |  |  |
| 693 | Pine Nut Fish Roe Stir-fry | s2 | 无正确图待来源 |  | S2补入 |
| 694 | Pineapple Bread | s1 | 无正确图待来源 |  |  |
| 694 | Pineapple Bread | s2 | 无正确图待来源 |  |  |
| 694 | Pineapple Bread | s3 | 无正确图待来源 |  |  |
| 695 | Pineapple Bun With Butter | s1 | 无正确图待来源 |  |  |
| 695 | Pineapple Bun With Butter | s2 | 无正确图待来源 |  |  |
| 696 | Pingqiao Tofu | s2 | 无正确图待来源 |  | S2补入 |
| 696 | Pingqiao Tofu | s3 | 无正确图待来源 |  | S2补入 |
| 696 | Pingqiao Tofu | s4 | 无正确图待来源 |  | S2补入 |
| 697 | Sweet and Sour Pork Ribs with Plum | s2 | 无正确图待来源 | —（供697 s4补图候选；本行槽s2待来源） | 图归s4 |
| 697 | Sweet and Sour Pork Ribs with Plum | s3 | 无正确图待来源 |  |  |
| 697 | Sweet and Sour Pork Ribs with Plum | s4 | 多源待判 | s2,s5 | S2表s5 / 变体证据s2 两候选，等 Muse 裁定 |
| 697 | Sweet and Sour Pork Ribs with Plum | s5 | 无正确图待来源 |  | S2补入 |
| 698 | Plum Wine Spritzer | s1 | 无正确图待来源 |  |  |
| 698 | Plum Wine Spritzer | s2 | 无正确图待来源 |  |  |
| 698 | Plum Wine Spritzer | s3 | 无正确图待来源 |  | S2补入 |
| 699 | Poached Chicken Breast | s1 | 无正确图待来源 | —（供699 s4补图候选；本行槽s1待来源） | 图归s4 |
| 699 | Poached Chicken Breast | s2 | 无正确图待来源 |  |  |
| 699 | Poached Chicken Breast | s4 | 唯一源复制 | s1 | v82 第6条补行：图归别步配对落到目标槽位 |
| 700 | Poached Duck | s1 | 无正确图待来源 |  |  |
| 700 | Poached Duck | s2 | 唯一源复制 | s5 | S2补入 |
| 700 | Poached Duck | s3 | 无正确图待来源 |  | S2补入 |
| 700 | Poached Duck | s4 | 无正确图待来源 |  |  |
| 700 | Poached Duck | s5 | 无正确图待来源 |  | S2补入 |
| 701 | Poached Shrimp | s3 | 无正确图待来源 |  | S2补入 |
| 703 | Pork and Celery Dumplings | s1 | 无正确图待来源 |  |  |
| 703 | Pork and Celery Dumplings | s3 | 唯一源复制 | s4 | S2补入 |
| 703 | Pork and Celery Dumplings | s4 | 无正确图待来源 |  | S2补入 |
| 704 | Pork and Scallion Dumplings | s3 | 不动 |  |  |
| 705 | Pork Aorta Slices | s1 | 无正确图待来源 |  |  |
| 705 | Pork Aorta Slices | s2 | 唯一源复制 | s4 | S2补入 |
| 705 | Pork Aorta Slices | s3 | 无正确图待来源 |  | S2补入 |
| 705 | Pork Aorta Slices | s4 | 无正确图待来源 |  | S2补入 |
| 705 | Pork Aorta Slices | s5 | 无正确图待来源 |  | S2补入 |
| 705 | Pork Aorta Slices | s6 | 无正确图待来源 |  | S2补入 |
| 705 | Pork Aorta Slices | s7 | 无正确图待来源 |  |  |
| 706 | Pork Rib and Lotus Root Soup | s1 | 不动 |  |  |
| 706 | Pork Rib and Lotus Root Soup | s2 | 无正确图待来源 |  | S2补入 |
| 707 | Pork Steamed Buns with Preserved Vegetables | s1 | 无正确图待来源 | —（供707 s4补图候选；本行槽s1待来源） | 图归s4 |
| 707 | Pork Steamed Buns with Preserved Vegetables | s2 | 无正确图待来源 |  | S2补入 |
| 707 | Pork Steamed Buns with Preserved Vegetables | s3 | 无正确图待来源 |  | S2补入 |
| 708 | Portuguese Egg Tart | s1 | 无正确图待来源 | —（供708 s2补图候选；本行槽s1待来源） | 图归s2 |
| 708 | Portuguese Egg Tart | s5 | 无正确图待来源 |  | S2补入 |
| 709 | Shrimp Chips | s1 | 无正确图待来源 |  |  |
| 709 | Shrimp Chips | s2 | 无正确图待来源 |  |  |
| 709 | Shrimp Chips | s3 | 无正确图待来源 |  |  |
| 709 | Shrimp Chips | s4 | 无正确图待来源 |  |  |
| 710 | Dish Grandma Preserved Vegetable Scramble | s1 | 不动 |  |  |
| 710 | Dish Grandma Preserved Vegetable Scramble | s2 | 无正确图待来源 |  | S2补入 |
| 710 | Dish Grandma Preserved Vegetable Scramble | s3 | 无正确图待来源 |  | S2补入 |
| 710 | Dish Grandma Preserved Vegetable Scramble | s4 | 无正确图待来源 |  |  |
| 710 | Dish Grandma Preserved Vegetable Scramble | s5 | 无正确图待来源 |  |  |
| 711 | Private House Style Braised Beef Brisket | s1 | 不动 |  |  |
| 711 | Private House Style Braised Beef Brisket | s2 | 无正确图待来源 |  | S2补入 |
| 711 | Private House Style Braised Beef Brisket | s3 | 无正确图待来源 |  |  |
| 712 | Private House Style Braised Jumbo Shrimp | s2 | 唯一源复制 | s3 | S2补入 |
| 712 | Private House Style Braised Jumbo Shrimp | s3 | 唯一源复制 | s4 | S2补入 |
| 712 | Private House Style Braised Jumbo Shrimp | s4 | 无正确图待来源 |  | S2补入 |
| 713 | Private House Style Clay Pot Rice | s1 | 不动 |  |  |
| 713 | Private House Style Clay Pot Rice | s2 | 无正确图待来源 |  | S2补入 |
| 713 | Private House Style Clay Pot Rice | s3 | 无正确图待来源 |  |  |
| 714 | Private House Style Pickled Cabbage Fish | s3 | 无正确图待来源 |  | S2补入 |
| 716 | Private House Style Steamed Chicken | s1 | 无正确图待来源 |  |  |
| 716 | Private House Style Steamed Chicken | s2 | 不动 |  |  |
| 716 | Private House Style Steamed Chicken | s3 | 无正确图待来源 |  | S2补入 |
| 717 | Private House Style Tofu | s1 | 不动 |  |  |
| 717 | Private House Style Tofu | s2 | 无正确图待来源 |  | S2补入 |
| 717 | Private House Style Tofu | s3 | 无正确图待来源 |  | S2补入 |
| 717 | Private House Style Tofu | s4 | 唯一源复制 | s3 | S2补入 |
| 718 | Private House Style Tomato Beef Brisket | s2 | 不动 |  |  |
| 718 | Private House Style Tomato Beef Brisket | s4 | 无正确图待来源 |  |  |
| 719 | Pumpkin Congee | s2 | 不动 |  |  |
| 719 | Pumpkin Congee | s3 | 无正确图待来源 |  | S2补入 |
| 720 | Putian Braised Noodles | s1 | 无正确图待来源 |  | S2补入 |
| 720 | Putian Braised Noodles | s2 | 唯一源复制 | s1 | S2补入 |
| 721 | Putian Stir-Fried Meat | s2 | 唯一源复制 | s3 | S2补入 |
| 721 | Putian Stir-Fried Meat | s3 | 无正确图待来源 |  | S2补入 |
| 721 | Putian Stir-Fried Meat | s4 | 唯一源复制 | s2 | S2补入 |
| 722 | Qianjiang Crayfish | s1 | 无正确图待来源 |  |  |
| 722 | Qianjiang Crayfish | s2 | 无正确图待来源 |  |  |
| 722 | Qianjiang Crayfish | s3 | 无正确图待来源 |  | S2补入 |
| 722 | Qianjiang Crayfish | s4 | 不动 |  |  |
| 722 | Qianjiang Crayfish | s5 | 无正确图待来源 |  | S2补入 |
| 723 | Qianlong Cabbage with Sesame Paste | s3 | 唯一源复制 | s4 | S2补入 |
| 723 | Qianlong Cabbage with Sesame Paste | s4 | 无正确图待来源 |  | S2补入 |
| 724 | Qiaojiao Beef Soup | s1 | 唯一源复制 | s2 | S2补入 |
| 724 | Qiaojiao Beef Soup | s2 | 唯一源复制 | s1 | S2补入 |
| 725 | Green Pepper Egg Stir-Fry | s1 | 无正确图待来源 |  | S2补入 |
| 725 | Green Pepper Egg Stir-Fry | s2 | 不动 |  |  |
| 725 | Green Pepper Egg Stir-Fry | s3 | 无正确图待来源 |  | S2补入 |
| 725 | Green Pepper Egg Stir-Fry | s4 | 无正确图待来源 |  | S2补入 |
| 725 | Green Pepper Egg Stir-Fry | s5 | 唯一源复制 | s3 | S2补入 |
| 726 | Qinghai Clay Pot Lamb | s1 | 不动 |  |  |
| 726 | Qinghai Clay Pot Lamb | s2 | 不动 |  |  |
| 726 | Qinghai Clay Pot Lamb | s3 | 无正确图待来源 |  | S2补入 |
| 726 | Qinghai Clay Pot Lamb | s4 | 无正确图待来源 |  |  |
| 727 | Qingyan Braised Pork Trotters | s1 | 无正确图待来源 |  | S2补入 |
| 727 | Qingyan Braised Pork Trotters | s2 | 无正确图待来源 |  |  |
| 727 | Qingyan Braised Pork Trotters | s3 | 无正确图待来源 |  |  |
| 727 | Qingyan Braised Pork Trotters | s5 | 无正确图待来源 |  | S2补入 |
| 728 | Qingyan Braised Tofu | s1 | 无正确图待来源 |  |  |
| 729 | Qixing Fish Balls | s1 | 无正确图待来源 |  | S2补入 |
| 729 | Qixing Fish Balls | s2 | 无正确图待来源 |  | S2补入 |
| 730 | Quanzhou Braised Noodle Soup | s1 | 唯一源复制 | s2 | S2补入 |
| 730 | Quanzhou Braised Noodle Soup | s2 | 无正确图待来源 |  | S2补入 |
| 730 | Quanzhou Braised Noodle Soup | s3 | 无正确图待来源 |  | S2补入 |
| 730 | Quanzhou Braised Noodle Soup | s4 | 无正确图待来源 |  |  |
| 730 | Quanzhou Braised Noodle Soup | s5 | 无正确图待来源 |  | S2补入 |
| 731 | Quanzhou Spring Rolls | s1 | 无正确图待来源 |  | S2补入 |
| 731 | Quanzhou Spring Rolls | s2 | 无正确图待来源 |  |  |
| 731 | Quanzhou Spring Rolls | s3 | 无正确图待来源 |  |  |
| 731 | Quanzhou Spring Rolls | s4 | 无正确图待来源 |  | S2补入 |
| 732 | Ququ (Xinjiang Pasta) | s1 | 无正确图待来源 |  |  |
| 732 | Ququ (Xinjiang Pasta) | s2 | 无正确图待来源 |  |  |
| 732 | Ququ (Xinjiang Pasta) | s3 | 无正确图待来源 |  |  |
| 732 | Ququ (Xinjiang Pasta) | s4 | 无正确图待来源 |  |  |
| 732 | Ququ (Xinjiang Pasta) | s5 | 无正确图待来源 |  |  |
| 732 | Ququ (Xinjiang Pasta) | s6 | 无正确图待来源 |  |  |
| 732 | Ququ (Xinjiang Pasta) | s7 | 无正确图待来源 |  |  |
| 733 | Red Bean Double-Layer Steamed Milk | s1 | 无正确图待来源 |  |  |
| 733 | Red Bean Double-Layer Steamed Milk | s3 | 无正确图待来源 |  |  |
| 733 | Red Bean Double-Layer Steamed Milk | s5 | 无正确图待来源 |  | S2补入 |
| 734 | Red Bean Paste Bun | s1 | 无正确图待来源 |  |  |
| 734 | Red Bean Paste Bun | s2 | 无正确图待来源 |  |  |
| 734 | Red Bean Paste Bun | s3 | 无正确图待来源 |  |  |
| 734 | Red Bean Paste Bun | s4 | 无正确图待来源 |  | S2补入 |
| 736 | Red Braised Pork Belly | s1 | 无正确图待来源 |  |  |
| 736 | Red Braised Pork Belly | s2 | 无正确图待来源 |  | S2补入 |
| 737 | Red Date and Longan Congee | s2 | 无正确图待来源 |  |  |
| 737 | Red Date and Longan Congee | s3 | 无正确图待来源 |  |  |
| 737 | Red Date and Longan Congee | s4 | 无正确图待来源 |  |  |
| 737 | Red Date and Longan Congee | s5 | 无正确图待来源 |  |  |
| 739 | Min-Style Eel with Red Fermented Rice | s2 | 无正确图待来源 |  |  |
| 739 | Min-Style Eel with Red Fermented Rice | s3 | 无正确图待来源 |  | S2补入 |
| 739 | Min-Style Eel with Red Fermented Rice | s5 | 无正确图待来源 |  |  |
| 740 | Min-Style Pork with Red Fermented Rice | s1 | 无正确图待来源 |  |  |
| 740 | Min-Style Pork with Red Fermented Rice | s2 | 无正确图待来源 |  | S2补入 |
| 740 | Min-Style Pork with Red Fermented Rice | s3 | 无正确图待来源 |  | S2补入 |
| 740 | Min-Style Pork with Red Fermented Rice | s5 | 无正确图待来源 |  |  |
| 742 | Rice Cooker Braised Rice with Cured Sausage | s1 | 无正确图待来源 |  | S2补入 |
| 742 | Rice Cooker Braised Rice with Cured Sausage | s2 | 无正确图待来源 |  |  |
| 742 | Rice Cooker Braised Rice with Cured Sausage | s3 | 唯一源复制 | s1 | S2补入 |
| 742 | Rice Cooker Braised Rice with Cured Sausage | s4 | 不动 |  |  |
| 742 | Rice Cooker Braised Rice with Cured Sausage | s5 | 无正确图待来源 |  |  |
| 742 | Rice Cooker Braised Rice with Cured Sausage | s6 | 不动 |  |  |
| 744 | Rice Cooker Chicken Leg Rice | s1 | 无正确图待来源 |  |  |
| 744 | Rice Cooker Chicken Leg Rice | s2 | 无正确图待来源 |  |  |
| 744 | Rice Cooker Chicken Leg Rice | s3 | 无正确图待来源 |  |  |
| 744 | Rice Cooker Chicken Leg Rice | s4 | 无正确图待来源 |  |  |
| 744 | Rice Cooker Chicken Leg Rice | s5 | 无正确图待来源 |  |  |
| 744 | Rice Cooker Chicken Leg Rice | s6 | 无正确图待来源 |  |  |
| 745 | Electric Rice Cooker Curry Beef Brisket Rice | s1 | 无正确图待来源 |  |  |
| 745 | Electric Rice Cooker Curry Beef Brisket Rice | s2 | 无正确图待来源 |  | S2补入 |
| 745 | Electric Rice Cooker Curry Beef Brisket Rice | s4 | 唯一源复制 | s5 | S2补入 |
| 745 | Electric Rice Cooker Curry Beef Brisket Rice | s5 | 唯一源复制 | s4 | S2补入 |
| 745 | Electric Rice Cooker Curry Beef Brisket Rice | s6 | 无正确图待来源 |  |  |
| 746 | Rice Cooker Eight-Treasure Rice | s1 | 不动 |  |  |
| 746 | Rice Cooker Eight-Treasure Rice | s2 | 无正确图待来源 |  | S2补入 |
| 746 | Rice Cooker Eight-Treasure Rice | s3 | 无正确图待来源 |  | S2补入 |
| 746 | Rice Cooker Eight-Treasure Rice | s4 | 无正确图待来源 |  |  |
| 746 | Rice Cooker Eight-Treasure Rice | s5 | 无正确图待来源 |  | S2补入 |
| 747 | Rice Cooker Pork Rib Rice | s1 | 不动 |  |  |
| 747 | Rice Cooker Pork Rib Rice | s2 | 唯一源复制 | s5 | S2补入 |
| 747 | Rice Cooker Pork Rib Rice | s3 | 无正确图待来源 |  |  |
| 747 | Rice Cooker Pork Rib Rice | s4 | 无正确图待来源 |  |  |
| 747 | Rice Cooker Pork Rib Rice | s5 | 无正确图待来源 |  | S2补入 |
| 748 | Rice Cooker Tomato Rice | s1 | 无正确图待来源 |  |  |
| 748 | Rice Cooker Tomato Rice | s2 | 无正确图待来源 |  | S2补入 |
| 748 | Rice Cooker Tomato Rice | s3 | 无正确图待来源 |  | S2补入 |
| 748 | Rice Cooker Tomato Rice | s4 | 无正确图待来源 |  |  |
| 748 | Rice Cooker Tomato Rice | s5 | 无正确图待来源 |  |  |
| 748 | Rice Cooker Tomato Rice | s6 | 无正确图待来源 |  |  |
| 750 | Rock Sugar Hunan Lotus Seed | s1 | 无正确图待来源 |  |  |
| 750 | Rock Sugar Hunan Lotus Seed | s2 | 无正确图待来源 |  |  |
| 750 | Rock Sugar Hunan Lotus Seed | s3 | 无正确图待来源 |  |  |
| 750 | Rock Sugar Hunan Lotus Seed | s4 | 无正确图待来源 |  |  |
| 750 | Rock Sugar Hunan Lotus Seed | s5 | 无正确图待来源 |  |  |
| 750 | Rock Sugar Hunan Lotus Seed | s6 | 无正确图待来源 |  |  |
| 751 | Rock Sugar Poached Pear | s1 | 无正确图待来源 |  |  |
| 751 | Rock Sugar Poached Pear | s2 | 无正确图待来源 |  |  |
| 751 | Rock Sugar Poached Pear | s3 | 唯一源复制 | s4 | S2补入 |
| 751 | Rock Sugar Poached Pear | s4 | 唯一源复制 | s3 | S2补入 |
| 752 | Rolled Thin Tofu Skin With Scallions | s2 | 无正确图待来源 |  | S2补入 |
| 752 | Rolled Thin Tofu Skin With Scallions | s3 | 唯一源复制 | s2 | S2补入 |
| 752 | Rolled Thin Tofu Skin With Scallions | s4 | 无正确图待来源 |  |  |
| 753 | Rou Jia Mo (Chinese Hamburger) | s10 | 无正确图待来源 |  |  |
| 753 | Rou Jia Mo (Chinese Hamburger) | s2 | 无正确图待来源 |  | S2补入 |
| 754 | Sago Dessert with Coconut Milk | s2 | 无正确图待来源 |  |  |
| 754 | Sago Dessert with Coconut Milk | s3 | 无正确图待来源 |  |  |
| 754 | Sago Dessert with Coconut Milk | s4 | 无正确图待来源 |  | S2补入 |
| 754 | Sago Dessert with Coconut Milk | s5 | 无正确图待来源 |  |  |
| 754 | Sago Dessert with Coconut Milk | s6 | 无正确图待来源 |  |  |
| 755 | Salmon Congee | s1 | 无正确图待来源 |  |  |
| 755 | Salmon Congee | s2 | 无正确图待来源 |  |  |
| 755 | Salmon Congee | s3 | 无正确图待来源 |  |  |
| 755 | Salmon Congee | s4 | 无正确图待来源 |  | S2补入 |
| 755 | Salmon Congee | s5 | 无正确图待来源 |  | S2补入 |
| 756 | Salt and Pepper Mantis Shrimp | s1 | 无正确图待来源 |  |  |
| 756 | Salt and Pepper Mantis Shrimp | s2 | 无正确图待来源 |  | S2补入 |
| 756 | Salt and Pepper Mantis Shrimp | s4 | 唯一源复制 | s2 | S2补入 |
| 757 | Salt & Pepper Ribs | s2 | 无正确图待来源 |  |  |
| 757 | Salt & Pepper Ribs | s5 | 无正确图待来源 |  |  |
| 758 | Salt and Pepper Sesame Twists | s1 | 无正确图待来源 |  | S2补入 |
| 758 | Salt and Pepper Sesame Twists | s2 | 无正确图待来源 |  |  |
| 758 | Salt and Pepper Sesame Twists | s4 | 无正确图待来源 |  |  |
| 759 | Salt and Pepper Shiitake Mushrooms | s2 | 无正确图待来源 |  |  |
| 759 | Salt and Pepper Shiitake Mushrooms | s5 | 无正确图待来源 |  |  |
| 760 | Salt and Pepper Soft Fish Fritters | s1 | 无正确图待来源 |  |  |
| 760 | Salt and Pepper Soft Fish Fritters | s3 | 无正确图待来源 |  | S2补入 |
| 760 | Salt and Pepper Soft Fish Fritters | s4 | 无正确图待来源 |  |  |
| 760 | Salt and Pepper Soft Fish Fritters | s5 | 无正确图待来源 |  |  |
| 761 | Salt-Baked Chicken | s2 | 无正确图待来源 |  |  |
| 762 | Salted Egg Custard Bun (Liu Sha Bao) | s1 | 无正确图待来源 |  |  |
| 762 | Salted Egg Custard Bun (Liu Sha Bao) | s2 | 无正确图待来源 |  | S2补入 |
| 762 | Salted Egg Custard Bun (Liu Sha Bao) | s3 | 无正确图待来源 |  | S2补入 |
| 763 | Salted Fish and Chicken Fried Rice | s2 | 无正确图待来源 |  | S2补入 |
| 764 | Salty Soy Milk | s1 | 无正确图待来源 |  | S2补入 |
| 764 | Salty Soy Milk | s2 | 无正确图待来源 |  |  |
| 764 | Salty Soy Milk | s3 | 无正确图待来源 |  |  |
| 765 | Sampan Seafood Congee | s1 | 无正确图待来源 |  |  |
| 765 | Sampan Seafood Congee | s3 | 无正确图待来源 |  | S2补入 |
| 765 | Sampan Seafood Congee | s4 | 无正确图待来源 |  | S2补入 |
| 765 | Sampan Seafood Congee | s5 | 无正确图待来源 |  | S2补入 |
| 765 | Sampan Seafood Congee | s6 | 无正确图待来源 |  |  |
| 766 | San Bu Zhan (Non-Sticking Egg Dessert) | s2 | 无正确图待来源 |  | S2补入 |
| 767 | San Ji Di Pork & Liver Soup | s2 | 无正确图待来源 |  |  |
| 767 | San Ji Di Pork & Liver Soup | s3 | 无正确图待来源 |  | S2补入 |
| 767 | San Ji Di Pork & Liver Soup | s5 | 无正确图待来源 |  | S2补入 |
| 768 | Satay Fillet | s2 | 无正确图待来源 |  | S2补入 |
| 768 | Satay Fillet | s3 | 无正确图待来源 |  | S2补入 |
| 768 | Satay Fillet | s4 | 无正确图待来源 |  |  |
| 769 | Satay Noodles | s1 | 无正确图待来源 |  | S2补入 |
| 769 | Satay Noodles | s3 | 无正确图待来源 |  | S2补入 |
| 769 | Satay Noodles | s4 | 无正确图待来源 |  |  |
| 770 | Sautéed Indian Lettuce with Garlic | s2 | 不动 |  |  |
| 770 | Sautéed Indian Lettuce with Garlic | s3 | 无正确图待来源 |  | S2补入 |
| 771 | Savory Nut Oil Porridge | s3 | 无正确图待来源 |  | S2补入 |
| 772 | Savory Water Jiaozi | s1 | 无正确图待来源 |  | S2补入 |
| 772 | Savory Water Jiaozi | s2 | 唯一源复制 | s5 | S2补入 |
| 772 | Savory Water Jiaozi | s4 | 无正确图待来源 |  |  |
| 772 | Savory Water Jiaozi | s5 | 无正确图待来源 |  | S2补入 |
| 773 | Scallion Flower Roll | s1 | 不动 |  |  |
| 773 | Scallion Flower Roll | s2 | 无正确图待来源 |  | S2补入 |
| 773 | Scallion Flower Roll | s3 | 无正确图待来源 |  | S2补入 |
| 773 | Scallion Flower Roll | s4 | 唯一源复制 | s3 | S2补入 |
| 773 | Scallion Flower Roll | s5 | 唯一源复制 | s4 | S2补入 |
| 773 | Scallion Flower Roll | s6 | 唯一源复制 | s5 | S2补入 |
| 774 | Scallion Oil Noodles | s1 | 无正确图待来源 |  | S2补入 |
| 774 | Scallion Oil Noodles | s2 | 无正确图待来源 |  |  |
| 774 | Scallion Oil Noodles | s3 | 唯一源复制 | s4 | S2补入 |
| 774 | Scallion Oil Noodles | s4 | 无正确图待来源 |  | S2补入 |
| 775 | Scallion Pancake | s1 | 不动 |  |  |
| 775 | Scallion Pancake | s2 | 无正确图待来源 |  |  |
| 775 | Scallion Pancake | s3 | 不动 |  |  |
| 775 | Scallion Pancake | s5 | 无正确图待来源 |  | S2补入 |
| 777 | Scrambled Eggs with Sichuan Chili | s1 | 无正确图待来源 |  | S2补入 |
| 777 | Scrambled Eggs with Sichuan Chili | s4 | 无正确图待来源 |  |  |
| 778 | Scrambled Eggs with Onions | s1 | 无正确图待来源 |  |  |
| 778 | Scrambled Eggs with Onions | s2 | 无正确图待来源 |  | S2补入 |
| 778 | Scrambled Eggs with Onions | s4 | 无正确图待来源 |  |  |
| 779 | Seafood Congee | s1 | 无正确图待来源 |  |  |
| 779 | Seafood Congee | s2 | 无正确图待来源 |  | S2补入 |
| 779 | Seafood Congee | s3 | 无正确图待来源 |  |  |
| 779 | Seafood Congee | s4 | 无正确图待来源 |  | S2补入 |
| 779 | Seafood Congee | s5 | 无正确图待来源 |  |  |
| 781 | Seasonal Fruit Platter | s1 | 无正确图待来源 |  | S2补入 |
| 781 | Seasonal Fruit Platter | s2 | 无正确图待来源 |  | S2补入 |
| 781 | Seasonal Fruit Platter | s4 | 无正确图待来源 |  | S2补入 |
| 781 | Seasonal Fruit Platter | s5 | 无正确图待来源 |  |  |
| 782 | Seasoned Kelp Salad | s4 | 无正确图待来源 |  |  |
| 783 | Seasoned Wood Ear Mushrooms | s2 | 无正确图待来源 |  |  |
| 783 | Seasoned Wood Ear Mushrooms | s3 | 无正确图待来源 |  | S2补入 |
| 783 | Seasoned Wood Ear Mushrooms | s4 | 无正确图待来源 |  |  |
| 784 | Seaweed and Egg Drop Soup | s1 | 不动 |  |  |
| 784 | Seaweed and Egg Drop Soup | s2 | 无正确图待来源 |  | S2补入 |
| 784 | Seaweed and Egg Drop Soup | s3 | 无正确图待来源 |  |  |
| 784 | Seaweed and Egg Drop Soup | s4 | 无正确图待来源 |  | S2补入 |
| 785 | Seaweed and Pork Rib Soup | s1 | 无正确图待来源 |  |  |
| 785 | Seaweed and Pork Rib Soup | s3 | 无正确图待来源 |  | S2补入 |
| 786 | Seaweed and Tofu Soup | s1 | 无正确图待来源 |  |  |
| 786 | Seaweed and Tofu Soup | s2 | 无正确图待来源 |  | S2补入 |
| 786 | Seaweed and Tofu Soup | s3 | 无正确图待来源 |  |  |
| 787 | Seaweed Rice Soup | s1 | 无正确图待来源 |  |  |
| 787 | Seaweed Rice Soup | s2 | 无正确图待来源 |  |  |
| 787 | Seaweed Rice Soup | s3 | 无正确图待来源 |  |  |
| 789 | Sesame Paste Tossed Spinach | s1 | 不动 |  |  |
| 789 | Sesame Paste Tossed Spinach | s2 | 唯一源复制 | s4 | S2补入 |
| 789 | Sesame Paste Tossed Spinach | s3 | 无正确图待来源 |  | S2补入 |
| 789 | Sesame Paste Tossed Spinach | s4 | 唯一源复制 | s3 | S2补入 |
| 791 | Sesame Sauce Cold Noodles | s1 | 无正确图待来源 |  |  |
| 791 | Sesame Sauce Cold Noodles | s3 | 无正确图待来源 |  |  |
| 791 | Sesame Sauce Cold Noodles | s4 | 无正确图待来源 |  | S2补入 |
| 791 | Sesame Sauce Cold Noodles | s5 | 唯一源复制 | s4 | S2补入 |
| 794 | Shaanxi Coarse Grain Polenta (Jiao Tuan) | s1 | 不动 |  |  |
| 794 | Shaanxi Coarse Grain Polenta (Jiao Tuan) | s2 | 无正确图待来源 |  |  |
| 794 | Shaanxi Coarse Grain Polenta (Jiao Tuan) | s3 | 无正确图待来源 |  | S2补入 |
| 794 | Shaanxi Coarse Grain Polenta (Jiao Tuan) | s4 | 无正确图待来源 |  |  |
| 795 | Shaanxi Cold Skin Noodles | s6 | 无正确图待来源 |  |  |
| 796 | Shaanxi Hand-Pulled Noodles with Hot Oil | s1 | 不动 |  |  |
| 796 | Shaanxi Hand-Pulled Noodles with Hot Oil | s2 | 唯一源复制 | s3 | S2补入 |
| 796 | Shaanxi Hand-Pulled Noodles with Hot Oil | s3 | 唯一源复制 | s4 | S2补入 |
| 796 | Shaanxi Hand-Pulled Noodles with Hot Oil | s4 | 无正确图待来源 |  | S2补入 |
| 797 | Shaanxi Minced Meat Noodles | s1 | 无正确图待来源 |  |  |
| 797 | Shaanxi Minced Meat Noodles | s2 | 无正确图待来源 |  |  |
| 797 | Shaanxi Minced Meat Noodles | s3 | 无正确图待来源 |  |  |
| 797 | Shaanxi Minced Meat Noodles | s4 | 无正确图待来源 |  | S2补入 |
| 797 | Shaanxi Minced Meat Noodles | s5 | 无正确图待来源 |  | S2补入 |
| 797 | Shaanxi Minced Meat Noodles | s6 | 唯一源复制 | s5 | S2补入 |
| 798 | Shaanxi Spicy Sour Soup Dumplings | s1 | 无正确图待来源 |  | S2补入 |
| 798 | Shaanxi Spicy Sour Soup Dumplings | s2 | 无正确图待来源 |  | S2补入 |
| 798 | Shaanxi Spicy Sour Soup Dumplings | s3 | 无正确图待来源 |  | S2补入 |
| 799 | Shandong Braised Lamb with Scallion Sauce | s1 | 无正确图待来源 |  |  |
| 799 | Shandong Braised Lamb with Scallion Sauce | s2 | 无正确图待来源 |  | S2补入 |
| 799 | Shandong Braised Lamb with Scallion Sauce | s3 | 无正确图待来源 |  |  |
| 799 | Shandong Braised Lamb with Scallion Sauce | s4 | 无正确图待来源 |  | S2补入 |
| 799 | Shandong Braised Lamb with Scallion Sauce | s5 | 无正确图待来源 |  |  |
| 799 | Shandong Braised Lamb with Scallion Sauce | s6 | 无正确图待来源 |  |  |
| 800 | Shandong Braised Pork Belly | s2 | 无正确图待来源 |  | S2补入 |
| 800 | Shandong Braised Pork Belly | s4 | 无正确图待来源 |  |  |
| 800 | Shandong Braised Pork Belly | s5 | 无正确图待来源 |  |  |
| 800 | Shandong Braised Pork Belly | s6 | 无正确图待来源 |  |  |
| 801 | Shandong Braised Pork Tendon with Scallion | s1 | 不动 |  |  |
| 801 | Shandong Braised Pork Tendon with Scallion | s2 | 无正确图待来源 |  | S2补入 |
| 801 | Shandong Braised Pork Tendon with Scallion | s3 | 无正确图待来源 |  |  |
| 801 | Shandong Braised Pork Tendon with Scallion | s4 | 无正确图待来源 |  | S2补入 |
| 801 | Shandong Braised Pork Tendon with Scallion | s5 | 唯一源复制 | s6 | S2补入 |
| 801 | Shandong Braised Pork Tendon with Scallion | s6 | 无正确图待来源 |  | S2补入 |
| 802 | Shandong Braised Sea Cucumber with Scallion | s1 | 不动 |  |  |
| 802 | Shandong Braised Sea Cucumber with Scallion | s2 | 无正确图待来源 |  |  |
| 802 | Shandong Braised Sea Cucumber with Scallion | s3 | 无正确图待来源 |  | S2补入 |
| 802 | Shandong Braised Sea Cucumber with Scallion | s4 | 无正确图待来源 |  | S2补入 |
| 802 | Shandong Braised Sea Cucumber with Scallion | s5 | 不动 |  |  |
| 803 | Shandong-Style Braised Tofu in Tomato Sauce | s2 | 无正确图待来源 |  |  |
| 804 | Shandong-Style Chilled Crown Daisy | s1 | 不动 |  |  |
| 804 | Shandong-Style Chilled Crown Daisy | s2 | 无正确图待来源 |  |  |
| 804 | Shandong-Style Chilled Crown Daisy | s3 | 无正确图待来源 |  | S2补入 |
| 805 | Shandong Crispy Stew Pot | s1 | 无正确图待来源 |  |  |
| 805 | Shandong Crispy Stew Pot | s2 | 无正确图待来源 |  |  |
| 805 | Shandong Crispy Stew Pot | s3 | 不动 |  |  |
| 805 | Shandong Crispy Stew Pot | s5 | 无正确图待来源 |  |  |
| 805 | Shandong Crispy Stew Pot | s6 | 无正确图待来源 |  | S2补入 |
| 805 | Shandong Crispy Stew Pot | s7 | 无正确图待来源 |  |  |
| 806 | Shandong Fermented Fish Slices | s1 | 不动 |  |  |
| 806 | Shandong Fermented Fish Slices | s2 | 无正确图待来源 |  | S2补入 |
| 806 | Shandong Fermented Fish Slices | s3 | 无正确图待来源 |  |  |
| 806 | Shandong Fermented Fish Slices | s4 | 无正确图待来源 |  |  |
| 806 | Shandong Fermented Fish Slices | s5 | 无正确图待来源 |  | S2补入 |
| 806 | Shandong Fermented Fish Slices | s6 | 无正确图待来源 |  | S2补入 |
| 807 | Shandong Milky Broth with Cattail Shoots | s1 | 无正确图待来源 |  |  |
| 807 | Shandong Milky Broth with Cattail Shoots | s2 | 无正确图待来源 |  |  |
| 807 | Shandong Milky Broth with Cattail Shoots | s3 | 无正确图待来源 |  |  |
| 807 | Shandong Milky Broth with Cattail Shoots | s4 | 无正确图待来源 |  |  |
| 807 | Shandong Milky Broth with Cattail Shoots | s6 | 无正确图待来源 |  |  |
| 808 | Shandong Diced Pork in Fermented Bean Sauce | s1 | 无正确图待来源 |  |  |
| 808 | Shandong Diced Pork in Fermented Bean Sauce | s2 | 无正确图待来源 |  | S2补入 |
| 808 | Shandong Diced Pork in Fermented Bean Sauce | s3 | 唯一源复制 | s2 | S2补入 |
| 809 | Shandong-Style Stir-Fried Cauliflower with Tomato | s1 | 无正确图待来源 |  |  |
| 809 | Shandong-Style Stir-Fried Cauliflower with Tomato | s2 | 无正确图待来源 |  |  |
| 810 | Shandong Style Scallion Pancake | s1 | 无正确图待来源 |  |  |
| 810 | Shandong Style Scallion Pancake | s2 | 无正确图待来源 |  |  |
| 810 | Shandong Style Scallion Pancake | s3 | 无正确图待来源 |  |  |
| 810 | Shandong Style Scallion Pancake | s5 | 无正确图待来源 |  |  |
| 811 | Shandong Sweet and Sour Carp | s2 | 无正确图待来源 |  | S2补入 |
| 811 | Shandong Sweet and Sour Carp | s3 | 无正确图待来源 |  |  |
| 811 | Shandong Sweet and Sour Carp | s4 | 无正确图待来源 |  |  |
| 811 | Shandong Sweet and Sour Carp | s5 | 无正确图待来源 |  |  |
| 812 | Shandong-Style Tomato Egg Drop Soup | s1 | 不动 |  |  |
| 812 | Shandong-Style Tomato Egg Drop Soup | s3 | 无正确图待来源 |  | S2补入 |
| 812 | Shandong-Style Tomato Egg Drop Soup | s4 | 无正确图待来源 |  |  |
| 813 | Shandong-Style Vinegar-Glazed Cabbage | s1 | 无正确图待来源 |  |  |
| 813 | Shandong-Style Vinegar-Glazed Cabbage | s3 | 无正确图待来源 |  |  |
| 814 | Shandong-Style Vinegar-Glazed Bean Sprouts | s1 | 无正确图待来源 |  | S2补入 |
| 814 | Shandong-Style Vinegar-Glazed Bean Sprouts | s2 | 唯一源复制 | s1 | S2补入 |
| 816 | Shanghai Braised Pork Belly | s1 | 无正确图待来源 |  |  |
| 816 | Shanghai Braised Pork Belly | s2 | 无正确图待来源 |  | S2补入 |
| 816 | Shanghai Braised Pork Belly | s3 | 无正确图待来源 |  | S2补入 |
| 816 | Shanghai Braised Pork Belly | s5 | 无正确图待来源 |  | S2补入 |
| 816 | Shanghai Braised Pork Belly | s6 | 无正确图待来源 |  |  |
| 816 | Shanghai Braised Pork Belly | s7 | 无正确图待来源 |  |  |
| 817 | Shanghai Style Braised Pork Intestines | s1 | 无正确图待来源 |  |  |
| 817 | Shanghai Style Braised Pork Intestines | s2 | 无正确图待来源 |  |  |
| 817 | Shanghai Style Braised Pork Intestines | s3 | 无正确图待来源 |  |  |
| 817 | Shanghai Style Braised Pork Intestines | s4 | 无正确图待来源 |  |  |
| 817 | Shanghai Style Braised Pork Intestines | s5 | 无正确图待来源 |  |  |
| 817 | Shanghai Style Braised Pork Intestines | s6 | 无正确图待来源 |  |  |
| 817 | Shanghai Style Braised Pork Intestines | s7 | 无正确图待来源 |  |  |
| 818 | Shanghai Braised Pork with Tofu Knots | s2 | 无正确图待来源 |  |  |
| 818 | Shanghai Braised Pork with Tofu Knots | s3 | 无正确图待来源 |  | S2补入 |
| 819 | Shanghai Cold Noodles | s2 | 无正确图待来源 |  |  |
| 819 | Shanghai Cold Noodles | s3 | 无正确图待来源 |  |  |
| 819 | Shanghai Cold Noodles | s4 | 无正确图待来源 |  |  |
| 819 | Shanghai Cold Noodles | s5 | 无正确图待来源 |  |  |
| 819 | Shanghai Cold Noodles | s6 | 无正确图待来源 |  |  |
| 820 | Shanghai Crispy Fried Noodles | s2 | 无正确图待来源 |  |  |
| 820 | Shanghai Crispy Fried Noodles | s3 | 无正确图待来源 |  | S2补入 |
| 820 | Shanghai Crispy Fried Noodles | s5 | 无正确图待来源 |  |  |
| 820 | Shanghai Crispy Fried Noodles | s6 | 无正确图待来源 |  |  |
| 821 | Shanghai-Style Crucian Carp with Shredded Radish Soup | s1 | 不动 |  |  |
| 821 | Shanghai-Style Crucian Carp with Shredded Radish Soup | s2 | 唯一源复制 | s3 | S2补入 |
| 821 | Shanghai-Style Crucian Carp with Shredded Radish Soup | s3 | 无正确图待来源 |  | S2补入 |
| 821 | Shanghai-Style Crucian Carp with Shredded Radish Soup | s4 | 无正确图待来源 |  | S2补入 |
| 822 | Shanghai Fermented Pork Stew | s1 | 无正确图待来源 |  |  |
| 822 | Shanghai Fermented Pork Stew | s2 | 无正确图待来源 |  |  |
| 822 | Shanghai Fermented Pork Stew | s3 | 无正确图待来源 |  |  |
| 822 | Shanghai Fermented Pork Stew | s4 | 无正确图待来源 |  |  |
| 822 | Shanghai Fermented Pork Stew | s5 | 无正确图待来源 |  |  |
| 823 | Shanghai Hundred Birds to the Phoenix (Chicken Terrine) | s1 | 无正确图待来源 |  |  |
| 823 | Shanghai Hundred Birds to the Phoenix (Chicken Terrine) | s2 | 无正确图待来源 |  |  |
| 823 | Shanghai Hundred Birds to the Phoenix (Chicken Terrine) | s3 | 无正确图待来源 |  |  |
| 823 | Shanghai Hundred Birds to the Phoenix (Chicken Terrine) | s4 | 无正确图待来源 |  |  |
| 823 | Shanghai Hundred Birds to the Phoenix (Chicken Terrine) | s5 | 无正确图待来源 |  |  |
| 824 | Shanghai Meat Mooncake | s1 | 唯一源复制 | s3 | S2补入 |
| 824 | Shanghai Meat Mooncake | s2 | 无正确图待来源 |  | S2补入 |
| 824 | Shanghai Meat Mooncake | s3 | 无正确图待来源 |  | S2补入 |
| 824 | Shanghai Meat Mooncake | s5 | 无正确图待来源 |  |  |
| 824 | Shanghai Meat Mooncake | s6 | 无正确图待来源 |  | S2补入 |
| 824 | Shanghai Meat Mooncake | s7 | 无正确图待来源 |  |  |
| 825 | Shanghai-Style Poached Mutton | s1 | 无正确图待来源 |  |  |
| 825 | Shanghai-Style Poached Mutton | s2 | 无正确图待来源 |  |  |
| 825 | Shanghai-Style Poached Mutton | s3 | 无正确图待来源 |  |  |
| 825 | Shanghai-Style Poached Mutton | s4 | 无正确图待来源 |  | S2补入 |
| 825 | Shanghai-Style Poached Mutton | s5 | 无正确图待来源 |  | S2补入 |
| 825 | Shanghai-Style Poached Mutton | s6 | 无正确图待来源 |  |  |
| 826 | Shanghai Pork Intestines with Clover Sprouts | s1 | 无正确图待来源 |  |  |
| 826 | Shanghai Pork Intestines with Clover Sprouts | s2 | 无正确图待来源 |  | S2补入 |
| 826 | Shanghai Pork Intestines with Clover Sprouts | s3 | 无正确图待来源 |  | S2补入 |
| 826 | Shanghai Pork Intestines with Clover Sprouts | s5 | 无正确图待来源 |  |  |
| 826 | Shanghai Pork Intestines with Clover Sprouts | s6 | 无正确图待来源 |  | S2补入 |
| 827 | Shanghai Potstickers | s1 | 唯一源复制 | s4 | S2补入 |
| 827 | Shanghai Potstickers | s2 | 无正确图待来源 |  |  |
| 827 | Shanghai Potstickers | s3 | 唯一源复制 | s5 | S2补入 |
| 827 | Shanghai Potstickers | s4 | 无正确图待来源 |  | S2补入 |
| 827 | Shanghai Potstickers | s5 | 无正确图待来源 |  | S2补入 |
| 828 | Shanghai Scallion Oil Noodles | s1 | 无正确图待来源 |  |  |
| 828 | Shanghai Scallion Oil Noodles | s3 | 无正确图待来源 |  |  |
| 828 | Shanghai Scallion Oil Noodles | s4 | 不动 |  |  |
| 828 | Shanghai Scallion Oil Noodles | s5 | 无正确图待来源 |  |  |
| 829 | Shanghai Smoked Fish | s4 | 无正确图待来源 |  | S2补入 |
| 829 | Shanghai Smoked Fish | s6 | 无正确图待来源 |  | S2补入 |
| 830 | Shanghai Soup Noodles | s1 | 无正确图待来源 |  |  |
| 830 | Shanghai Soup Noodles | s2 | 无正确图待来源 |  |  |
| 830 | Shanghai Soup Noodles | s3 | 无正确图待来源 |  |  |
| 830 | Shanghai Soup Noodles | s4 | 无正确图待来源 |  |  |
| 831 | Shanghai Soy Sauce Duck | s1 | 不动 |  |  |
| 831 | Shanghai Soy Sauce Duck | s2 | 唯一源复制 | s3 | S2补入 |
| 831 | Shanghai Soy Sauce Duck | s3 | 唯一源复制 | s2 | S2补入 |
| 831 | Shanghai Soy Sauce Duck | s4 | 唯一源复制 | s5 | S2补入 |
| 831 | Shanghai Soy Sauce Duck | s5 | 无正确图待来源 |  | S2补入 |
| 831 | Shanghai Soy Sauce Duck | s7 | 无正确图待来源 |  |  |
| 832 | Shanghai Spicy Minced Pork Noodles | s1 | 无正确图待来源 |  |  |
| 832 | Shanghai Spicy Minced Pork Noodles | s2 | 无正确图待来源 |  |  |
| 832 | Shanghai Spicy Minced Pork Noodles | s3 | 无正确图待来源 |  | S2补入 |
| 832 | Shanghai Spicy Minced Pork Noodles | s4 | 无正确图待来源 |  | S2补入 |
| 832 | Shanghai Spicy Minced Pork Noodles | s6 | 无正确图待来源 |  | S2补入 |
| 832 | Shanghai Spicy Minced Pork Noodles | s7 | 无正确图待来源 |  |  |
| 833 | Shanghai-Style Stuffed Eight-Treasure Duck | s1 | 不动 |  |  |
| 833 | Shanghai-Style Stuffed Eight-Treasure Duck | s2 | 无正确图待来源 |  |  |
| 833 | Shanghai-Style Stuffed Eight-Treasure Duck | s3 | 无正确图待来源 |  |  |
| 833 | Shanghai-Style Stuffed Eight-Treasure Duck | s4 | 不动 |  |  |
| 833 | Shanghai-Style Stuffed Eight-Treasure Duck | s5 | 唯一源复制 | s8 | S2补入 |
| 833 | Shanghai-Style Stuffed Eight-Treasure Duck | s6 | 无正确图待来源 |  |  |
| 833 | Shanghai-Style Stuffed Eight-Treasure Duck | s7 | 无正确图待来源 |  | S2补入 |
| 833 | Shanghai-Style Stuffed Eight-Treasure Duck | s8 | 无正确图待来源 |  | S2补入 |
| 834 | Shanghai-Style Pork Chop Noodles | s2 | 无正确图待来源 |  | S2补入 |
| 835 | Shanghai Sweet and Sour Pork Ribs | s2 | 无正确图待来源 |  |  |
| 835 | Shanghai Sweet and Sour Pork Ribs | s3 | 无正确图待来源 |  |  |
| 835 | Shanghai Sweet and Sour Pork Ribs | s4 | 无正确图待来源 |  |  |
| 835 | Shanghai Sweet and Sour Pork Ribs | s6 | 无正确图待来源 |  | S2补入 |
| 836 | Shanghai Vegetable Rice | s1 | 不动 |  |  |
| 836 | Shanghai Vegetable Rice | s2 | 无正确图待来源 |  |  |
| 836 | Shanghai Vegetable Rice | s3 | 无正确图待来源 |  |  |
| 836 | Shanghai Vegetable Rice | s4 | 无正确图待来源 |  |  |
| 836 | Shanghai Vegetable Rice | s5 | 不动 |  |  |
| 836 | Shanghai Vegetable Rice | s6 | 无正确图待来源 |  | S2补入 |
| 837 | Shanghai Xiaolongbao | s1 | 无正确图待来源 |  |  |
| 837 | Shanghai Xiaolongbao | s2 | 不动 |  |  |
| 837 | Shanghai Xiaolongbao | s3 | 不动 |  |  |
| 837 | Shanghai Xiaolongbao | s4 | 无正确图待来源 |  | S2补入 |
| 837 | Shanghai Xiaolongbao | s5 | 无正确图待来源 |  |  |
| 838 | Shanghai Yellow Croaker Noodles | s1 | 不动 |  |  |
| 838 | Shanghai Yellow Croaker Noodles | s2 | 无正确图待来源 |  |  |
| 838 | Shanghai Yellow Croaker Noodles | s3 | 无正确图待来源 |  |  |
| 838 | Shanghai Yellow Croaker Noodles | s4 | 无正确图待来源 |  |  |
| 838 | Shanghai Yellow Croaker Noodles | s5 | 唯一源复制 | s6 | S2补入 |
| 838 | Shanghai Yellow Croaker Noodles | s6 | 无正确图待来源 |  | S2补入 |
| 840 | Shanghang Stir-Fried Preserved Radish | s1 | 无正确图待来源 |  |  |
| 840 | Shanghang Stir-Fried Preserved Radish | s2 | 无正确图待来源 |  |  |
| 840 | Shanghang Stir-Fried Preserved Radish | s3 | 无正确图待来源 |  |  |
| 841 | Shaoxing Three Fresh Delicacies | s1 | 无正确图待来源 |  |  |
| 841 | Shaoxing Three Fresh Delicacies | s2 | 无正确图待来源 |  | S2补入 |
| 841 | Shaoxing Three Fresh Delicacies | s3 | 无正确图待来源 |  |  |
| 841 | Shaoxing Three Fresh Delicacies | s4 | 无正确图待来源 |  | S2补入 |
| 842 | Shaoxing Wine Poached Chicken | s1 | 无正确图待来源 |  |  |
| 842 | Shaoxing Wine Poached Chicken | s2 | 无正确图待来源 |  | S2补入 |
| 842 | Shaoxing Wine Poached Chicken | s3 | 无正确图待来源 |  | S2补入 |
| 842 | Shaoxing Wine Poached Chicken | s4 | 唯一源复制 | s3 | S2补入 |
| 842 | Shaoxing Wine Poached Chicken | s5 | 无正确图待来源 |  | S2补入 |
| 842 | Shaoxing Wine Poached Chicken | s6 | 无正确图待来源 |  |  |
| 843 | Sheng Jian Bao | s3 | 无正确图待来源 |  |  |
| 845 | Shiitake & Egg Custard with No Yolk | s1 | 无正确图待来源 |  |  |
| 845 | Shiitake & Egg Custard with No Yolk | s2 | 无正确图待来源 |  |  |
| 845 | Shiitake & Egg Custard with No Yolk | s3 | 无正确图待来源 |  |  |
| 845 | Shiitake & Egg Custard with No Yolk | s4 | 无正确图待来源 |  |  |
| 846 | Shouzhua Pancake | s1 | 无正确图待来源 |  |  |
| 846 | Shouzhua Pancake | s2 | 无正确图待来源 |  |  |
| 847 | Shredded Pork With Green Pepper | s1 | 不动 |  |  |
| 847 | Shredded Pork With Green Pepper | s2 | 无正确图待来源 |  |  |
| 847 | Shredded Pork With Green Pepper | s3 | 无正确图待来源 |  | S2补入 |
| 849 | Shredded Potato With Green Pepper | s1 | 无正确图待来源 |  |  |
| 849 | Shredded Potato With Green Pepper | s2 | 不动 |  |  |
| 849 | Shredded Potato With Green Pepper | s4 | 无正确图待来源 |  | S2补入 |
| 849 | Shredded Potato With Green Pepper | s5 | 无正确图待来源 |  |  |
| 850 | Shredded Potato Wraps | s2 | 无正确图待来源 |  | S2补入 |
| 851 | Shrimp and Crab Roe Soup Dumplings | s1 | 无正确图待来源 |  |  |
| 851 | Shrimp and Crab Roe Soup Dumplings | s2 | 无正确图待来源 |  | S2补入 |
| 851 | Shrimp and Crab Roe Soup Dumplings | s5 | 无正确图待来源 |  |  |
| 853 | Shrimp Paste | s1 | 不动 |  |  |
| 853 | Shrimp Paste | s2 | 无正确图待来源 |  | S2补入 |
| 853 | Shrimp Paste | s4 | 无正确图待来源 |  |  |
| 854 | Shrimp & Roe Tofu | s1 | 无正确图待来源 |  |  |
| 854 | Shrimp & Roe Tofu | s2 | 无正确图待来源 |  |  |
| 854 | Shrimp & Roe Tofu | s3 | 无正确图待来源 |  |  |
| 855 | Shrimp Roe with Wild Rice Stem | s1 | 无正确图待来源 |  |  |
| 855 | Shrimp Roe with Wild Rice Stem | s2 | 无正确图待来源 |  |  |
| 855 | Shrimp Roe with Wild Rice Stem | s3 | 无正确图待来源 |  |  |
| 855 | Shrimp Roe with Wild Rice Stem | s4 | 无正确图待来源 |  |  |
| 856 | Shrimp Siu Mai | s1 | 无正确图待来源 |  |  |
| 856 | Shrimp Siu Mai | s2 | 无正确图待来源 |  |  |
| 856 | Shrimp Siu Mai | s3 | 无正确图待来源 |  | S2补入 |
| 858 | Sichuan Agastache Crucian Carp | s1 | 无正确图待来源 |  |  |
| 859 | Sichuan Boiled Beef in Chili Oil | s1 | 无正确图待来源 |  |  |
| 859 | Sichuan Boiled Beef in Chili Oil | s2 | 不动 |  |  |
| 859 | Sichuan Boiled Beef in Chili Oil | s4 | 无正确图待来源 |  |  |
| 860 | Sichuan Boiled Pork Kidneys | s1 | 无正确图待来源 |  |  |
| 860 | Sichuan Boiled Pork Kidneys | s2 | 无正确图待来源 |  | S2补入 |
| 860 | Sichuan Boiled Pork Kidneys | s4 | 无正确图待来源 |  |  |
| 860 | Sichuan Boiled Pork Kidneys | s6 | 无正确图待来源 |  |  |
| 861 | Sichuan Boiled Pork Slices | s2 | 无正确图待来源 |  | S2补入 |
| 861 | Sichuan Boiled Pork Slices | s3 | 唯一源复制 | s2 | S2补入 |
| 862 | Sichuan Broad Bean Paste Fish | s1 | 不动 |  |  |
| 862 | Sichuan Broad Bean Paste Fish | s2 | 无正确图待来源 |  |  |
| 862 | Sichuan Broad Bean Paste Fish | s3 | 唯一源复制 | s4 | S2补入 |
| 862 | Sichuan Broad Bean Paste Fish | s4 | 无正确图待来源 |  | S2补入 |
| 862 | Sichuan Broad Bean Paste Fish | s5 | 无正确图待来源 |  |  |
| 863 | Sichuan Chili-Shredded Napa Cabbage | s1 | 无正确图待来源 |  |  |
| 863 | Sichuan Chili-Shredded Napa Cabbage | s5 | 无正确图待来源 |  |  |
| 864 | Sichuan Chili-Shredded Potato Slices | s2 | 无正确图待来源 |  |  |
| 864 | Sichuan Chili-Shredded Potato Slices | s3 | 无正确图待来源 |  |  |
| 864 | Sichuan Chili-Shredded Potato Slices | s4 | 无正确图待来源 |  |  |
| 864 | Sichuan Chili-Shredded Potato Slices | s5 | 无正确图待来源 |  |  |
| 865 | Sichuan Chili-Shredded Taro | s2 | 无正确图待来源 |  | S2补入 |
| 865 | Sichuan Chili-Shredded Taro | s3 | 无正确图待来源 |  | S2补入 |
| 865 | Sichuan Chili-Shredded Taro | s4 | 无正确图待来源 |  | S2补入 |
| 866 | Sichuan Cold Noodles | s1 | 无正确图待来源 |  |  |
| 866 | Sichuan Cold Noodles | s2 | 无正确图待来源 |  |  |
| 866 | Sichuan Cold Noodles | s3 | 无正确图待来源 |  |  |
| 866 | Sichuan Cold Noodles | s4 | 无正确图待来源 |  |  |
| 866 | Sichuan Cold Noodles | s5 | 无正确图待来源 |  |  |
| 866 | Sichuan Cold Noodles | s6 | 无正确图待来源 |  |  |
| 867 | Sichuan-Style Cold Pork Ears | s1 | 无正确图待来源 |  | S2补入 |
| 867 | Sichuan-Style Cold Pork Ears | s2 | 无正确图待来源 |  |  |
| 867 | Sichuan-Style Cold Pork Ears | s3 | 无正确图待来源 |  |  |
| 867 | Sichuan-Style Cold Pork Ears | s4 | 无正确图待来源 |  |  |
| 868 | Sichuan-Style Cold Pork Kidney | s2 | 唯一源复制 | s3 | S2补入 |
| 868 | Sichuan-Style Cold Pork Kidney | s3 | 无正确图待来源 |  | S2补入 |
| 868 | Sichuan-Style Cold Pork Kidney | s4 | 无正确图待来源 |  |  |
| 869 | Sichuan Couples' Sliced Beef and Ox Offal | s2 | 无正确图待来源 |  | S2补入 |
| 869 | Sichuan Couples' Sliced Beef and Ox Offal | s4 | 无正确图待来源 |  | S2补入 |
| 869 | Sichuan Couples' Sliced Beef and Ox Offal | s5 | 无正确图待来源 |  |  |
| 869 | Sichuan Couples' Sliced Beef and Ox Offal | s6 | 无正确图待来源 |  |  |
| 870 | Sichuan Garlic Pork Rolls | s1 | 无正确图待来源 |  | S2补入 |
| 870 | Sichuan Garlic Pork Rolls | s3 | 无正确图待来源 |  |  |
| 871 | Sichuan Mapo Tofu | s1 | 无正确图待来源 |  | S2补入 |
| 872 | Sichuan-Style Minced Pork Eggplant | s1 | 无正确图待来源 |  |  |
| 872 | Sichuan-Style Minced Pork Eggplant | s2 | 唯一源复制 | s6 | S2补入 |
| 872 | Sichuan-Style Minced Pork Eggplant | s3 | 无正确图待来源 |  | S2补入 |
| 872 | Sichuan-Style Minced Pork Eggplant | s4 | 无正确图待来源 |  | S2补入 |
| 872 | Sichuan-Style Minced Pork Eggplant | s5 | 无正确图待来源 |  | S2补入 |
| 872 | Sichuan-Style Minced Pork Eggplant | s6 | 唯一源复制 | s5 | S2补入 |
| 873 | Sichuan Minced Pork with Glass Noodles | s1 | 无正确图待来源 |  |  |
| 873 | Sichuan Minced Pork with Glass Noodles | s2 | 无正确图待来源 |  |  |
| 875 | Sichuan Pepper Chicken | s1 | 不动 |  |  |
| 875 | Sichuan Pepper Chicken | s2 | 无正确图待来源 |  |  |
| 875 | Sichuan Pepper Chicken | s3 | 不动 |  |  |
| 875 | Sichuan Pepper Chicken | s5 | 不动 |  |  |
| 876 | Sichuan Pepper Chicken | s2 | 无正确图待来源 |  |  |
| 876 | Sichuan Pepper Chicken | s4 | 无正确图待来源 |  | S2补入 |
| 877 | Sichuan Pickled Vegetables | s1 | 无正确图待来源 |  |  |
| 877 | Sichuan Pickled Vegetables | s2 | 无正确图待来源 |  |  |
| 877 | Sichuan Pickled Vegetables | s3 | 无正确图待来源 |  |  |
| 877 | Sichuan Pickled Vegetables | s4 | 无正确图待来源 |  |  |
| 877 | Sichuan Pickled Vegetables | s6 | 无正确图待来源 |  |  |
| 879 | Sichuan Skewers Hot Pot (Chuan Chuan Xiang) | s2 | 无正确图待来源 |  | S2补入 |
| 880 | Sichuan Sliced Pork with Garlic Sauce | s2 | 无正确图待来源 |  | S2补入 |
| 880 | Sichuan Sliced Pork with Garlic Sauce | s3 | 无正确图待来源 |  |  |
| 880 | Sichuan Sliced Pork with Garlic Sauce | s4 | 唯一源复制 | s2 | S2补入 |
| 880 | Sichuan Sliced Pork with Garlic Sauce | s5 | 无正确图待来源 |  |  |
| 882 | Sichuan-Style Sour and Spicy Lotus Root Cubes | s1 | 无正确图待来源 |  |  |
| 882 | Sichuan-Style Sour and Spicy Lotus Root Cubes | s2 | 无正确图待来源 |  | S2补入 |
| 883 | Sichuan Spiced Pork Intestines | s1 | 无正确图待来源 |  |  |
| 883 | Sichuan Spiced Pork Intestines | s3 | 无正确图待来源 |  | S2补入 |
| 884 | Sichuan Spicy Dry Pot | s1 | 唯一源复制 | s3 | S2补入 |
| 884 | Sichuan Spicy Dry Pot | s3 | 唯一源复制 | s4 | S2补入 |
| 884 | Sichuan Spicy Dry Pot | s4 | 无正确图待来源 |  | S2补入 |
| 885 | Sichuan Spicy Numb Jelly Noodles | s1 | 无正确图待来源 |  |  |
| 885 | Sichuan Spicy Numb Jelly Noodles | s2 | 无正确图待来源 |  |  |
| 885 | Sichuan Spicy Numb Jelly Noodles | s3 | 无正确图待来源 |  | S2补入 |
| 885 | Sichuan Spicy Numb Jelly Noodles | s4 | 无正确图待来源 |  |  |
| 886 | Sichuan Spicy Sweet Potato Noodles | s1 | 无正确图待来源 |  | S2补入 |
| 886 | Sichuan Spicy Sweet Potato Noodles | s2 | 无正确图待来源 |  | S2补入 |
| 886 | Sichuan Spicy Sweet Potato Noodles | s3 | 无正确图待来源 |  |  |
| 886 | Sichuan Spicy Sweet Potato Noodles | s4 | 无正确图待来源 |  | S2补入 |
| 886 | Sichuan Spicy Sweet Potato Noodles | s6 | 无正确图待来源 |  |  |
| 887 | Sichuan Steamed Pork Belly | s4 | 无正确图待来源 |  |  |
| 887 | Sichuan Steamed Pork Belly | s5 | 不动 |  |  |
| 887 | Sichuan Steamed Pork Belly | s6 | 无正确图待来源 |  |  |
| 887 | Sichuan Steamed Pork Belly | s7 | 无正确图待来源 |  |  |
| 888 | Sichuan-Style Cold Tossed Chicken | s1 | 无正确图待来源 |  |  |
| 888 | Sichuan-Style Cold Tossed Chicken | s2 | 无正确图待来源 |  |  |
| 888 | Sichuan-Style Cold Tossed Chicken | s3 | 无正确图待来源 |  |  |
| 888 | Sichuan-Style Cold Tossed Chicken | s4 | 无正确图待来源 |  |  |
| 888 | Sichuan-Style Cold Tossed Chicken | s5 | 无正确图待来源 |  |  |
| 888 | Sichuan-Style Cold Tossed Chicken | s6 | 无正确图待来源 |  |  |
| 889 | Sichuan Vine Pepper Fish | s1 | 无正确图待来源 |  |  |
| 889 | Sichuan Vine Pepper Fish | s2 | 无正确图待来源 |  | S2补入 |
| 889 | Sichuan Vine Pepper Fish | s3 | 无正确图待来源 |  |  |
| 889 | Sichuan Vine Pepper Fish | s4 | 无正确图待来源 |  | S2补入 |
| 889 | Sichuan Vine Pepper Fish | s7 | 无正确图待来源 |  |  |
| 890 | Sichuan Water-Boiled Fish | s2 | 不动 |  |  |
| 890 | Sichuan Water-Boiled Fish | s4 | 不动 |  |  |
| 890 | Sichuan Water-Boiled Fish | s7 | 不动 |  |  |
| 891 | Sichuan White Oil Sliced Liver | s1 | 无正确图待来源 |  |  |
| 891 | Sichuan White Oil Sliced Liver | s2 | 无正确图待来源 |  |  |
| 891 | Sichuan White Oil Sliced Liver | s3 | 无正确图待来源 |  |  |
| 892 | Signature Garlic Shrimp | s1 | 无正确图待来源 |  |  |
| 892 | Signature Garlic Shrimp | s2 | 无正确图待来源 |  |  |
| 892 | Signature Garlic Shrimp | s3 | 无正确图待来源 |  |  |
| 892 | Signature Garlic Shrimp | s4 | 无正确图待来源 |  |  |
| 892 | Signature Garlic Shrimp | s5 | 无正确图待来源 |  |  |
| 892 | Signature Garlic Shrimp | s6 | 无正确图待来源 |  |  |
| 893 | Signature Spicy Crab | s1 | 不动 |  |  |
| 893 | Signature Spicy Crab | s2 | 无正确图待来源 |  |  |
| 893 | Signature Spicy Crab | s3 | 无正确图待来源 |  | S2补入 |
| 893 | Signature Spicy Crab | s5 | 无正确图待来源 |  | S2补入 |
| 893 | Signature Spicy Crab | s7 | 无正确图待来源 |  |  |
| 894 | Signature Spicy Crayfish | s1 | 无正确图待来源 |  |  |
| 894 | Signature Spicy Crayfish | s2 | 无正确图待来源 |  |  |
| 894 | Signature Spicy Crayfish | s5 | 不动 |  |  |
| 895 | Silken Tofu with Scallions | s1 | 无正确图待来源 |  |  |
| 895 | Silken Tofu with Scallions | s2 | 无正确图待来源 |  |  |
| 897 | Siu Mai Bao | s1 | 无正确图待来源 |  |  |
| 897 | Siu Mai Bao | s2 | 无正确图待来源 |  |  |
| 897 | Siu Mai Bao | s3 | 无正确图待来源 |  |  |
| 897 | Siu Mai Bao | s4 | 无正确图待来源 |  |  |
| 897 | Siu Mai Bao | s5 | 无正确图待来源 |  |  |
| 898 | Sizzling Double Crisp | s1 | 无正确图待来源 |  |  |
| 898 | Sizzling Double Crisp | s2 | 无正确图待来源 |  |  |
| 898 | Sizzling Double Crisp | s3 | 无正确图待来源 |  |  |
| 898 | Sizzling Double Crisp | s4 | 无正确图待来源 |  |  |
| 898 | Sizzling Double Crisp | s5 | 无正确图待来源 |  | S2补入 |
| 898 | Sizzling Double Crisp | s6 | 无正确图待来源 |  |  |
| 898 | Sizzling Double Crisp | s7 | 不动 |  |  |
| 899 | Sizzling Eel Paste | s2 | 无正确图待来源 |  |  |
| 899 | Sizzling Eel Paste | s3 | 无正确图待来源 |  |  |
| 899 | Sizzling Eel Paste | s4 | 无正确图待来源 |  |  |
| 899 | Sizzling Eel Paste | s5 | 无正确图待来源 |  |  |
| 899 | Sizzling Eel Paste | s6 | 无正确图待来源 |  |  |
| 900 | Sizzling Plate Noodles | s1 | 无正确图待来源 |  |  |
| 900 | Sizzling Plate Noodles | s2 | 无正确图待来源 |  |  |
| 901 | Sizzling Pork Kidney | s3 | 唯一源复制 | s6 | S2补入 |
| 901 | Sizzling Pork Kidney | s4 | 无正确图待来源 |  | S2补入 |
| 901 | Sizzling Pork Kidney | s5 | 不动 |  |  |
| 901 | Sizzling Pork Kidney | s6 | 无正确图待来源 |  | S2补入 |
| 902 | Sizzling Pork Kidneys | s1 | 不动 |  |  |
| 902 | Sizzling Pork Kidneys | s2 | 不动 |  |  |
| 902 | Sizzling Pork Kidneys | s3 | 无正确图待来源 |  | S2补入 |
| 902 | Sizzling Pork Kidneys | s4 | 无正确图待来源 |  | S2补入 |
| 902 | Sizzling Pork Kidneys | s5 | 唯一源复制 | s3 | S2补入 |
| 903 | Sizzling Shrimp | s1 | 不动 |  |  |
| 903 | Sizzling Shrimp | s2 | 唯一源复制 | s4 | S2补入 |
| 903 | Sizzling Shrimp | s3 | 唯一源复制 | s2 | S2补入 |
| 903 | Sizzling Shrimp | s4 | 唯一源复制 | s3 | S2补入 |
| 904 | Sizzling Shrimp With Vermicelli Casserole | s1 | 无正确图待来源 |  | S2补入 |
| 904 | Sizzling Shrimp With Vermicelli Casserole | s2 | 无正确图待来源 |  |  |
| 904 | Sizzling Shrimp With Vermicelli Casserole | s3 | 唯一源复制 | s1 | S2补入 |
| 904 | Sizzling Shrimp With Vermicelli Casserole | s4 | 唯一源复制 | s3 | S2补入 |
| 905 | Sliced Kidney in Yuxiang Sauce | s1 | 无正确图待来源 |  |  |
| 905 | Sliced Kidney in Yuxiang Sauce | s2 | 无正确图待来源 |  | S2补入 |
| 905 | Sliced Kidney in Yuxiang Sauce | s3 | 不动 |  |  |
| 908 | Smoked Tofu with Chinese Kalimeris | s1 | 不动 |  |  |
| 908 | Smoked Tofu with Chinese Kalimeris | s2 | 无正确图待来源 |  | S2补入 |
| 909 | Smooth Egg Beef Congee | s1 | 无正确图待来源 |  |  |
| 909 | Smooth Egg Beef Congee | s2 | 不动 |  |  |
| 909 | Smooth Egg Beef Congee | s3 | 无正确图待来源 |  |  |
| 909 | Smooth Egg Beef Congee | s4 | 无正确图待来源 |  |  |
| 910 | Smooth Scrambled Eggs with Shrimp | s1 | 不动 |  |  |
| 910 | Smooth Scrambled Eggs with Shrimp | s2 | 无正确图待来源 |  | S2补入 |
| 910 | Smooth Scrambled Eggs with Shrimp | s3 | 无正确图待来源 |  |  |
| 911 | Soft-Boiled Egg | s1 | 无正确图待来源 |  |  |
| 911 | Soft-Boiled Egg | s2 | 唯一源复制 | s3 | S2补入 |
| 911 | Soft-Boiled Egg | s3 | 唯一源复制 | s2 | S2补入 |
| 912 | Song Sao Fish Broth | s1 | 无正确图待来源 |  |  |
| 912 | Song Sao Fish Broth | s2 | 无正确图待来源 |  |  |
| 912 | Song Sao Fish Broth | s3 | 无正确图待来源 |  |  |
| 912 | Song Sao Fish Broth | s4 | 无正确图待来源 |  |  |
| 912 | Song Sao Fish Broth | s5 | 无正确图待来源 |  |  |
| 912 | Song Sao Fish Broth | s6 | 无正确图待来源 |  |  |
| 913 | Soup Dumplings | s1 | 无正确图待来源 |  |  |
| 913 | Soup Dumplings | s2 | 无正确图待来源 |  |  |
| 913 | Soup Dumplings | s3 | 无正确图待来源 |  |  |
| 913 | Soup Dumplings | s4 | 无正确图待来源 |  | S2补入 |
| 913 | Soup Dumplings | s5 | 无正确图待来源 |  | S2补入 |
| 913 | Soup Dumplings | s6 | 无正确图待来源 |  |  |
| 914 | Sour Plum Drink | s2 | 不动 |  |  |
| 914 | Sour Plum Drink | s4 | 不动 |  |  |
| 915 | Southern Shandong Jianbing | s1 | 无正确图待来源 |  |  |
| 915 | Southern Shandong Jianbing | s2 | 唯一源复制 | s3 | S2补入 |
| 915 | Southern Shandong Jianbing | s3 | 唯一源复制 | s2 | S2补入 |
| 916 | Soy-Braised Eggplant | s2 | 无正确图待来源 |  | S2补入 |
| 917 | Soy Sauce Fried Rice | s1 | 无正确图待来源 |  | S2补入 |
| 917 | Soy Sauce Fried Rice | s2 | 唯一源复制 | s1 | S2补入 |
| 918 | Sparkling Water | s1 | 无正确图待来源 |  |  |
| 919 | Spiced Five-Spice Pork Roll | s1 | 无正确图待来源 |  |  |
| 919 | Spiced Five-Spice Pork Roll | s2 | 无正确图待来源 |  |  |
| 919 | Spiced Five-Spice Pork Roll | s3 | 无正确图待来源 |  |  |
| 920 | Spicy Baby Fish | s1 | 不动 |  |  |
| 920 | Spicy Baby Fish | s2 | 无正确图待来源 |  |  |
| 920 | Spicy Baby Fish | s3 | 不动 |  |  |
| 920 | Spicy Baby Fish | s4 | 无正确图待来源 |  | S2补入 |
| 920 | Spicy Baby Fish | s5 | 不动 |  |  |
| 921 | Spicy Blood Curd & Beef Stew | s1 | 无正确图待来源 |  |  |
| 921 | Spicy Blood Curd & Beef Stew | s2 | 无正确图待来源 |  |  |
| 921 | Spicy Blood Curd & Beef Stew | s3 | 无正确图待来源 |  | S2补入 |
| 921 | Spicy Blood Curd & Beef Stew | s4 | 无正确图待来源 |  |  |
| 921 | Spicy Blood Curd & Beef Stew | s5 | 无正确图待来源 |  |  |
| 921 | Spicy Blood Curd & Beef Stew | s6 | 无正确图待来源 |  |  |
| 922 | Spicy Carved Potato Flowers | s1 | 无正确图待来源 |  |  |
| 922 | Spicy Carved Potato Flowers | s2 | 无正确图待来源 |  |  |
| 922 | Spicy Carved Potato Flowers | s3 | 无正确图待来源 |  |  |
| 922 | Spicy Carved Potato Flowers | s4 | 无正确图待来源 |  |  |
| 922 | Spicy Carved Potato Flowers | s5 | 无正确图待来源 |  |  |
| 923 | Spicy Crayfish | s1 | 无正确图待来源 |  |  |
| 923 | Spicy Crayfish | s2 | 不动 |  |  |
| 923 | Spicy Crayfish | s3 | 无正确图待来源 |  | S2补入 |
| 924 | Spicy Ginger Chicken | s1 | 不动 |  |  |
| 924 | Spicy Ginger Chicken | s2 | 无正确图待来源 |  |  |
| 924 | Spicy Ginger Chicken | s3 | 无正确图待来源 |  |  |
| 924 | Spicy Ginger Chicken | s4 | 无正确图待来源 |  |  |
| 925 | Spicy Mantis Shrimp | s1 | 无正确图待来源 |  | S2补入 |
| 925 | Spicy Mantis Shrimp | s2 | 唯一源复制 | s1 | S2补入 |
| 925 | Spicy Mantis Shrimp | s3 | 无正确图待来源 |  | S2补入 |
| 925 | Spicy Mantis Shrimp | s4 | 无正确图待来源 |  |  |
| 926 | Spicy Minced Pork Noodles (Zhazha Mian) | s2 | 无正确图待来源 |  | S2补入 |
| 927 | Spicy Pepper with Dried Tofu Sheets | s1 | 不动 |  |  |
| 927 | Spicy Pepper with Dried Tofu Sheets | s2 | 无正确图待来源 |  |  |
| 927 | Spicy Pepper with Dried Tofu Sheets | s4 | 不动 |  |  |
| 927 | Spicy Pepper with Dried Tofu Sheets | s5 | 无正确图待来源 |  |  |
| 928 | Spicy and Hot Pepper Soup | s1 | 无正确图待来源 |  |  |
| 928 | Spicy and Hot Pepper Soup | s2 | 不动 |  |  |
| 928 | Spicy and Hot Pepper Soup | s3 | 无正确图待来源 |  |  |
| 928 | Spicy and Hot Pepper Soup | s5 | 不动 |  |  |
| 928 | Spicy and Hot Pepper Soup | s6 | 不动 |  |  |
| 929 | Spicy Stir-Fried Cabbage | s2 | 无正确图待来源 |  |  |
| 929 | Spicy Stir-Fried Cabbage | s3 | 无正确图待来源 |  |  |
| 930 | Spicy Swimming Crab | s1 | 不动 |  |  |
| 930 | Spicy Swimming Crab | s2 | 无正确图待来源 |  |  |
| 930 | Spicy Swimming Crab | s3 | 无正确图待来源 |  |  |
| 932 | Spicy Taro Root Potato Fries | s2 | 不动 |  |  |
| 933 | Spicy Young Chicken With Green Pepper | s1 | 无正确图待来源 |  |  |
| 933 | Spicy Young Chicken With Green Pepper | s2 | 无正确图待来源 |  | S2补入 |
| 933 | Spicy Young Chicken With Green Pepper | s3 | 无正确图待来源 |  | S2补入 |
| 935 | Sprite Lemon-Lime Soda | s1 | 无正确图待来源 |  |  |
| 935 | Sprite Lemon-Lime Soda | s2 | 无正确图待来源 |  |  |
| 935 | Sprite Lemon-Lime Soda | s3 | 无正确图待来源 |  |  |
| 936 | Steamed Baby Chinese Cabbage with Vermicelli and Garlic | s1 | 不动 |  |  |
| 936 | Steamed Baby Chinese Cabbage with Vermicelli and Garlic | s2 | 无正确图待来源 |  | S2补入 |
| 937 | Steamed Bream Fish with Sichuan Chili | s2 | 无正确图待来源 |  |  |
| 937 | Steamed Bream Fish with Sichuan Chili | s4 | 无正确图待来源 |  |  |
| 939 | Steamed Chicken Breast | s1 | 不动 |  |  |
| 939 | Steamed Chicken Breast | s2 | 无正确图待来源 |  | S2补入 |
| 939 | Steamed Chicken Breast | s3 | 无正确图待来源 |  |  |
| 939 | Steamed Chicken Breast | s4 | 无正确图待来源 |  |  |
| 939 | Steamed Chicken Breast | s5 | 无正确图待来源 |  |  |
| 939 | Steamed Chicken Breast | s6 | 无正确图待来源 |  |  |
| 940 | Steamed Chicken with Mushrooms Rice | s1 | 无正确图待来源 |  |  |
| 940 | Steamed Chicken with Mushrooms Rice | s2 | 无正确图待来源 |  |  |
| 940 | Steamed Chicken with Mushrooms Rice | s3 | 无正确图待来源 |  | S2补入 |
| 940 | Steamed Chicken with Mushrooms Rice | s4 | 无正确图待来源 |  |  |
| 940 | Steamed Chicken with Mushrooms Rice | s5 | 无正确图待来源 |  |  |
| 940 | Steamed Chicken with Mushrooms Rice | s6 | 无正确图待来源 |  |  |
| 941 | Steamed Chicken with Cordyceps Flowers | s1 | 无正确图待来源 |  |  |
| 941 | Steamed Chicken with Cordyceps Flowers | s4 | 无正确图待来源 |  |  |
| 941 | Steamed Chicken with Cordyceps Flowers | s5 | 不动 |  |  |
| 942 | Steamed Chicken with Mushrooms | s1 | 不动 |  |  |
| 942 | Steamed Chicken with Mushrooms | s2 | 无正确图待来源 |  |  |
| 942 | Steamed Chicken with Mushrooms | s3 | 无正确图待来源 |  |  |
| 942 | Steamed Chicken with Mushrooms | s4 | 无正确图待来源 |  |  |
| 944 | Steamed Egg Custard | s1 | 不动 |  |  |
| 944 | Steamed Egg Custard | s2 | 无正确图待来源 |  |  |
| 944 | Steamed Egg Custard | s3 | 无正确图待来源 |  |  |
| 944 | Steamed Egg Custard | s4 | 唯一源复制 | s5 | S2补入 |
| 944 | Steamed Egg Custard | s5 | 无正确图待来源 |  | S2补入 |
| 944 | Steamed Egg Custard | s6 | 无正确图待来源 |  |  |
| 945 | Steamed Egg Custard with Shrimp | s1 | 不动 |  |  |
| 945 | Steamed Egg Custard with Shrimp | s2 | 不动 |  |  |
| 945 | Steamed Egg Custard with Shrimp | s3 | 无正确图待来源 |  | S2补入 |
| 945 | Steamed Egg Custard with Shrimp | s4 | 无正确图待来源 |  |  |
| 946 | Steamed Egg Custard with Minced Pork | s1 | 无正确图待来源 |  |  |
| 946 | Steamed Egg Custard with Minced Pork | s2 | 无正确图待来源 |  |  |
| 946 | Steamed Egg Custard with Minced Pork | s3 | 无正确图待来源 |  |  |
| 946 | Steamed Egg Custard with Minced Pork | s4 | 无正确图待来源 |  |  |
| 946 | Steamed Egg Custard with Minced Pork | s5 | 无正确图待来源 |  |  |
| 947 | Steamed Fish | s1 | 不动 |  |  |
| 947 | Steamed Fish | s2 | 无正确图待来源 |  |  |
| 947 | Steamed Fish | s4 | 无正确图待来源 |  |  |
| 948 | Steamed Fish Head with Sichuan Chili | s2 | 无正确图待来源 |  |  |
| 948 | Steamed Fish Head with Sichuan Chili | s3 | 无正确图待来源 |  |  |
| 948 | Steamed Fish Head with Sichuan Chili | s4 | 无正确图待来源 |  | S2补入 |
| 948 | Steamed Fish Head with Sichuan Chili | s5 | 无正确图待来源 |  | S2补入 |
| 949 | Steamed Grouper | s1 | 唯一源复制 | s2 | S2补入 |
| 949 | Steamed Grouper | s2 | 唯一源复制 | s1 | S2补入 |
| 949 | Steamed Grouper | s5 | 无正确图待来源 |  | S2补入 |
| 949 | Steamed Grouper | s6 | 不动 |  |  |
| 950 | Steamed Hilsa Shad | s1 | 无正确图待来源 |  |  |
| 950 | Steamed Hilsa Shad | s2 | 无正确图待来源 |  | S2补入 |
| 950 | Steamed Hilsa Shad | s3 | 唯一源复制 | s2 | S2补入 |
| 950 | Steamed Hilsa Shad | s4 | 无正确图待来源 |  | S2补入 |
| 951 | Steamed Lamb with Rice Flour | s1 | 无正确图待来源 |  |  |
| 951 | Steamed Lamb with Rice Flour | s2 | 无正确图待来源 |  |  |
| 951 | Steamed Lamb with Rice Flour | s3 | 无正确图待来源 |  | S2补入 |
| 951 | Steamed Lamb with Rice Flour | s4 | 无正确图待来源 |  | S2补入 |
| 952 | Steamed Layered Oil Cake | s1 | 不动 |  |  |
| 952 | Steamed Layered Oil Cake | s2 | 无正确图待来源 |  |  |
| 952 | Steamed Layered Oil Cake | s3 | 唯一源复制 | s4 | S2补入 |
| 952 | Steamed Layered Oil Cake | s4 | 无正确图待来源 |  | S2补入 |
| 953 | Steamed Leavened Cake | s1 | 无正确图待来源 |  |  |
| 953 | Steamed Leavened Cake | s2 | 无正确图待来源 |  |  |
| 953 | Steamed Leavened Cake | s3 | 无正确图待来源 |  | S2补入 |
| 954 | Steamed Lotus Root with Rice Flour | s1 | 无正确图待来源 |  |  |
| 954 | Steamed Lotus Root with Rice Flour | s2 | 无正确图待来源 |  |  |
| 954 | Steamed Lotus Root with Rice Flour | s3 | 无正确图待来源 |  | S2补入 |
| 955 | Steamed Luffa with Garlic Sauce | s1 | 无正确图待来源 |  |  |
| 955 | Steamed Luffa with Garlic Sauce | s2 | 无正确图待来源 |  |  |
| 955 | Steamed Luffa with Garlic Sauce | s3 | 无正确图待来源 |  |  |
| 955 | Steamed Luffa with Garlic Sauce | s4 | 无正确图待来源 |  |  |
| 956 | Steamed Mantis Shrimp | s1 | 不动 |  |  |
| 956 | Steamed Mantis Shrimp | s2 | 无正确图待来源 |  |  |
| 956 | Steamed Mantis Shrimp | s3 | 无正确图待来源 |  | S2补入 |
| 956 | Steamed Mantis Shrimp | s4 | 无正确图待来源 |  |  |
| 957 | Steamed Meat Buns | s1 | 无正确图待来源 |  |  |
| 957 | Steamed Meat Buns | s2 | 无正确图待来源 |  |  |
| 957 | Steamed Meat Buns | s3 | 无正确图待来源 |  |  |
| 957 | Steamed Meat Buns | s4 | 不动 |  |  |
| 958 | Steamed Pork Buns | s2 | 不动 |  |  |
| 958 | Steamed Pork Buns | s4 | 不动 |  |  |
| 959 | Steamed Pork With Lotus Leaf | s3 | 无正确图待来源 |  |  |
| 959 | Steamed Pork With Lotus Leaf | s4 | 无正确图待来源 |  |  |
| 960 | Steamed Pork Ribs with Rice Flour | s2 | 无正确图待来源 |  |  |
| 960 | Steamed Pork Ribs with Rice Flour | s3 | 唯一源复制 | s4 | S2补入 |
| 960 | Steamed Pork Ribs with Rice Flour | s4 | 无正确图待来源 |  | S2补入 |
| 960 | Steamed Pork Ribs with Rice Flour | s5 | 无正确图待来源 |  |  |
| 961 | Steamed Pork Ribs with Sichuan Chili | s1 | 无正确图待来源 |  |  |
| 961 | Steamed Pork Ribs with Sichuan Chili | s4 | 唯一源复制 | s5 | S2补入 |
| 961 | Steamed Pork Ribs with Sichuan Chili | s5 | 无正确图待来源 |  | S2补入 |
| 962 | Steamed Pork with Rice Flour | s1 | 无正确图待来源 |  |  |
| 962 | Steamed Pork with Rice Flour | s2 | 无正确图待来源 |  | S2补入 |
| 962 | Steamed Pork with Rice Flour | s3 | 唯一源复制 | s2 | S2补入 |
| 962 | Steamed Pork with Rice Flour | s4 | 无正确图待来源 |  |  |
| 962 | Steamed Pork with Rice Flour | s5 | 无正确图待来源 |  | S2补入 |
| 963 | Steamed Preserved Meats (Xiang Style) | s1 | 不动 |  |  |
| 963 | Steamed Preserved Meats (Xiang Style) | s2 | 无正确图待来源 |  |  |
| 963 | Steamed Preserved Meats (Xiang Style) | s3 | 无正确图待来源 |  |  |
| 963 | Steamed Preserved Meats (Xiang Style) | s4 | 不动 |  |  |
| 964 | Steamed Pumpkin | s4 | 不动 |  |  |
| 965 | Steamed Scallops with Garlic | s1 | 不动 |  |  |
| 965 | Steamed Scallops with Garlic | s2 | 无正确图待来源 |  |  |
| 965 | Steamed Scallops with Garlic | s3 | 无正确图待来源 |  | S2补入 |
| 966 | Steamed Scallops with Garlic and Vermicelli | s1 | 无正确图待来源 |  |  |
| 966 | Steamed Scallops with Garlic and Vermicelli | s2 | 唯一源复制 | s4 | S2补入 |
| 966 | Steamed Scallops with Garlic and Vermicelli | s3 | 不动 |  |  |
| 966 | Steamed Scallops with Garlic and Vermicelli | s4 | 无正确图待来源 |  | S2补入 |
| 966 | Steamed Scallops with Garlic and Vermicelli | s6 | 无正确图待来源 |  |  |
| 967 | Steamed Shrimp with Garlic and Vermicelli | s1 | 不动 |  |  |
| 967 | Steamed Shrimp with Garlic and Vermicelli | s2 | 唯一源复制 | s3 | S2补入 |
| 967 | Steamed Shrimp with Garlic and Vermicelli | s3 | 无正确图待来源 |  | S2补入 |
| 968 | Steamed Swimming Crab | s1 | 不动 |  |  |
| 968 | Steamed Swimming Crab | s2 | 唯一源复制 | s3 | S2补入 |
| 968 | Steamed Swimming Crab | s3 | 唯一源复制 | s2 | S2补入 |
| 970 | Steamed Turbot | s2 | 无正确图待来源 |  |  |
| 970 | Steamed Turbot | s5 | 无正确图待来源 |  |  |
| 970 | Steamed Turbot | s6 | 无正确图待来源 |  | S2补入 |
| 972 | Steamed White Rice | s1 | 无正确图待来源 |  |  |
| 972 | Steamed White Rice | s2 | 无正确图待来源 |  |  |
| 972 | Steamed White Rice | s3 | 无正确图待来源 |  |  |
| 973 | Steamed Wuchang Fish | s1 | 不动 |  |  |
| 973 | Steamed Wuchang Fish | s2 | 无正确图待来源 |  | S2补入 |
| 973 | Steamed Wuchang Fish | s3 | 无正确图待来源 |  | S2补入 |
| 973 | Steamed Wuchang Fish | s4 | 无正确图待来源 |  |  |
| 973 | Steamed Wuchang Fish | s5 | 无正确图待来源 |  |  |
| 973 | Steamed Wuchang Fish | s6 | 无正确图待来源 |  |  |
| 974 | Sticky Rice Lotus Root in Honey Syrup | s1 | 不动 |  |  |
| 974 | Sticky Rice Lotus Root in Honey Syrup | s2 | 不动 |  |  |
| 974 | Sticky Rice Lotus Root in Honey Syrup | s3 | 无正确图待来源 |  | S2补入 |
| 974 | Sticky Rice Lotus Root in Honey Syrup | s5 | 不动 |  |  |
| 974 | Sticky Rice Lotus Root in Honey Syrup | s6 | 无正确图待来源 |  | S2补入 |
| 975 | Stinky Tofu | s1 | 不动 |  |  |
| 975 | Stinky Tofu | s2 | 无正确图待来源 |  |  |
| 975 | Stinky Tofu | s3 | 无正确图待来源 |  | S2补入 |
| 975 | Stinky Tofu | s4 | 无正确图待来源 |  |  |
| 975 | Stinky Tofu | s6 | 无正确图待来源 |  |  |
| 976 | Stir-Fried Beef with Onions | s1 | 无正确图待来源 |  |  |
| 976 | Stir-Fried Beef with Onions | s2 | 无正确图待来源 |  |  |
| 976 | Stir-Fried Beef with Onions | s3 | 无正确图待来源 |  |  |
| 976 | Stir-Fried Beef with Onions | s4 | 不动 |  |  |
| 977 | Stir-Fried Broccoli | s1 | 不动 |  |  |
| 977 | Stir-Fried Broccoli | s2 | 无正确图待来源 |  | S2补入 |
| 978 | Stir-Fried Cauliflower & Pork | s1 | 不动 |  |  |
| 978 | Stir-Fried Cauliflower & Pork | s2 | 无正确图待来源 |  |  |
| 978 | Stir-Fried Cauliflower & Pork | s3 | 不动 |  |  |
| 979 | Stir-Fried Celery & Shredded Pork | s1 | 无正确图待来源 |  |  |
| 979 | Stir-Fried Celery & Shredded Pork | s2 | 无正确图待来源 |  | S2补入 |
| 979 | Stir-Fried Celery & Shredded Pork | s3 | 无正确图待来源 |  |  |
| 980 | Stir-Fried Celtuce | s1 | 不动 |  |  |
| 980 | Stir-Fried Celtuce | s2 | 无正确图待来源 |  |  |
| 980 | Stir-Fried Celtuce | s3 | 无正确图待来源 |  |  |
| 981 | Stir-Fried Chicken Gizzards and Heart | s1 | 无正确图待来源 |  |  |
| 981 | Stir-Fried Chicken Gizzards and Heart | s2 | 唯一源复制 | s3 | S2补入 |
| 981 | Stir-Fried Chicken Gizzards and Heart | s3 | 无正确图待来源 |  | S2补入 |
| 981 | Stir-Fried Chicken Gizzards and Heart | s4 | 无正确图待来源 |  | S2补入 |
| 981 | Stir-Fried Chicken Gizzards and Heart | s5 | 唯一源复制 | s4 | S2补入 |
| 982 | Stir-Fried Baby Chinese Cabbage | s1 | 无正确图待来源 |  |  |
| 982 | Stir-Fried Baby Chinese Cabbage | s2 | 无正确图待来源 |  | S2补入 |
| 983 | Stir-Fried Chinese Mugwort | s2 | 无正确图待来源 |  |  |
| 983 | Stir-Fried Chinese Mugwort | s3 | 无正确图待来源 |  |  |
| 984 | Stir-Fried Chinese Sausage with Garlic Chives | s1 | 无正确图待来源 |  |  |
| 984 | Stir-Fried Chinese Sausage with Garlic Chives | s2 | 无正确图待来源 |  | S2补入 |
| 984 | Stir-Fried Chinese Sausage with Garlic Chives | s3 | 唯一源复制 | s2 | S2补入 |
| 985 | Stir-Fried Chinese Yam | s2 | 无正确图待来源 |  |  |
| 985 | Stir-Fried Chinese Yam | s3 | 无正确图待来源 |  | S2补入 |
| 985 | Stir-Fried Chinese Yam | s4 | 不动 |  |  |
| 985 | Stir-Fried Chinese Yam | s5 | 无正确图待来源 |  | S2补入 |
| 986 | Stir-Fried Chrysanthemum Greens | s1 | 不动 |  |  |
| 986 | Stir-Fried Chrysanthemum Greens | s2 | 不动 |  |  |
| 988 | Stir-Fried Crab Roe | s2 | 无正确图待来源 |  |  |
| 988 | Stir-Fried Crab Roe | s3 | 无正确图待来源 |  |  |
| 988 | Stir-Fried Crab Roe | s4 | 无正确图待来源 |  |  |
| 988 | Stir-Fried Crab Roe | s5 | 无正确图待来源 |  |  |
| 988 | Stir-Fried Crab Roe | s7 | 无正确图待来源 |  |  |
| 989 | Stir-Fried Cucumber Slices | s1 | 不动 |  |  |
| 989 | Stir-Fried Cucumber Slices | s2 | 无正确图待来源 |  |  |
| 989 | Stir-Fried Cucumber Slices | s3 | 无正确图待来源 |  |  |
| 990 | Stir-Fried Cucumber With Scrambled Eggs | s1 | 不动 |  |  |
| 990 | Stir-Fried Cucumber With Scrambled Eggs | s2 | 无正确图待来源 |  | S2补入 |
| 990 | Stir-Fried Cucumber With Scrambled Eggs | s3 | 无正确图待来源 |  | S2补入 |
| 990 | Stir-Fried Cucumber With Scrambled Eggs | s4 | 无正确图待来源 |  |  |
| 990 | Stir-Fried Cucumber With Scrambled Eggs | s5 | 唯一源复制 | s3 | S2补入 |
| 990 | Stir-Fried Cucumber With Scrambled Eggs | s6 | 无正确图待来源 |  |  |
| 991 | Stir-Fried Cucumber With Sliced Pork | s1 | 无正确图待来源 |  |  |
| 991 | Stir-Fried Cucumber With Sliced Pork | s2 | 无正确图待来源 |  |  |
| 991 | Stir-Fried Cucumber With Sliced Pork | s3 | 无正确图待来源 |  |  |
| 991 | Stir-Fried Cucumber With Sliced Pork | s4 | 无正确图待来源 |  |  |
| 992 | Stir-Fried Eel Fillets | s1 | 无正确图待来源 |  |  |
| 992 | Stir-Fried Eel Fillets | s3 | 无正确图待来源 |  |  |
| 992 | Stir-Fried Eel Fillets | s4 | 无正确图待来源 |  | S2补入 |
| 993 | Stir-Fried Eggs with Chinese Chives | s2 | 无正确图待来源 |  |  |
| 993 | Stir-Fried Eggs with Chinese Chives | s4 | 无正确图待来源 |  | S2补入 |
| 994 | Stir-Fried Fresh Razor Clams | s3 | 无正确图待来源 |  | S2补入 |
| 994 | Stir-Fried Fresh Razor Clams | s4 | 无正确图待来源 |  |  |
| 994 | Stir-Fried Fresh Razor Clams | s5 | 不动 |  |  |
| 994 | Stir-Fried Fresh Razor Clams | s6 | 不动 |  |  |
| 995 | Stir-Fried Hongshan Cabbage with Cured Pork | s1 | 无正确图待来源 |  |  |
| 995 | Stir-Fried Hongshan Cabbage with Cured Pork | s2 | 唯一源复制 | s3 | S2补入 |
| 995 | Stir-Fried Hongshan Cabbage with Cured Pork | s3 | 无正确图待来源 |  | S2补入 |
| 996 | Stir-Fried Instant Noodles | s2 | 无正确图待来源 |  |  |
| 996 | Stir-Fried Instant Noodles | s3 | 不动 |  |  |
| 996 | Stir-Fried Instant Noodles | s4 | 无正确图待来源 |  |  |
| 996 | Stir-Fried Instant Noodles | s5 | 无正确图待来源 |  | S2补入 |
| 997 | Stir-Fried King Oyster Mushrooms | s1 | 无正确图待来源 |  |  |
| 997 | Stir-Fried King Oyster Mushrooms | s2 | 不动 |  |  |
| 998 | Stir-Fried Lotus Root Slices | s1 | 无正确图待来源 |  |  |
| 998 | Stir-Fried Lotus Root Slices | s2 | 无正确图待来源 |  |  |
| 998 | Stir-Fried Lotus Root Slices | s3 | 无正确图待来源 |  | S2补入 |
| 999 | Stir-Fried Malan Herb | s1 | 无正确图待来源 |  |  |
| 1000 | Stir-Fried Mushrooms and Greens | s2 | 不动 |  |  |
| 1000 | Stir-Fried Mushrooms and Greens | s3 | 不动 |  |  |
| 1001 | Stir-Fried Okra with Eggs | s1 | 不动 |  |  |
| 1001 | Stir-Fried Okra with Eggs | s2 | 无正确图待来源 |  | S2补入 |
| 1002 | Stir-Fried Pea Shoots | s2 | 无正确图待来源 |  | S2补入 |
| 1002 | Stir-Fried Pea Shoots | s3 | 唯一源复制 | s2 | S2补入 |
| 1003 | Stir-Fried Pork with Carrots | s1 | 不动 |  |  |
| 1003 | Stir-Fried Pork with Carrots | s2 | 无正确图待来源 |  | S2补入 |
| 1003 | Stir-Fried Pork with Carrots | s3 | 唯一源复制 | s2 | S2补入 |
| 1003 | Stir-Fried Pork with Carrots | s4 | 唯一源复制 | s3 | S2补入 |
| 1003 | Stir-Fried Pork with Carrots | s5 | 唯一源复制 | s4 | S2补入 |
| 1004 | Stir-Fried Pork With Celtuce | s1 | 不动 |  |  |
| 1004 | Stir-Fried Pork With Celtuce | s2 | 唯一源复制 | s4 | S2补入 |
| 1004 | Stir-Fried Pork With Celtuce | s3 | 无正确图待来源 |  | S2补入 |
| 1004 | Stir-Fried Pork With Celtuce | s4 | 无正确图待来源 |  | S2补入 |
| 1005 | Stir-Fried Pork with Garlic Scapes | s1 | 无正确图待来源 |  |  |
| 1005 | Stir-Fried Pork with Garlic Scapes | s2 | 无正确图待来源 |  | S2补入 |
| 1006 | Stir-Fried Pork Jowl with Fish Mint (Zhe'ergen) | s1 | 不动 |  |  |
| 1006 | Stir-Fried Pork Jowl with Fish Mint (Zhe'ergen) | s2 | 无正确图待来源 |  | S2补入 |
| 1006 | Stir-Fried Pork Jowl with Fish Mint (Zhe'ergen) | s3 | 唯一源复制 | s2 | S2补入 |
| 1007 | Stir-Fried Pork Liver | s1 | 不动 |  |  |
| 1007 | Stir-Fried Pork Liver | s2 | 无正确图待来源 |  |  |
| 1007 | Stir-Fried Pork Liver | s3 | 无正确图待来源 |  | S2补入 |
| 1007 | Stir-Fried Pork Liver | s4 | 无正确图待来源 |  | S2补入 |
| 1007 | Stir-Fried Pork Liver | s5 | 无正确图待来源 |  |  |
| 1008 | Stir-Fried Pork With Lotus Root | s1 | 不动 |  |  |
| 1008 | Stir-Fried Pork With Lotus Root | s2 | 无正确图待来源 |  |  |
| 1008 | Stir-Fried Pork With Lotus Root | s3 | 无正确图待来源 |  | S2补入 |
| 1009 | Stir-fried Shredded Pork with Pickled Mustard | s1 | 无正确图待来源 |  |  |
| 1009 | Stir-fried Shredded Pork with Pickled Mustard | s2 | 无正确图待来源 |  | S2补入 |
| 1009 | Stir-fried Shredded Pork with Pickled Mustard | s3 | 无正确图待来源 |  |  |
| 1009 | Stir-fried Shredded Pork with Pickled Mustard | s4 | 无正确图待来源 |  | S2补入 |
| 1010 | Stir-Fried Sliced Pork with Chinese Yam | s1 | 无正确图待来源 |  |  |
| 1010 | Stir-Fried Sliced Pork with Chinese Yam | s2 | 无正确图待来源 |  | S2补入 |
| 1010 | Stir-Fried Sliced Pork with Chinese Yam | s3 | 唯一源复制 | s2 | S2补入 |
| 1011 | Stir-Fried Pork with Corn and Carrots | s1 | 不动 |  |  |
| 1012 | Stir-Fried Pork With Green Pepper | s1 | 不动 |  |  |
| 1012 | Stir-Fried Pork With Green Pepper | s2 | 不动 |  |  |
| 1012 | Stir-Fried Pork With Green Pepper | s3 | 唯一源复制 | s4 | S2补入 |
| 1012 | Stir-Fried Pork With Green Pepper | s4 | 无正确图待来源 |  | S2补入 |
| 1013 | Stir-Fried Pork with Mushrooms | s1 | 不动 |  |  |
| 1013 | Stir-Fried Pork with Mushrooms | s2 | 无正确图待来源 |  | S2补入 |
| 1013 | Stir-Fried Pork with Mushrooms | s3 | 无正确图待来源 |  |  |
| 1014 | Stir-Fried Shredded Pork with Yellow Chives | s1 | 不动 |  |  |
| 1014 | Stir-Fried Shredded Pork with Yellow Chives | s2 | 唯一源复制 | s3 | S2补入 |
| 1014 | Stir-Fried Shredded Pork with Yellow Chives | s3 | 无正确图待来源 |  | S2补入 |
| 1016 | Stir-Fried Rice Noodles | s1 | 无正确图待来源 |  |  |
| 1016 | Stir-Fried Rice Noodles | s2 | 无正确图待来源 |  |  |
| 1016 | Stir-Fried Rice Noodles | s5 | 无正确图待来源 |  |  |
| 1017 | Stir-Fried River Shrimp with Chinese Chives | s1 | 无正确图待来源 |  |  |
| 1017 | Stir-Fried River Shrimp with Chinese Chives | s2 | 无正确图待来源 |  | S2补入 |
| 1018 | Stir-Fried Seasonal Vegetables | s1 | 无正确图待来源 |  |  |
| 1019 | Stir-Fried Shredded Eel | s1 | 不动 |  |  |
| 1019 | Stir-Fried Shredded Eel | s2 | 不动 |  |  |
| 1019 | Stir-Fried Shredded Eel | s3 | 无正确图待来源 |  |  |
| 1020 | Stir-Fried Shredded Turnip | s1 | 无正确图待来源 |  |  |
| 1020 | Stir-Fried Shredded Turnip | s2 | 不动 |  |  |
| 1021 | Stir-Fried Shredded Vegetables | s1 | 不动 |  |  |
| 1021 | Stir-Fried Shredded Vegetables | s2 | 无正确图待来源 |  | S2补入 |
| 1021 | Stir-Fried Shredded Vegetables | s3 | 无正确图待来源 |  |  |
| 1022 | Stir-Fried Shrimp with Celery and Lily Bulb | s1 | 不动 |  |  |
| 1022 | Stir-Fried Shrimp with Celery and Lily Bulb | s2 | 不动 |  |  |
| 1022 | Stir-Fried Shrimp with Celery and Lily Bulb | s3 | 无正确图待来源 |  | S2补入 |
| 1022 | Stir-Fried Shrimp with Celery and Lily Bulb | s4 | 无正确图待来源 |  | S2补入 |
| 1022 | Stir-Fried Shrimp with Celery and Lily Bulb | s5 | 无正确图待来源 |  | S2补入 |
| 1023 | Stir-Fried Smoked Tofu with Celery | s2 | 无正确图待来源 |  |  |
| 1023 | Stir-Fried Smoked Tofu with Celery | s3 | 无正确图待来源 |  |  |
| 1024 | Stir-Fried Smoked Tofu with Chinese Chives | s1 | 不动 |  |  |
| 1024 | Stir-Fried Smoked Tofu with Chinese Chives | s2 | 不动 |  |  |
| 1025 | Stir-Fried Snow Peas | s1 | 唯一源复制 | s2 | S2补入 |
| 1025 | Stir-Fried Snow Peas | s2 | 无正确图待来源 |  | S2补入 |
| 1025 | Stir-Fried Snow Peas | s3 | 不动 |  |  |
| 1026 | Stir-Fried Soybean Sprouts | s1 | 无正确图待来源 |  |  |
| 1026 | Stir-Fried Soybean Sprouts | s2 | 无正确图待来源 |  |  |
| 1026 | Stir-Fried Soybean Sprouts | s3 | 无正确图待来源 |  |  |
| 1027 | Stir-Fried Soybean Sprouts With Vermicelli | s1 | 无正确图待来源 |  |  |
| 1027 | Stir-Fried Soybean Sprouts With Vermicelli | s2 | 唯一源复制 | s3 | S2补入 |
| 1027 | Stir-Fried Soybean Sprouts With Vermicelli | s3 | 无正确图待来源 |  | S2补入 |
| 1028 | Stir-Fried Spinach | s2 | 无正确图待来源 |  | S2补入 |
| 1029 | Sichuan-Style Stir-Fried Squid Rings with Cilantro | s1 | 不动 |  |  |
| 1029 | Sichuan-Style Stir-Fried Squid Rings with Cilantro | s2 | 无正确图待来源 |  | S2补入 |
| 1029 | Sichuan-Style Stir-Fried Squid Rings with Cilantro | s3 | 无正确图待来源 |  | S2补入 |
| 1030 | Stir-Fried Sweet Potato Greens | s1 | 无正确图待来源 |  |  |
| 1030 | Stir-Fried Sweet Potato Greens | s2 | 无正确图待来源 |  | S2补入 |
| 1030 | Stir-Fried Sweet Potato Greens | s3 | 无正确图待来源 |  | S2补入 |
| 1031 | Stir-Fried Tenderloin Shreds | s1 | 不动 |  |  |
| 1031 | Stir-Fried Tenderloin Shreds | s2 | 无正确图待来源 |  | S2补入 |
| 1031 | Stir-Fried Tenderloin Shreds | s3 | 无正确图待来源 |  |  |
| 1031 | Stir-Fried Tenderloin Shreds | s4 | 无正确图待来源 |  | S2补入 |
| 1031 | Stir-Fried Tenderloin Shreds | s5 | 无正确图待来源 |  | S2补入 |
| 1032 | Stir-Fried Tri-Order (Halal) | s1 | 不动 |  |  |
| 1032 | Stir-Fried Tri-Order (Halal) | s2 | 唯一源复制 | s5 | S2补入 |
| 1032 | Stir-Fried Tri-Order (Halal) | s3 | 唯一源复制 | s2 | S2补入 |
| 1032 | Stir-Fried Tri-Order (Halal) | s4 | 无正确图待来源 |  | S2补入 |
| 1032 | Stir-Fried Tri-Order (Halal) | s5 | 无正确图待来源 |  | S2补入 |
| 1032 | Stir-Fried Tri-Order (Halal) | s6 | 无正确图待来源 |  | S2补入 |
| 1034 | Stir-Fried Water Spinach Stems with Chili | s1 | 无正确图待来源 |  |  |
| 1034 | Stir-Fried Water Spinach Stems with Chili | s2 | 无正确图待来源 |  |  |
| 1034 | Stir-Fried Water Spinach Stems with Chili | s3 | 无正确图待来源 |  |  |
| 1035 | Stir-Fried Yellow Beef | s1 | 无正确图待来源 |  | S2补入 |
| 1035 | Stir-Fried Yellow Beef | s3 | 无正确图待来源 |  | S2补入 |
| 1035 | Stir-Fried Yellow Beef | s4 | 唯一源复制 | s3 | S2补入 |
| 1036 | Stir-Fried Zucchini | s1 | 不动 |  |  |
| 1037 | Stir-Fried Zucchini and Eggs | s1 | 不动 |  |  |
| 1037 | Stir-Fried Zucchini and Eggs | s3 | 无正确图待来源 |  |  |
| 1038 | Suan Cai Ramen (Pickled Cabbage) | s1 | 无正确图待来源 |  |  |
| 1038 | Suan Cai Ramen (Pickled Cabbage) | s2 | 无正确图待来源 |  |  |
| 1038 | Suan Cai Ramen (Pickled Cabbage) | s3 | 无正确图待来源 |  |  |
| 1040 | Suzhou-Style Braised Pork Belly Noodles | s2 | 无正确图待来源 |  | S2补入 |
| 1042 | Suzhou Style Large Wontons | s1 | 无正确图待来源 |  |  |
| 1042 | Suzhou Style Large Wontons | s2 | 无正确图待来源 |  |  |
| 1042 | Suzhou Style Large Wontons | s3 | 无正确图待来源 |  |  |
| 1042 | Suzhou Style Large Wontons | s4 | 无正确图待来源 |  | S2补入 |
| 1042 | Suzhou Style Large Wontons | s5 | 无正确图待来源 |  |  |
| 1042 | Suzhou Style Large Wontons | s6 | 无正确图待来源 |  | S2补入 |
| 1043 | Suzhou-Style Pastries | s1 | 不动 |  |  |
| 1043 | Suzhou-Style Pastries | s2 | 不动 |  |  |
| 1043 | Suzhou-Style Pastries | s4 | 不动 |  |  |
| 1043 | Suzhou-Style Pastries | s5 | 不动 |  |  |
| 1044 | Sweet and Sour Lotus Root | s2 | 无正确图待来源 |  |  |
| 1044 | Sweet and Sour Lotus Root | s3 | 无正确图待来源 |  |  |
| 1046 | Sweet Fermented Rice Ball Soup | s1 | 无正确图待来源 |  |  |
| 1046 | Sweet Fermented Rice Ball Soup | s2 | 无正确图待来源 |  |  |
| 1046 | Sweet Fermented Rice Ball Soup | s3 | 无正确图待来源 |  | S2补入 |
| 1047 | Sweet Fermented Rice with Osmanthus | s1 | 不动 |  |  |
| 1047 | Sweet Fermented Rice with Osmanthus | s2 | 无正确图待来源 |  |  |
| 1047 | Sweet Fermented Rice with Osmanthus | s3 | 无正确图待来源 |  |  |
| 1048 | Sweet Fried Lotus Root Rolls | s1 | 不动 |  |  |
| 1048 | Sweet Fried Lotus Root Rolls | s2 | 不动 |  |  |
| 1048 | Sweet Fried Lotus Root Rolls | s4 | 无正确图待来源 |  | S2补入 |
| 1048 | Sweet Fried Lotus Root Rolls | s6 | 不动 |  |  |
| 1049 | Sweet Potato Congee | s2 | 无正确图待来源 |  |  |
| 1049 | Sweet Potato Congee | s3 | 无正确图待来源 |  |  |
| 1050 | Sweet Red Bean Soup | s1 | 不动 |  |  |
| 1050 | Sweet Red Bean Soup | s2 | 无正确图待来源 |  | S2补入 |
| 1050 | Sweet Red Bean Soup | s5 | 无正确图待来源 |  |  |
| 1052 | Sweet and Sour Pork with Pineapple | s2 | 无正确图待来源 |  | S2补入 |
| 1052 | Sweet and Sour Pork with Pineapple | s3 | 无正确图待来源 |  | S2补入 |
| 1052 | Sweet and Sour Pork with Pineapple | s5 | 唯一源复制 | s2 | S2补入 |
| 1052 | Sweet and Sour Pork with Pineapple | s6 | 唯一源复制 | s5 | S2补入 |
| 1053 | Sweet Soy Milk | s1 | 无正确图待来源 |  |  |
| 1053 | Sweet Soy Milk | s2 | 无正确图待来源 |  |  |
| 1054 | Sweet Taro with Osmanthus | s1 | 无正确图待来源 |  |  |
| 1054 | Sweet Taro with Osmanthus | s2 | 无正确图待来源 |  |  |
| 1054 | Sweet Taro with Osmanthus | s3 | 无正确图待来源 |  | S2补入 |
| 1055 | Taiwanese Egg Pancake | s1 | 无正确图待来源 |  | S2补入 |
| 1055 | Taiwanese Egg Pancake | s2 | 无正确图待来源 |  | S2补入 |
| 1056 | Taiwanese Gua Bao (Pig-in-a-Bun) | s1 | 无正确图待来源 |  |  |
| 1056 | Taiwanese Gua Bao (Pig-in-a-Bun) | s2 | 无正确图待来源 |  | S2补入 |
| 1056 | Taiwanese Gua Bao (Pig-in-a-Bun) | s3 | 无正确图待来源 |  | S2补入 |
| 1057 | Taizhou Shredded Tofu | s1 | 不动 |  |  |
| 1057 | Taizhou Shredded Tofu | s2 | 不动 |  |  |
| 1057 | Taizhou Shredded Tofu | s3 | 无正确图待来源 |  | S2补入 |
| 1057 | Taizhou Shredded Tofu | s4 | 无正确图待来源 |  |  |
| 1057 | Taizhou Shredded Tofu | s5 | 无正确图待来源 |  |  |
| 1058 | Tamarind Juice | s1 | 无正确图待来源 |  |  |
| 1058 | Tamarind Juice | s2 | 无正确图待来源 |  |  |
| 1058 | Tamarind Juice | s3 | 无正确图待来源 |  |  |
| 1059 | Tandoor-Grilled Lamb (Nang Keng Meat) | s1 | 无正确图待来源 |  |  |
| 1059 | Tandoor-Grilled Lamb (Nang Keng Meat) | s2 | 无正确图待来源 |  |  |
| 1059 | Tandoor-Grilled Lamb (Nang Keng Meat) | s4 | 不动 |  |  |
| 1060 | Tanghulu | s3 | 无正确图待来源 |  | S2补入 |
| 1061 | Taro Ball & Grass Jelly Dessert | s1 | 无正确图待来源 |  |  |
| 1061 | Taro Ball & Grass Jelly Dessert | s2 | 无正确图待来源 |  |  |
| 1061 | Taro Ball & Grass Jelly Dessert | s3 | 无正确图待来源 |  |  |
| 1061 | Taro Ball & Grass Jelly Dessert | s5 | 无正确图待来源 |  |  |
| 1061 | Taro Ball & Grass Jelly Dessert | s7 | 无正确图待来源 |  |  |
| 1062 | Taro Congee | s1 | 不动 |  |  |
| 1062 | Taro Congee | s3 | 无正确图待来源 |  |  |
| 1063 | Tea Art Taro Paste | s1 | 不动 |  |  |
| 1063 | Tea Art Taro Paste | s2 | 不动 |  |  |
| 1063 | Tea Art Taro Paste | s3 | 无正确图待来源 |  |  |
| 1063 | Tea Art Taro Paste | s4 | 不动 |  |  |
| 1063 | Tea Art Taro Paste | s5 | 不动 |  |  |
| 1064 | Tea Eggs | s2 | 无正确图待来源 |  |  |
| 1064 | Tea Eggs | s3 | 无正确图待来源 |  | S2补入 |
| 1066 | Tea-Scented Shrimp | s1 | 无正确图待来源 |  |  |
| 1066 | Tea-Scented Shrimp | s3 | 无正确图待来源 |  | S2补入 |
| 1066 | Tea-Scented Shrimp | s4 | 无正确图待来源 |  |  |
| 1066 | Tea-Scented Shrimp | s5 | 无正确图待来源 |  |  |
| 1066 | Tea-Scented Shrimp | s6 | 无正确图待来源 |  |  |
| 1067 | Teochew Rice Noodle Soup | s1 | 无正确图待来源 |  |  |
| 1067 | Teochew Rice Noodle Soup | s3 | 无正确图待来源 |  | S2补入 |
| 1068 | Thirteen-Spice Crawfish | s1 | 无正确图待来源 |  |  |
| 1068 | Thirteen-Spice Crawfish | s2 | 无正确图待来源 |  | S2补入 |
| 1068 | Thirteen-Spice Crawfish | s3 | 唯一源复制 | s2 | S2补入 |
| 1068 | Thirteen-Spice Crawfish | s4 | 唯一源复制 | s3 | S2补入 |
| 1069 | Three Cup Chicken | s8 | 不动 |  |  |
| 1070 | Three-Cup Duck | s1 | 无正确图待来源 |  |  |
| 1070 | Three-Cup Duck | s2 | 无正确图待来源 |  |  |
| 1070 | Three-Cup Duck | s3 | 无正确图待来源 |  |  |
| 1070 | Three-Cup Duck | s4 | 无正确图待来源 |  |  |
| 1070 | Three-Cup Duck | s6 | 不动 |  |  |
| 1071 | Three-Dice Vegetable Buns | s1 | 无正确图待来源 |  |  |
| 1071 | Three-Dice Vegetable Buns | s4 | 无正确图待来源 |  |  |
| 1071 | Three-Dice Vegetable Buns | s5 | 无正确图待来源 |  |  |
| 1071 | Three-Dice Vegetable Buns | s6 | 无正确图待来源 |  |  |
| 1071 | Three-Dice Vegetable Buns | s7 | 无正确图待来源 |  |  |
| 1072 | Three-Julienne Cold Salad | s1 | 无正确图待来源 |  |  |
| 1072 | Three-Julienne Cold Salad | s2 | 无正确图待来源 |  |  |
| 1072 | Three-Julienne Cold Salad | s3 | 无正确图待来源 |  |  |
| 1072 | Three-Julienne Cold Salad | s4 | 无正确图待来源 |  |  |
| 1072 | Three-Julienne Cold Salad | s5 | 无正确图待来源 |  | S2补入 |
| 1072 | Three-Julienne Cold Salad | s7 | 不动 |  |  |
| 1073 | Tiger Skin Green Peppers | s1 | 不动 |  |  |
| 1073 | Tiger Skin Green Peppers | s3 | 无正确图待来源 |  | S2补入 |
| 1074 | Tofu with Crab Roe | s1 | 无正确图待来源 |  |  |
| 1074 | Tofu with Crab Roe | s2 | 无正确图待来源 |  | S2补入 |
| 1074 | Tofu with Crab Roe | s3 | 无正确图待来源 |  |  |
| 1074 | Tofu with Crab Roe | s4 | 无正确图待来源 |  |  |
| 1074 | Tofu with Crab Roe | s5 | 无正确图待来源 |  |  |
| 1074 | Tofu with Crab Roe | s6 | 无正确图待来源 |  |  |
| 1074 | Tofu with Crab Roe | s7 | 无正确图待来源 |  |  |
| 1075 | Tofu Pudding (Tofu Fa) | s1 | 无正确图待来源 |  |  |
| 1075 | Tofu Pudding (Tofu Fa) | s2 | 无正确图待来源 |  |  |
| 1075 | Tofu Pudding (Tofu Fa) | s3 | 无正确图待来源 |  |  |
| 1075 | Tofu Pudding (Tofu Fa) | s4 | 无正确图待来源 |  |  |
| 1077 | Tofu Stuffed with Shrimp Paste | s1 | 无正确图待来源 |  |  |
| 1077 | Tofu Stuffed with Shrimp Paste | s2 | 无正确图待来源 |  |  |
| 1077 | Tofu Stuffed with Shrimp Paste | s3 | 无正确图待来源 |  |  |
| 1077 | Tofu Stuffed with Shrimp Paste | s4 | 无正确图待来源 |  |  |
| 1077 | Tofu Stuffed with Shrimp Paste | s5 | 无正确图待来源 |  |  |
| 1078 | Tomato and Egg Noodles | s2 | 无正确图待来源 |  | S2补入 |
| 1078 | Tomato and Egg Noodles | s3 | 唯一源复制 | s2 | S2补入 |
| 1078 | Tomato and Egg Noodles | s4 | 唯一源复制 | s3 | S2补入 |
| 1078 | Tomato and Egg Noodles | s5 | 无正确图待来源 |  | S2补入 |
| 1079 | Tomato and Egg Over Rice | s1 | 无正确图待来源 |  | S2补入 |
| 1079 | Tomato and Egg Over Rice | s2 | 无正确图待来源 |  |  |
| 1080 | Tomato Egg Stir-Fry | s3 | 无正确图待来源 |  | S2补入 |
| 1081 | Tomato Gravy Noodles | s1 | 无正确图待来源 |  |  |
| 1081 | Tomato Gravy Noodles | s2 | 唯一源复制 | s3 | S2补入 |
| 1081 | Tomato Gravy Noodles | s3 | 唯一源复制 | s2 | S2补入 |
| 1082 | Tongan Braised Pork | s2 | 无正确图待来源 |  | S2补入 |
| 1082 | Tongan Braised Pork | s3 | 不动 |  |  |
| 1082 | Tongan Braised Pork | s5 | 无正确图待来源 |  | S2补入 |
| 1083 | Traditional Spitted Lamb Kebabs | s1 | 不动 |  |  |
| 1083 | Traditional Spitted Lamb Kebabs | s3 | 不动 |  |  |
| 1083 | Traditional Spitted Lamb Kebabs | s5 | 不动 |  |  |
| 1084 | Traditional Sweet and Sour Pork Ribs | s2 | 无正确图待来源 |  |  |
| 1084 | Traditional Sweet and Sour Pork Ribs | s3 | 无正确图待来源 |  | S2补入 |
| 1084 | Traditional Sweet and Sour Pork Ribs | s5 | 无正确图待来源 |  |  |
| 1084 | Traditional Sweet and Sour Pork Ribs | s6 | 无正确图待来源 |  | S2补入 |
| 1084 | Traditional Sweet and Sour Pork Ribs | s7 | 无正确图待来源 |  | S2补入 |
| 1084 | Traditional Sweet and Sour Pork Ribs | s8 | 无正确图待来源 |  | S2补入 |
| 1085 | Tujia Sesame Sauce Pancake | s1 | 无正确图待来源 |  | S2补入 |
| 1085 | Tujia Sesame Sauce Pancake | s2 | 无正确图待来源 |  |  |
| 1085 | Tujia Sesame Sauce Pancake | s3 | 不动 |  |  |
| 1086 | Amorpha Jellyfish Jelly (Tusun Dong) | s1 | 不动 |  |  |
| 1086 | Amorpha Jellyfish Jelly (Tusun Dong) | s2 | 无正确图待来源 |  | S2补入 |
| 1086 | Amorpha Jellyfish Jelly (Tusun Dong) | s3 | 无正确图待来源 |  |  |
| 1086 | Amorpha Jellyfish Jelly (Tusun Dong) | s4 | 无正确图待来源 |  |  |
| 1086 | Amorpha Jellyfish Jelly (Tusun Dong) | s5 | 无正确图待来源 |  |  |
| 1086 | Amorpha Jellyfish Jelly (Tusun Dong) | s6 | 无正确图待来源 |  | S2补入 |
| 1087 | Vegetable Steamed Bun | s1 | 不动 |  |  |
| 1087 | Vegetable Steamed Bun | s2 | 唯一源复制 | s3 | S2补入 |
| 1087 | Vegetable Steamed Bun | s3 | 无正确图待来源 |  | S2补入 |
| 1087 | Vegetable Steamed Bun | s4 | 无正确图待来源 |  |  |
| 1087 | Vegetable Steamed Bun | s5 | 无正确图待来源 |  |  |
| 1089 | Vietnamese Baguette Sandwich | s1 | 无正确图待来源 |  | S2补入 |
| 1089 | Vietnamese Baguette Sandwich | s2 | 唯一源复制 | s1 | S2补入 |
| 1090 | Vinegar-Glazed Peanuts | s1 | 无正确图待来源 |  | S2补入 |
| 1090 | Vinegar-Glazed Peanuts | s3 | 唯一源复制 | s1 | S2补入 |
| 1091 | Vinegar-Marinated Jellyfish Heads | s3 | 无正确图待来源 |  |  |
| 1091 | Vinegar-Marinated Jellyfish Heads | s4 | 无正确图待来源 |  | S2补入 |
| 1091 | Vinegar-Marinated Jellyfish Heads | s5 | 唯一源复制 | s4 | S2补入 |
| 1092 | Vinegar and Pepper Fish Soup | s2 | 唯一源复制 | s3 | S2补入 |
| 1092 | Vinegar and Pepper Fish Soup | s3 | 无正确图待来源 |  | S2补入 |
| 1092 | Vinegar and Pepper Fish Soup | s4 | 无正确图待来源 |  |  |
| 1092 | Vinegar and Pepper Fish Soup | s5 | 无正确图待来源 |  |  |
| 1093 | Walnut Milk | s1 | 无正确图待来源 |  |  |
| 1093 | Walnut Milk | s2 | 无正确图待来源 |  | S2补入 |
| 1093 | Walnut Milk | s3 | 不动 |  |  |
| 1093 | Walnut Milk | s4 | 无正确图待来源 |  | S2补入 |
| 1093 | Walnut Milk | s5 | 无正确图待来源 |  |  |
| 1094 | Wang Lao Ji Herbal Tea | s1 | 无正确图待来源 |  |  |
| 1094 | Wang Lao Ji Herbal Tea | s2 | 无正确图待来源 |  |  |
| 1094 | Wang Lao Ji Herbal Tea | s3 | 不动 |  |  |
| 1095 | Wasabi-Packaged Napa Cabbage | s1 | 无正确图待来源 |  | S2补入 |
| 1095 | Wasabi-Packaged Napa Cabbage | s2 | 无正确图待来源 |  |  |
| 1095 | Wasabi-Packaged Napa Cabbage | s3 | 唯一源复制 | s1 | S2补入 |
| 1095 | Wasabi-Packaged Napa Cabbage | s4 | 无正确图待来源 |  | S2补入 |
| 1095 | Wasabi-Packaged Napa Cabbage | s5 | 不动 |  |  |
| 1095 | Wasabi-Packaged Napa Cabbage | s6 | 无正确图待来源 |  |  |
| 1096 | Water Chestnut Cake | s1 | 唯一源复制 | s2 | S2补入 |
| 1096 | Water Chestnut Cake | s2 | 无正确图待来源 |  | S2补入 |
| 1096 | Water Chestnut Cake | s3 | 唯一源复制 | s1 | S2补入 |
| 1096 | Water Chestnut Cake | s4 | 不动 |  |  |
| 1096 | Water Chestnut Cake | s5 | 无正确图待来源 |  | S2补入 |
| 1097 | Water Chestnut Juice | s1 | 不动 |  |  |
| 1097 | Water Chestnut Juice | s2 | 无正确图待来源 |  | S2补入 |
| 1097 | Water Chestnut Juice | s3 | 唯一源复制 | s6 | S2补入 |
| 1097 | Water Chestnut Juice | s4 | 无正确图待来源 |  | S2补入 |
| 1097 | Water Chestnut Juice | s5 | 无正确图待来源 |  |  |
| 1097 | Water Chestnut Juice | s6 | 无正确图待来源 |  | S2补入 |
| 1098 | Water Chestnut and Sugarcane Drink | s1 | 不动 |  |  |
| 1098 | Water Chestnut and Sugarcane Drink | s2 | 不动 |  |  |
| 1099 | Water Shield Shoots with Dried Shrimp | s1 | 不动 |  |  |
| 1099 | Water Shield Shoots with Dried Shrimp | s2 | 无正确图待来源 |  | S2补入 |
| 1099 | Water Shield Shoots with Dried Shrimp | s3 | 无正确图待来源 |  |  |
| 1100 | Watercress and Pork Rib Soup | s2 | 无正确图待来源 |  | S2补入 |
| 1100 | Watercress and Pork Rib Soup | s3 | 不动 |  |  |
| 1100 | Watercress and Pork Rib Soup | s5 | 不动 |  |  |
| 1121 | Wood Ear Mushrooms with Sliced Pork | s1 | 无正确图待来源 |  | S2补入 |
| 1121 | Wood Ear Mushrooms with Sliced Pork | s2 | 唯一源复制 | s1 | S2补入 |
| 1122 | Stir-Fried Wood Ear Mushrooms and Yam | s2 | 无正确图待来源 |  | S2补入 |
| 1123 | Wucheng Spiced Soy Curd | s1 | 无正确图待来源 |  |  |
| 1124 | Wuhan Beef & Rice Skin Rolls | s2 | 不动 |  |  |
| 1124 | Wuhan Beef & Rice Skin Rolls | s3 | 无正确图待来源 |  | S2补入 |
| 1125 | Wuhan Dry Mixed Noodles | s1 | 唯一源复制 | s3 | S2补入 |
| 1125 | Wuhan Dry Mixed Noodles | s2 | 唯一源复制 | s1 | S2补入 |
| 1125 | Wuhan Dry Mixed Noodles | s3 | 无正确图待来源 |  | S2补入 |
| 1125 | Wuhan Dry Mixed Noodles | s4 | 无正确图待来源 |  |  |
| 1126 | Wuhan Rice Pancakes | s1 | 不动 |  |  |
| 1126 | Wuhan Rice Pancakes | s2 | 不动 |  |  |
| 1126 | Wuhan Rice Pancakes | s3 | 无正确图待来源 |  | S2补入 |
| 1126 | Wuhan Rice Pancakes | s4 | 唯一源复制 | s3 | S2补入 |
| 1126 | Wuhan Rice Pancakes | s5 | 无正确图待来源 |  |  |
| 1127 | Wuhan Sanxian Bean Skin | s1 | 无正确图待来源 |  | S2补入 |
| 1127 | Wuhan Sanxian Bean Skin | s2 | 不动 |  |  |
| 1127 | Wuhan Sanxian Bean Skin | s3 | 唯一源复制 | s1 | S2补入 |
| 1127 | Wuhan Sanxian Bean Skin | s4 | 不动 |  |  |
| 1127 | Wuhan Sanxian Bean Skin | s5 | 无正确图待来源 |  | S2补入 |
| 1128 | Wuhu Shrimp Roe Noodles | s1 | 无正确图待来源 |  |  |
| 1128 | Wuhu Shrimp Roe Noodles | s2 | 唯一源复制 | s4 | S2补入 |
| 1128 | Wuhu Shrimp Roe Noodles | s3 | 唯一源复制 | s2 | S2补入 |
| 1128 | Wuhu Shrimp Roe Noodles | s4 | 唯一源复制 | s3 | S2补入 |
| 1128 | Wuhu Shrimp Roe Noodles | s5 | 无正确图待来源 |  | S2补入 |
| 1128 | Wuhu Shrimp Roe Noodles | s6 | 唯一源复制 | s5 | S2补入 |
| 1130 | Wuxi Soy-Braised Pork Ribs | s2 | 唯一源复制 | s3 | S2补入 |
| 1130 | Wuxi Soy-Braised Pork Ribs | s3 | 无正确图待来源 |  | S2补入 |
| 1130 | Wuxi Soy-Braised Pork Ribs | s4 | 唯一源复制 | s5 | S2补入 |
| 1130 | Wuxi Soy-Braised Pork Ribs | s5 | 无正确图待来源 |  | S2补入 |
| 1131 | Xiamen Ginger Duck | s1 | 唯一源复制 | s2 | S2补入 |
| 1131 | Xiamen Ginger Duck | s2 | 唯一源复制 | s1 | S2补入 |
| 1131 | Xiamen Ginger Duck | s3 | 无正确图待来源 |  | S2补入 |
| 1131 | Xiamen Ginger Duck | s5 | 无正确图待来源 |  | S2补入 |
| 1132 | Xi'an Gourd-Shaped Crispy Chicken | s1 | 不动 |  |  |
| 1132 | Xi'an Gourd-Shaped Crispy Chicken | s4 | 不动 |  |  |
| 1133 | Xi'an Lamb Paomo | s1 | 无正确图待来源 |  | S2补入 |
| 1133 | Xi'an Lamb Paomo | s2 | 不动 |  |  |
| 1133 | Xi'an Lamb Paomo | s3 | 无正确图待来源 |  |  |
| 1133 | Xi'an Lamb Paomo | s4 | 不动 |  |  |
| 1133 | Xi'an Lamb Paomo | s5 | 无正确图待来源 |  |  |
| 1134 | Xi'an White Soup Mutton | s1 | 唯一源复制 | s2 | S2补入 |
| 1134 | Xi'an White Soup Mutton | s2 | 无正确图待来源 |  | S2补入 |
| 1134 | Xi'an White Soup Mutton | s4 | 无正确图待来源 |  |  |
| 1134 | Xi'an White Soup Mutton | s5 | 无正确图待来源 |  |  |
| 1134 | Xi'an White Soup Mutton | s6 | 无正确图待来源 |  | S2补入 |
| 1135 | Xianghe-Style Meat Pie | s2 | 无正确图待来源 |  |  |
| 1135 | Xianghe-Style Meat Pie | s3 | 无正确图待来源 |  |  |
| 1136 | Xiangxi Bandit Chicken | s1 | 无正确图待来源 |  |  |
| 1136 | Xiangxi Bandit Chicken | s2 | 无正确图待来源 |  |  |
| 1136 | Xiangxi Bandit Chicken | s3 | 无正确图待来源 |  |  |
| 1136 | Xiangxi Bandit Chicken | s4 | 无正确图待来源 |  |  |
| 1137 | Xiangxi Bandit Duck | s2 | 唯一源复制 | s3 | S2补入 |
| 1137 | Xiangxi Bandit Duck | s3 | 无正确图待来源 |  | S2补入 |
| 1138 | Xiangxi Cured Beef | s2 | 无正确图待来源 |  |  |
| 1138 | Xiangxi Cured Beef | s3 | 无正确图待来源 |  |  |
| 1138 | Xiangxi Cured Beef | s4 | 无正确图待来源 |  | S2补入 |
| 1140 | Xiangxi Grandma's Pickled Vegetables | s1 | 无正确图待来源 |  | S2补入 |
| 1140 | Xiangxi Grandma's Pickled Vegetables | s2 | 无正确图待来源 |  | S2补入 |
| 1140 | Xiangxi Grandma's Pickled Vegetables | s3 | 唯一源复制 | s1 | S2补入 |
| 1141 | Xiangxi Sour Meat | s1 | 唯一源复制 | s2 | S2补入 |
| 1141 | Xiangxi Sour Meat | s2 | 唯一源复制 | s4 | S2补入 |
| 1141 | Xiangxi Sour Meat | s3 | 无正确图待来源 |  |  |
| 1141 | Xiangxi Sour Meat | s4 | 无正确图待来源 |  | S2补入 |
| 1141 | Xiangxi Sour Meat | s5 | 无正确图待来源 |  |  |
| 1141 | Xiangxi Sour Meat | s6 | 无正确图待来源 |  | S2补入 |
| 1141 | Xiangxi Sour Meat | s7 | 无正确图待来源 |  | S2补入 |
| 1142 | Xiangxi Spicy Pickled Vegetables | s1 | 无正确图待来源 |  | S2补入 |
| 1142 | Xiangxi Spicy Pickled Vegetables | s2 | 无正确图待来源 |  | S2补入 |
| 1143 | Xiangyang Spicy Beef Rice Noodles | s1 | 无正确图待来源 |  |  |
| 1143 | Xiangyang Spicy Beef Rice Noodles | s2 | 无正确图待来源 |  | S2补入 |
| 1143 | Xiangyang Spicy Beef Rice Noodles | s3 | 无正确图待来源 |  |  |
| 1143 | Xiangyang Spicy Beef Rice Noodles | s4 | 无正确图待来源 |  |  |
| 1143 | Xiangyang Spicy Beef Rice Noodles | s5 | 无正确图待来源 |  | S2补入 |
| 1144 | Xiao Long Bao (Soup Dumplings) | s1 | 无正确图待来源 |  | S2补入 |
| 1144 | Xiao Long Bao (Soup Dumplings) | s2 | 无正确图待来源 |  | S2补入 |
| 1144 | Xiao Long Bao (Soup Dumplings) | s3 | 无正确图待来源 |  | S2补入 |
| 1144 | Xiao Long Bao (Soup Dumplings) | s4 | 不动 |  |  |
| 1144 | Xiao Long Bao (Soup Dumplings) | s5 | 无正确图待来源 |  | S2补入 |
| 1144 | Xiao Long Bao (Soup Dumplings) | s6 | 无正确图待来源 |  | S2补入 |
| 1145 | Xiaogan Rice Wine | s1 | 无正确图待来源 |  |  |
| 1145 | Xiaogan Rice Wine | s2 | 无正确图待来源 |  |  |
| 1145 | Xiaogan Rice Wine | s3 | 无正确图待来源 |  |  |
| 1145 | Xiaogan Rice Wine | s4 | 无正确图待来源 |  |  |
| 1145 | Xiaogan Rice Wine | s5 | 无正确图待来源 |  |  |
| 1145 | Xiaogan Rice Wine | s6 | 无正确图待来源 |  |  |
| 1147 | Xinjiang Baked Lamb Dumplings | s1 | 不动 |  |  |
| 1147 | Xinjiang Baked Lamb Dumplings | s2 | 无正确图待来源 |  |  |
| 1147 | Xinjiang Baked Lamb Dumplings | s3 | 无正确图待来源 |  |  |
| 1147 | Xinjiang Baked Lamb Dumplings | s4 | 无正确图待来源 |  |  |
| 1147 | Xinjiang Baked Lamb Dumplings | s5 | 无正确图待来源 |  | S2补入 |
| 1148 | Xinjiang Big Plate Chicken | s1 | 无正确图待来源 |  |  |
| 1148 | Xinjiang Big Plate Chicken | s2 | 无正确图待来源 |  |  |
| 1148 | Xinjiang Big Plate Chicken | s3 | 无正确图待来源 |  |  |
| 1148 | Xinjiang Big Plate Chicken | s4 | 无正确图待来源 |  |  |
| 1149 | Xinjiang Big Plate Fish | s1 | 不动 |  |  |
| 1149 | Xinjiang Big Plate Fish | s3 | 无正确图待来源 |  |  |
| 1149 | Xinjiang Big Plate Fish | s4 | 无正确图待来源 |  |  |
| 1149 | Xinjiang Big Plate Fish | s5 | 无正确图待来源 |  |  |
| 1151 | Xinjiang Cannonball Noodles | s1 | 无正确图待来源 |  |  |
| 1151 | Xinjiang Cannonball Noodles | s2 | 无正确图待来源 |  |  |
| 1151 | Xinjiang Cannonball Noodles | s3 | 无正确图待来源 |  |  |
| 1151 | Xinjiang Cannonball Noodles | s4 | 无正确图待来源 |  |  |
| 1151 | Xinjiang Cannonball Noodles | s5 | 无正确图待来源 |  |  |
| 1152 | Xinjiang Big Plate Chicken with Noodles | s1 | 无正确图待来源 |  |  |
| 1152 | Xinjiang Big Plate Chicken with Noodles | s2 | 无正确图待来源 |  | S2补入 |
| 1152 | Xinjiang Big Plate Chicken with Noodles | s3 | 无正确图待来源 |  |  |
| 1152 | Xinjiang Big Plate Chicken with Noodles | s4 | 无正确图待来源 |  | S2补入 |
| 1152 | Xinjiang Big Plate Chicken with Noodles | s5 | 唯一源复制 | s4 | S2补入 |
| 1153 | Xinjiang Fish-Shaped Noodles (Bo Yu Zi) | s1 | 不动 |  |  |
| 1153 | Xinjiang Fish-Shaped Noodles (Bo Yu Zi) | s2 | 无正确图待来源 |  |  |
| 1154 | Xinjiang Grand Plate Roast Goose | s1 | 无正确图待来源 |  |  |
| 1154 | Xinjiang Grand Plate Roast Goose | s2 | 无正确图待来源 |  | S2补入 |
| 1154 | Xinjiang Grand Plate Roast Goose | s3 | 无正确图待来源 |  |  |
| 1154 | Xinjiang Grand Plate Roast Goose | s5 | 不动 |  |  |
| 1155 | Xinjiang Hand-Grabbed Lamb | s1 | 无正确图待来源 |  | S2补入 |
| 1155 | Xinjiang Hand-Grabbed Lamb | s2 | 不动 |  |  |
| 1155 | Xinjiang Hand-Grabbed Lamb | s4 | 无正确图待来源 |  | S2补入 |
| 1156 | Xinjiang Hand-Grabbed Rice | s1 | 无正确图待来源 |  |  |
| 1156 | Xinjiang Hand-Grabbed Rice | s2 | 无正确图待来源 |  | S2补入 |
| 1156 | Xinjiang Hand-Grabbed Rice | s3 | 无正确图待来源 |  | S2补入 |
| 1157 | Xinjiang Jar Lamb | s1 | 不动 |  |  |
| 1157 | Xinjiang Jar Lamb | s3 | 无正确图待来源 |  |  |
| 1157 | Xinjiang Jar Lamb | s4 | 不动 |  |  |
| 1157 | Xinjiang Jar Lamb | s5 | 无正确图待来源 |  | S2补入 |
| 1157 | Xinjiang Jar Lamb | s6 | 无正确图待来源 |  |  |
| 1157 | Xinjiang Jar Lamb | s7 | 无正确图待来源 |  |  |
| 1158 | Xinjiang Lamb Braised Flatbread | s1 | 无正确图待来源 |  |  |
| 1158 | Xinjiang Lamb Braised Flatbread | s2 | 无正确图待来源 |  |  |
| 1158 | Xinjiang Lamb Braised Flatbread | s3 | 无正确图待来源 |  |  |
| 1158 | Xinjiang Lamb Braised Flatbread | s4 | 无正确图待来源 |  | S2补入 |
| 1159 | Xinjiang Lamb Kebabs | s2 | 无正确图待来源 |  | S2补入 |
| 1159 | Xinjiang Lamb Kebabs | s3 | 唯一源复制 | s2 | S2补入 |
| 1161 | Xinjiang Lamb Skewers | s4 | 无正确图待来源 |  |  |
| 1162 | Xinjiang Milk Tea | s1 | 无正确图待来源 |  |  |
| 1162 | Xinjiang Milk Tea | s2 | 无正确图待来源 |  |  |
| 1162 | Xinjiang Milk Tea | s3 | 无正确图待来源 |  |  |
| 1162 | Xinjiang Milk Tea | s4 | 无正确图待来源 |  |  |
| 1162 | Xinjiang Milk Tea | s5 | 不动 |  |  |
| 1162 | Xinjiang Milk Tea | s6 | 无正确图待来源 |  |  |
| 1163 | Xinjiang Naan Bread | s3 | 无正确图待来源 |  | S2补入 |
| 1163 | Xinjiang Naan Bread | s4 | 无正确图待来源 |  |  |
| 1163 | Xinjiang Naan Bread | s5 | 无正确图待来源 |  | S2补入 |
| 1164 | Xinjiang Nut Bar (Maran Tang) | s1 | 无正确图待来源 |  |  |
| 1164 | Xinjiang Nut Bar (Maran Tang) | s2 | 无正确图待来源 |  |  |
| 1164 | Xinjiang Nut Bar (Maran Tang) | s4 | 无正确图待来源 |  |  |
| 1164 | Xinjiang Nut Bar (Maran Tang) | s5 | 无正确图待来源 |  |  |
| 1164 | Xinjiang Nut Bar (Maran Tang) | s6 | 无正确图待来源 |  |  |
| 1165 | Xinjiang Oil-Fried Mutton Noodles | s1 | 无正确图待来源 |  |  |
| 1165 | Xinjiang Oil-Fried Mutton Noodles | s2 | 无正确图待来源 |  |  |
| 1165 | Xinjiang Oil-Fried Mutton Noodles | s3 | 无正确图待来源 |  |  |
| 1165 | Xinjiang Oil-Fried Mutton Noodles | s4 | 无正确图待来源 |  |  |
| 1165 | Xinjiang Oil-Fried Mutton Noodles | s5 | 无正确图待来源 |  |  |
| 1165 | Xinjiang Oil-Fried Mutton Noodles | s6 | 无正确图待来源 |  |  |
| 1165 | Xinjiang Oil-Fried Mutton Noodles | s7 | 不动 |  |  |
| 1166 | Xinjiang Style Sizzling Tripe Platter | s2 | 无正确图待来源 |  |  |
| 1166 | Xinjiang Style Sizzling Tripe Platter | s3 | 唯一源复制 | s4 | S2补入 |
| 1167 | Xinjiang Spiced Lamb Offal | s2 | 无正确图待来源 |  |  |
| 1167 | Xinjiang Spiced Lamb Offal | s3 | 无正确图待来源 |  | S2补入 |
| 1167 | Xinjiang Spiced Lamb Offal | s4 | 无正确图待来源 |  |  |
| 1167 | Xinjiang Spiced Lamb Offal | s5 | 无正确图待来源 |  |  |
| 1167 | Xinjiang Spiced Lamb Offal | s6 | 无正确图待来源 |  |  |
| 1168 | Xinjiang Spicy Cucumber Salad | s2 | 无正确图待来源 |  |  |
| 1168 | Xinjiang Spicy Cucumber Salad | s3 | 无正确图待来源 |  |  |
| 1169 | Xinjiang Spicy Lamb Trotters | s3 | 无正确图待来源 |  |  |
| 1169 | Xinjiang Spicy Lamb Trotters | s4 | 无正确图待来源 |  |  |
| 1169 | Xinjiang Spicy Lamb Trotters | s5 | 无正确图待来源 |  |  |
| 1169 | Xinjiang Spicy Lamb Trotters | s6 | 无正确图待来源 |  |  |
| 1170 | Xinjiang Spicy Numbing Chicken | s1 | 无正确图待来源 |  |  |
| 1170 | Xinjiang Spicy Numbing Chicken | s2 | 无正确图待来源 |  |  |
| 1170 | Xinjiang Spicy Numbing Chicken | s3 | 唯一源复制 | s4 | S2补入 |
| 1170 | Xinjiang Spicy Numbing Chicken | s4 | 无正确图待来源 |  | S2补入 |
| 1170 | Xinjiang Spicy Numbing Chicken | s5 | 无正确图待来源 |  |  |
| 1170 | Xinjiang Spicy Numbing Chicken | s6 | 无正确图待来源 |  |  |
| 1171 | Xinjiang Spicy Stir-Fried Rice Noodles | s2 | 无正确图待来源 |  |  |
| 1171 | Xinjiang Spicy Stir-Fried Rice Noodles | s3 | 无正确图待来源 |  |  |
| 1171 | Xinjiang Spicy Stir-Fried Rice Noodles | s4 | 无正确图待来源 |  |  |
| 1171 | Xinjiang Spicy Stir-Fried Rice Noodles | s5 | 无正确图待来源 |  |  |
| 1171 | Xinjiang Spicy Stir-Fried Rice Noodles | s6 | 无正确图待来源 |  |  |
| 1171 | Xinjiang Spicy Stir-Fried Rice Noodles | s7 | 无正确图待来源 |  |  |
| 1172 | Xinjiang Thin-Crust Lamb Dumplings | s1 | 无正确图待来源 |  |  |
| 1172 | Xinjiang Thin-Crust Lamb Dumplings | s2 | 无正确图待来源 |  | S2补入 |
| 1172 | Xinjiang Thin-Crust Lamb Dumplings | s3 | 唯一源复制 | s2 | S2补入 |
| 1173 | Xuanwei Cured Ham | s1 | 无正确图待来源 |  |  |
| 1173 | Xuanwei Cured Ham | s2 | 不动 |  |  |
| 1173 | Xuanwei Cured Ham | s3 | 无正确图待来源 |  |  |
| 1173 | Xuanwei Cured Ham | s4 | 无正确图待来源 |  |  |
| 1173 | Xuanwei Cured Ham | s5 | 无正确图待来源 |  |  |
| 1174 | Yan Du Xian (Pork & Bamboo Shoot Stew) | s2 | 无正确图待来源 |  | S2补入 |
| 1174 | Yan Du Xian (Pork & Bamboo Shoot Stew) | s3 | 唯一源复制 | s2 | S2补入 |
| 1174 | Yan Du Xian (Pork & Bamboo Shoot Stew) | s4 | 唯一源复制 | s3 | S2补入 |
| 1175 | Yangcheng Lake Hairy Crabs | s1 | 无正确图待来源 |  |  |
| 1175 | Yangcheng Lake Hairy Crabs | s2 | 无正确图待来源 |  | S2补入 |
| 1175 | Yangcheng Lake Hairy Crabs | s3 | 无正确图待来源 |  |  |
| 1176 | Yangzhi Ganlu Mango Dessert | s1 | 无正确图待来源 |  |  |
| 1176 | Yangzhi Ganlu Mango Dessert | s2 | 无正确图待来源 |  |  |
| 1176 | Yangzhi Ganlu Mango Dessert | s3 | 无正确图待来源 |  | S2补入 |
| 1176 | Yangzhi Ganlu Mango Dessert | s4 | 无正确图待来源 |  |  |
| 1176 | Yangzhi Ganlu Mango Dessert | s5 | 无正确图待来源 |  | S2补入 |
| 1177 | Yangzhou Dry Mixed Noodles | s1 | 无正确图待来源 |  |  |
| 1177 | Yangzhou Dry Mixed Noodles | s2 | 无正确图待来源 |  |  |
| 1177 | Yangzhou Dry Mixed Noodles | s4 | 无正确图待来源 |  | S2补入 |
| 1178 | Yangzhou Fried Rice | s1 | 无正确图待来源 |  |  |
| 1178 | Yangzhou Fried Rice | s2 | 唯一源复制 | s4 | S2补入 |
| 1178 | Yangzhou Fried Rice | s3 | 无正确图待来源 |  |  |
| 1178 | Yangzhou Fried Rice | s4 | 无正确图待来源 |  | S2补入 |
| 1178 | Yangzhou Fried Rice | s5 | 无正确图待来源 |  | S2补入 |
| 1179 | Yangzhou Scalded Tofu Shreds | s1 | 不动 |  |  |
| 1179 | Yangzhou Scalded Tofu Shreds | s2 | 无正确图待来源 |  | S2补入 |
| 1179 | Yangzhou Scalded Tofu Shreds | s3 | 唯一源复制 | s2 | S2补入 |
| 1179 | Yangzhou Scalded Tofu Shreds | s4 | 无正确图待来源 |  |  |
| 1180 | Ye Er Ba (Leaf-Wrapped Rice Cake) | s1 | 无正确图待来源 |  |  |
| 1180 | Ye Er Ba (Leaf-Wrapped Rice Cake) | s2 | 无正确图待来源 |  |  |
| 1180 | Ye Er Ba (Leaf-Wrapped Rice Cake) | s3 | 无正确图待来源 |  |  |
| 1180 | Ye Er Ba (Leaf-Wrapped Rice Cake) | s4 | 无正确图待来源 |  |  |
| 1180 | Ye Er Ba (Leaf-Wrapped Rice Cake) | s5 | 无正确图待来源 |  |  |
| 1183 | Yibin Ranmian (Dry-Tossed Noodles) | s1 | 无正确图待来源 |  |  |
| 1183 | Yibin Ranmian (Dry-Tossed Noodles) | s2 | 无正确图待来源 |  |  |
| 1183 | Yibin Ranmian (Dry-Tossed Noodles) | s3 | 无正确图待来源 |  |  |
| 1183 | Yibin Ranmian (Dry-Tossed Noodles) | s4 | 无正确图待来源 |  |  |
| 1183 | Yibin Ranmian (Dry-Tossed Noodles) | s5 | 无正确图待来源 |  |  |
| 1185 | Yizi Rice Cake | s1 | 无正确图待来源 |  |  |
| 1185 | Yizi Rice Cake | s3 | 无正确图待来源 |  |  |
| 1185 | Yizi Rice Cake | s4 | 无正确图待来源 |  |  |
| 1185 | Yizi Rice Cake | s5 | 无正确图待来源 |  |  |
| 1186 | Yogurt Glutinous Rice Dumpling | s2 | 无正确图待来源 |  | S2补入 |
| 1186 | Yogurt Glutinous Rice Dumpling | s3 | 唯一源复制 | s2 | S2补入 |
| 1186 | Yogurt Glutinous Rice Dumpling | s4 | 不动 |  |  |
| 1188 | Yongzhou Duck Blood Stir-Fry | s2 | 唯一源复制 | s3 | S2补入 |
| 1188 | Yongzhou Duck Blood Stir-Fry | s3 | 无正确图待来源 |  | S2补入 |
| 1189 | You Ta Zi | s3 | 不动 |  |  |
| 1189 | You Ta Zi | s4 | 无正确图待来源 |  | S2补入 |
| 1189 | You Ta Zi | s5 | 无正确图待来源 |  | S2补入 |
| 1190 | You Tiao | s2 | 无正确图待来源 |  |  |
| 1190 | You Tiao | s3 | 无正确图待来源 |  |  |
| 1191 | Yunnan Bean-Steamed Rice | s1 | 无正确图待来源 |  | S2补入 |
| 1191 | Yunnan Bean-Steamed Rice | s2 | 无正确图待来源 |  |  |
| 1191 | Yunnan Bean-Steamed Rice | s3 | 无正确图待来源 |  |  |
| 1191 | Yunnan Bean-Steamed Rice | s4 | 无正确图待来源 |  |  |
| 1191 | Yunnan Bean-Steamed Rice | s5 | 无正确图待来源 |  |  |
| 1192 | Yunnan Black Three Minced Delicacy | s3 | 无正确图待来源 |  | S2补入 |
| 1193 | Yunnan Dipping Sauce Tilapia | s1 | 无正确图待来源 |  |  |
| 1193 | Yunnan Dipping Sauce Tilapia | s2 | 无正确图待来源 |  |  |
| 1193 | Yunnan Dipping Sauce Tilapia | s3 | 无正确图待来源 |  |  |
| 1193 | Yunnan Dipping Sauce Tilapia | s4 | 无正确图待来源 |  |  |
| 1193 | Yunnan Dipping Sauce Tilapia | s5 | 无正确图待来源 |  |  |
| 1193 | Yunnan Dipping Sauce Tilapia | s6 | 无正确图待来源 |  | S2补入 |
| 1194 | Yunnan Dried Beef | s1 | 无正确图待来源 |  | S2补入 |
| 1194 | Yunnan Dried Beef | s2 | 无正确图待来源 |  |  |
| 1194 | Yunnan Dried Beef | s3 | 无正确图待来源 |  | S2补入 |
| 1194 | Yunnan Dried Beef | s4 | 无正确图待来源 |  | S2补入 |
| 1194 | Yunnan Dried Beef | s5 | 无正确图待来源 |  | S2补入 |
| 1195 | Yunnan Grilled Rice Cakes | s1 | 无正确图待来源 |  |  |
| 1195 | Yunnan Grilled Rice Cakes | s2 | 无正确图待来源 |  |  |
| 1195 | Yunnan Grilled Rice Cakes | s3 | 无正确图待来源 |  |  |
| 1196 | Yunnan Milk Fan (Rushan) | s1 | 无正确图待来源 |  |  |
| 1196 | Yunnan Milk Fan (Rushan) | s2 | 无正确图待来源 |  |  |
| 1196 | Yunnan Milk Fan (Rushan) | s3 | 无正确图待来源 |  |  |
| 1196 | Yunnan Milk Fan (Rushan) | s4 | 无正确图待来源 |  |  |
| 1196 | Yunnan Milk Fan (Rushan) | s5 | 无正确图待来源 |  |  |
| 1197 | Yunnan Pea Jelly | s2 | 无正确图待来源 |  |  |
| 1197 | Yunnan Pea Jelly | s3 | 无正确图待来源 |  |  |
| 1198 | Yunnan Pineapple Rice | s1 | 无正确图待来源 |  |  |
| 1198 | Yunnan Pineapple Rice | s3 | 无正确图待来源 |  | S2补入 |
| 1198 | Yunnan Pineapple Rice | s4 | 无正确图待来源 |  | S2补入 |
| 1198 | Yunnan Pineapple Rice | s5 | 唯一源复制 | s4 | S2补入 |
| 1199 | Yunnan Rescue Bread with Sour Soup | s1 | 无正确图待来源 |  |  |
| 1199 | Yunnan Rescue Bread with Sour Soup | s2 | 唯一源复制 | s3 | S2补入 |
| 1199 | Yunnan Rescue Bread with Sour Soup | s3 | 唯一源复制 | s4 | S2补入 |
| 1199 | Yunnan Rescue Bread with Sour Soup | s4 | 唯一源复制 | s5 | S2补入 |
| 1199 | Yunnan Rescue Bread with Sour Soup | s5 | 无正确图待来源 |  | S2补入 |
| 1200 | Yunnan Rose Petal Pastry | s1 | 唯一源复制 | s4 | S2补入 |
| 1200 | Yunnan Rose Petal Pastry | s3 | 无正确图待来源 |  | S2补入 |
| 1200 | Yunnan Rose Petal Pastry | s4 | 无正确图待来源 |  | S2补入 |
| 1201 | Yunnan Small Pot Rice Noodles | s1 | 无正确图待来源 |  |  |
| 1201 | Yunnan Small Pot Rice Noodles | s2 | 唯一源复制 | s3 | S2补入 |
| 1201 | Yunnan Small Pot Rice Noodles | s3 | 无正确图待来源 |  | S2补入 |
| 1203 | Yunnan Wild Mushroom Hot Pot | s1 | 无正确图待来源 |  |  |
| 1203 | Yunnan Wild Mushroom Hot Pot | s2 | 无正确图待来源 |  |  |
| 1203 | Yunnan Wild Mushroom Hot Pot | s3 | 不动 |  |  |
| 1203 | Yunnan Wild Mushroom Hot Pot | s4 | 无正确图待来源 |  |  |
| 1203 | Yunnan Wild Mushroom Hot Pot | s5 | 无正确图待来源 |  |  |
| 1204 | Yuxiang Eggplant | s4 | 无正确图待来源 |  |  |
| 1204 | Yuxiang Eggplant | s5 | 唯一源复制 | s6 | S2补入 |
| 1204 | Yuxiang Eggplant | s6 | 无正确图待来源 |  | S2补入 |
| 1205 | Yuxiang Eggplant Patties | s1 | 无正确图待来源 |  |  |
| 1205 | Yuxiang Eggplant Patties | s2 | 无正确图待来源 |  | S2补入 |
| 1205 | Yuxiang Eggplant Patties | s3 | 唯一源复制 | s2 | S2补入 |
| 1205 | Yuxiang Eggplant Patties | s4 | 无正确图待来源 |  |  |
| 1205 | Yuxiang Eggplant Patties | s5 | 唯一源复制 | s3 | S2补入 |
| 1205 | Yuxiang Eggplant Patties | s6 | 无正确图待来源 |  | S2补入 |
| 1206 | Yu Xiang Rou Si | s6 | 无正确图待来源 |  |  |
| 1207 | Zha Jiang Mian | s1 | 无正确图待来源 |  |  |
| 1207 | Zha Jiang Mian | s2 | 唯一源复制 | s3 | S2补入 |
| 1207 | Zha Jiang Mian | s3 | 无正确图待来源 |  | S2补入 |
| 1207 | Zha Jiang Mian | s4 | 不动 |  |  |
| 1207 | Zha Jiang Mian | s5 | 唯一源复制 | s6 | S2补入 |
| 1207 | Zha Jiang Mian | s6 | 无正确图待来源 |  | S2补入 |
| 1208 | Zhān Dōubāo (Sticky Bean Dumplings) | s1 | 无正确图待来源 |  |  |
| 1208 | Zhān Dōubāo (Sticky Bean Dumplings) | s2 | 无正确图待来源 |  |  |
| 1208 | Zhān Dōubāo (Sticky Bean Dumplings) | s3 | 无正确图待来源 |  |  |
| 1208 | Zhān Dōubāo (Sticky Bean Dumplings) | s4 | 无正确图待来源 |  |  |
| 1208 | Zhān Dōubāo (Sticky Bean Dumplings) | s5 | 无正确图待来源 |  |  |
| 1208 | Zhān Dōubāo (Sticky Bean Dumplings) | s6 | 无正确图待来源 |  |  |
| 1209 | Zhang Fei Spiced Beef | s1 | 不动 |  |  |
| 1209 | Zhang Fei Spiced Beef | s2 | 无正确图待来源 |  |  |
| 1209 | Zhang Fei Spiced Beef | s3 | 无正确图待来源 |  |  |
| 1209 | Zhang Fei Spiced Beef | s4 | 无正确图待来源 |  |  |
| 1210 | Zhenjiang Preserved Pork Terrine | s2 | 无正确图待来源 |  |  |
| 1211 | Zhong Dumplings | s1 | 唯一源复制 | s2 | S2补入 |
| 1211 | Zhong Dumplings | s2 | 无正确图待来源 |  | S2补入 |
| 1211 | Zhong Dumplings | s3 | 唯一源复制 | s1 | S2补入 |
| 1211 | Zhong Dumplings | s4 | 无正确图待来源 |  | S2补入 |
| 1211 | Zhong Dumplings | s5 | 无正确图待来源 |  |  |
| 1211 | Zhong Dumplings | s6 | 无正确图待来源 |  | S2补入 |
| 1212 | Zhonghe Medicinal Bird Soup | s1 | 无正确图待来源 |  |  |
| 1212 | Zhonghe Medicinal Bird Soup | s2 | 无正确图待来源 |  |  |
| 1213 | Zhou Hei Ya Spiced Duck | s1 | 无正确图待来源 |  |  |
| 1213 | Zhou Hei Ya Spiced Duck | s2 | 无正确图待来源 |  | S2补入 |
| 1213 | Zhou Hei Ya Spiced Duck | s3 | 无正确图待来源 |  |  |
| 1213 | Zhou Hei Ya Spiced Duck | s4 | 无正确图待来源 |  |  |
| 1214 | Zhoucun Crispy Sesame Cake | s1 | 不动 |  |  |
| 1214 | Zhoucun Crispy Sesame Cake | s2 | 唯一源复制 | s4 | S2补入 |
| 1214 | Zhoucun Crispy Sesame Cake | s3 | 无正确图待来源 |  | S2补入 |
| 1214 | Zhoucun Crispy Sesame Cake | s4 | 唯一源复制 | s5 | S2补入 |
| 1214 | Zhoucun Crispy Sesame Cake | s5 | 无正确图待来源 |  | S2补入 |
| 1215 | Zucchini and Egg Pancake | s3 | 不动 |  |  |
| 1216 | Zunyi Mutton Rice Noodles | s1 | 无正确图待来源 |  |  |
| 1216 | Zunyi Mutton Rice Noodles | s2 | 无正确图待来源 |  |  |
| 1216 | Zunyi Mutton Rice Noodles | s3 | 无正确图待来源 |  |  |
| 1216 | Zunyi Mutton Rice Noodles | s4 | 无正确图待来源 |  | S2补入 |
