# WokMaster 首批 20 道「图菜不符」审计报告

数据范围：已发布菜谱按 slug 升序的前 20 道（`abalone-rice` 至 `anhui-style-stuffed-duck-feet`），共 73 个步骤图。
工作表：`worksheet_0.json`；图片本地目录：`img/`；证据列给出原始图片 URL，对应本地文件见工作表 `image_local_path`。
判定只针对「图片内容是否与步骤文字对应」。描述均来自实际查看图片；看不到图/下载失败一律不猜。

| 菜名 | 步骤号 | 步骤文字（截断 80 字符） | 图片上画的是什么 | 是否符合 | 证据 |
| --- | --- | --- | --- | --- | --- |
| Abalone Rice | 1 | Scrub the black membrane off the abalone skirt with a brush. Remove the abalone … | 不锈钢盆里放着数只已去壳的鲍鱼，黄色鲍鱼肝/肉外露，处于清洗处理阶段 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/abalone-rice/s1.jpg |
| Abalone Rice | 2 | Cook 150g of rice, transfer it to a bowl, and press it down firmly. | 青花瓷盘上摆着十几个已切十字花刀的生鲍鱼，画面里没有米饭；冲突点：文字为“Cook 150g of rice, transfer it to a bo…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/abalone-rice/s2.jpg |
| Abalone Rice | 3 | Add 200ml of broth to a pot. Add ginger slices, 15ml oyster sauce, 5ml dark soy … | 白碗中盛有深色酱汁，中间堆着一堆白糖，像调味料混合 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/abalone-rice/s3.jpg |
| Abalone Rice | 4 | Add the abalone and simmer on low heat for 8 minutes. Remove and place on top of… | 炒锅中鲍鱼与姜片在浅色液体里冒泡沫，正在小火煮制 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/abalone-rice/s4.jpg |
| Abalone Rice | 5 | Add 10g of cornstarch mixed with water to the sauce to thicken it lightly, cooki… | 青花碗里堆放着白色粉末，像淀粉/生粉 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/abalone-rice/s5.jpg |
| Abalone Rice | 6 | Pour the abalone sauce over the abalone and rice. Garnish with green onions. | 炒锅内壁只剩深色酱汁残影和少量泡沫，没有鲍鱼、米饭或葱花；冲突点：文字为“Pour the abalone sauce over the abalon…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/abalone-rice/s6.jpg |
| Ai Wo Wo (Steamed Glutinous Rice Ball) | 1 | Wash 200g glutinous rice and soak in water for 4 hours. | 手指上捏着几粒白色米粒，旁边袋子里是未浸泡的白米 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/ai-wo-wo-rice-ball/s1.jpg |
| Ai Wo Wo (Steamed Glutinous Rice Ball) | 2 | Steam the soaked 200g of glutinous rice over high heat until cooked. Remove and … | 不锈钢盆里分放着黑芝麻、白芝麻、白糖和碎坚果馅料，没有蒸糯米饭；冲突点：文字为“Steam the soaked 200g of glutinous ric…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/ai-wo-wo-rice-ball/s2.jpg |
| Ai Wo Wo (Steamed Glutinous Rice Ball) | 3 | Chop 30g walnuts finely. Toast sesame seeds until fragrant. Mix with 30g sugar a… | 木案板上只放着一块白色湿布/纱布，未见核桃碎、芝麻或豆沙馅；冲突点：文字为“Chop 30g walnuts finely. Toast sesame …”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/ai-wo-wo-rice-ball/s3.jpg |
| Ai Wo Wo (Steamed Glutinous Rice Ball) | 4 | Spread 80g of cooked glutinous rice flour on a cutting board for coating. | 手掌上托着压扁的白色糯米团并放上馅料，周围有已搓好的团子；冲突点：文字为“Spread 80g of cooked glutinous rice fl…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/ai-wo-wo-rice-ball/s4.jpg |
| Ai Wo Wo (Steamed Glutinous Rice Ball) | 5 | Take a portion of the steamed glutinous rice (from the 200g batch), roll it into… | 手拿白色糯米球靠近一碗白色粉，烤盘里已有多个圆球 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/ai-wo-wo-rice-ball/s5.jpg |
| Ai Wo Wo (Steamed Glutinous Rice Ball) | 6 | Pinch the opening shut, roll into a ball, and coat evenly in the 80g of cooked g… | 盘中摆着裹白色粉的糯米球，点红点，切开一个露出黑芝麻豆沙馅 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/ai-wo-wo-rice-ball/s6.jpg |
| Air-Fried Pork Belly | 1 | Cut pork belly into thick slices. Add 20ml light soy sauce, 15ml cooking wine, 1… | 碗中五花肉块裹满辣椒粉、胡椒和芝麻等香料，正在腌制 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fried-pork-belly/s1.jpg |
| Air-Fried Pork Belly | 2 | Preheat the air fryer at 180°C for 3 minutes. Lay the meat slices in the fryer b… | 空气炸锅炸篮里铺锡纸并放满紫洋葱圈，没有肉片；冲突点：文字为“Preheat the air fryer at 180°C for 3 m…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fried-pork-belly/s2.jpg |
| Air-Fried Pork Belly | 3 | Roast at 180°C for 12 minutes. Flip the meat and roast for another 6 minutes to … | 炸篮锡纸上铺着调味肉块、蒜瓣和土豆块，处于烤制中 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fried-pork-belly/s3.jpg |
| Air-Fried Pork Belly | 4 | Serve and eat while hot. | 炸篮中是烤好的肉块、土豆和蒜瓣，撒了葱花，呈成品状 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fried-pork-belly/s4.jpg |
| Air Fryer Char Siu (BBQ Pork) | 1 | Preheat air fryer to 375°F for 3 minutes. 空气炸锅预热至 375°F。 | 盘中是生猪肉片，勺子正舀深色腌料浇在肉上，并非预热设备；冲突点：文字为“Preheat air fryer to 375°F for 3 minut…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-char-siu/s1.jpg |
| Air Fryer Char Siu (BBQ Pork) | 2 | Cook in the air fryer until golden. 炸至金黄。 | 碗中仍是生猪肉片与酱汁、葱段，筷子在拌，未见炸至金黄；冲突点：文字为“Cook in the air fryer until golden. 炸至…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-char-siu/s2.jpg |
| Air Fryer Char Siu (BBQ Pork) | 3 | Rest 2 minutes and serve. 静置 2 分钟即可上桌。 | 白盘中是切片的叉烧肉，撒白芝麻并配芦笋，是装盘成品 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-char-siu/s3.jpg |
| Air Fryer Chicken Wings | 1 | Preheat air fryer to 380°F for 3 minutes. 空气炸锅预热至 380°F。 | 碗中生鸡翅浸在深色腌料里，带辣椒碎，不是空气炸锅预热；冲突点：文字为“Preheat air fryer to 380°F for 3 minut…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-chicken-wings/s1.jpg |
| Air Fryer Chicken Wings | 2 | Cook in the air fryer until golden. 炸至金黄。 | 炸篮里是烤至金黄的鸡翅，表面有辣椒碎 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-chicken-wings/s2.jpg |
| Air Fryer Chicken Wings | 3 | Rest 2 minutes and serve. 静置 2 分钟即可上桌。 | 金属盘中盛着烤好的金黄色鸡翅，是成品装盘 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-chicken-wings/s3.jpg |
| Air Fryer General Tso's Chicken | 1 | Preheat air fryer to 400°F for 3 minutes. 空气炸锅预热至 400°F。 | 绿色碗里是浑浊淀粉水和戴蓝色手套的手，不是预热空气炸锅；冲突点：文字为“Preheat air fryer to 400°F for 3 minut…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-general-tso/s1.jpg |
| Air Fryer General Tso's Chicken | 2 | Cook in the air fryer until golden. 炸至金黄。 | 炸篮里是四片裹满白色干粉的生肉排，尚未烤至金黄；冲突点：文字为“Cook in the air fryer until golden. 炸至…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-general-tso/s2.jpg |
| Air Fryer General Tso's Chicken | 3 | Rest 2 minutes and serve. 静置 2 分钟即可上桌。 | 炒锅里是胡萝卜丝、葱姜丝等蔬菜在清水中煮，不是静置上菜；冲突点：文字为“Rest 2 minutes and serve. 静置 2 分钟即可上桌。”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-general-tso/s3.jpg |
| Air Fryer Dry-Fried Green Beans | 1 | Preheat air fryer to 400°F for 3 minutes. 空气炸锅预热至 400°F。 | 案板上一碗深色梅干菜、一碗生肉馅加酱油香料，不是预热空气炸锅；冲突点：文字为“Preheat air fryer to 400°F for 3 minut…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-green-beans/s1.jpg |
| Air Fryer Dry-Fried Green Beans | 2 | Cook in the air fryer until golden. 炸至金黄。 | 不锈钢盆里是炒/烤至虎皮状的四季豆，旁边有肉末、胡萝卜丝和蒜末 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-green-beans/s2.jpg |
| Air Fryer Dry-Fried Green Beans | 3 | Rest 2 minutes and serve. 静置 2 分钟即可上桌。 | 炒锅中四季豆与胡萝卜丝、蒜末正在翻炒，不是静置上桌；冲突点：文字为“Rest 2 minutes and serve. 静置 2 分钟即可上桌。”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-green-beans/s3.jpg |
| Air Fryer Chongqing Chili Chicken | 1 | Preheat air fryer to 400°F for 3 minutes. 空气炸锅预热至 400°F。 | 白色案板上是切好的生鸡块，带骨头，不是预热空气炸锅；冲突点：文字为“Preheat air fryer to 400°F for 3 minut…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-laziji/s1.jpg |
| Air Fryer Chongqing Chili Chicken | 2 | Cook in the air fryer until golden. 炸至金黄。 | 盘中分放着干辣椒、花椒、孜然和一碗芝麻，都是生香料；冲突点：文字为“Cook in the air fryer until golden. 炸至…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-laziji/s2.jpg |
| Air Fryer Chongqing Chili Chicken | 3 | Rest 2 minutes and serve. 静置 2 分钟即可上桌。 | 空气炸锅内是已炸好的金黄鸡肉块，呈出锅状态 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-laziji/s3.jpg |
| Air Fryer Roast Duck | 1 | Preheat air fryer to 375°F for 3 minutes. 空气炸锅预热至 375°F。 | 木案板上两只生鸭腿撒了香料粉，不是预热空气炸锅；冲突点：文字为“Preheat air fryer to 375°F for 3 minut…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-roast-duck/s1.jpg |
| Air Fryer Roast Duck | 2 | Cook in the air fryer until golden. 炸至金黄。 | 木案板上两只鸭腿已烤成红棕色，表面油亮 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-roast-duck/s2.jpg |
| Air Fryer Roast Duck | 3 | Rest 2 minutes and serve. 静置 2 分钟即可上桌。 | 白盘中盛两只烤好的酱色鸭腿，是成品状态 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-roast-duck/s3.jpg |
| Air Fryer Roasted Chicken Wings | 1 | Make two cuts on both sides of 500g of chicken wings. Add minced garlic, 30ml of… | 拼图显示生鸡翅表面划刀，以及鸡翅放入玻璃碗，对应改刀腌制 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-roasted-chicken-wings/s1.jpg |
| Air Fryer Roasted Chicken Wings | 2 | Preheat the air fryer to 200°C for 3 minutes. Place the chicken wings skin-side … | 五宫格拼图显示辣椒粉、葱花、淀粉、酱油等加入鸡翅拌匀，不是预热或入篮；冲突点：文字为“Preheat the air fryer to 200°C for 3 m…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-roasted-chicken-wings/s2.jpg |
| Air Fryer Roasted Chicken Wings | 3 | Remove from the air fryer, flip over, and brush with 15g of honey and 10ml of co… | 炸篮里锡纸上放着翻面后的鸡翅，表面油亮呈烤制后状态 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-roasted-chicken-wings/s3.jpg |
| Air Fryer Roasted Chicken Wings | 4 | Let rest for 3 minutes before serving. | 炸篮锡纸上仍是几只烤好的鸡翅，处于炸锅内静置状态 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-roasted-chicken-wings/s4.jpg |
| Air Fryer Roasted Sweet Potato | 1 | Wash and dry 500g sweet potatoes. Select long, thin varieties and do not peel th… | 纸箱里装着套白色泡沫网的长条红薯，未清洗也未切开 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-roasted-sweet-potato/s1.jpg |
| Air Fryer Roasted Sweet Potato | 2 | Preheat the air fryer to 200 degrees for 3 minutes. Place the sweet potatoes in … | 空气炸锅炸篮里两只红薯用锡纸包好，正在烘烤 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-roasted-sweet-potato/s2.jpg |
| Air Fryer Roasted Sweet Potato | 3 | Turn the sweet potatoes over and brush with 10ml cooking oil, then roast for ano… | 花边白盘上放着两条锡纸包红薯，没有翻面或刷油动作；冲突点：文字为“Turn the sweet potatoes over and brush…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-roasted-sweet-potato/s3.jpg |
| Air Fryer Roasted Sweet Potato | 4 | Let them cool slightly before eating, as the interior temperature is very high f… | 锡纸打开后露出烤熟的红薯，橙黄色薯肉可见，是食用前状态 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-roasted-sweet-potato/s4.jpg |
| Air Fryer Shrimp Balls | 1 | Preheat air fryer to 375°F for 3 minutes. 空气炸锅预热至 375°F。 | 不锈钢碗中是去壳虾仁在调味液中，表面有泡沫，不是预热空气炸锅；冲突点：文字为“Preheat air fryer to 375°F for 3 minut…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-shrimp-balls/s1.jpg |
| Air Fryer Shrimp Balls | 2 | Cook in the air fryer until golden. 炸至金黄。 | 青花瓷盘里两只生虾裹满白色淀粉，尚未炸至金黄；冲突点：文字为“Cook in the air fryer until golden. 炸至…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-shrimp-balls/s2.jpg |
| Air Fryer Shrimp Balls | 3 | Rest 2 minutes and serve. 静置 2 分钟即可上桌。 | 碗中是炸好的虾球，上面淋着白色酱汁，是成品 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-shrimp-balls/s3.jpg |
| Air Fryer Shrimp Toast | 1 | Preheat air fryer to 375°F for 3 minutes. 空气炸锅预热至 375°F。 | 吐司片上铺火腿片和大量芝士碎，尚未进入炸锅；冲突点：文字为“Preheat air fryer to 375°F for 3 minut…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-shrimp-toast/s1.jpg |
| Air Fryer Shrimp Toast | 2 | Cook in the air fryer until golden. 炸至金黄。 | 空气炸锅炸篮里一片吐司，芝士已烤化上色并有黄色蛋液 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-shrimp-toast/s2.jpg |
| Air Fryer Shrimp Toast | 3 | Rest 2 minutes and serve. 静置 2 分钟即可上桌。 | 炸篮里仍是烤好的芝士吐司，表面金黄，处于出锅后状态 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-shrimp-toast/s3.jpg |
| Air Fryer Crispy Pork Belly | 1 | Preheat air fryer to 400°F for 3 minutes. 空气炸锅预热至 400°F。 | 白盘中是一大块已卤/烧好的叉烧肉块，切成小块，不是预热；冲突点：文字为“Preheat air fryer to 400°F for 3 minut…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-siu-yuk/s1.jpg |
| Air Fryer Crispy Pork Belly | 2 | Cook in the air fryer until golden. 炸至金黄。 | 炸篮里一大块肉已烤成红棕色、皮起泡，处于烤制中 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-siu-yuk/s2.jpg |
| Air Fryer Crispy Pork Belly | 3 | Rest 2 minutes and serve. 静置 2 分钟即可上桌。 | 木板上码着切块的脆皮烧肉，肥膘分层、皮酥，是成品 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-siu-yuk/s3.jpg |
| Air Fryer Spring Rolls | 1 | Preheat air fryer to 400°F for 3 minutes. 空气炸锅预热至 400°F。 | 空气炸锅机身旁放着一包冷冻春卷包装袋，可见设备与原料 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-spring-rolls/s1.jpg |
| Air Fryer Spring Rolls | 2 | Cook in the air fryer until golden. 炸至金黄。 | 托盘里是多个卷好的生春卷胚，旁边粉红刷子和蛋液，尚未炸金黄；冲突点：文字为“Cook in the air fryer until golden. 炸至…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-spring-rolls/s2.jpg |
| Air Fryer Spring Rolls | 3 | Rest 2 minutes and serve. 静置 2 分钟即可上桌。 | 炸篮里是表面刷蛋液后炸至黄色的春卷，是熟制状态 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-spring-rolls/s3.jpg |
| Air Fryer Sweet & Sour Pork Tenderloin | 1 | Preheat air fryer to 400°F for 3 minutes. 空气炸锅预热至 400°F。 | 盘中是生里脊肉条浸在蛋液腌料中，不是预热空气炸锅；冲突点：文字为“Preheat air fryer to 400°F for 3 minut…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-tangcu-liji/s1.jpg |
| Air Fryer Sweet & Sour Pork Tenderloin | 2 | Cook in the air fryer until golden. 炸至金黄。 | 碗里是裹白色干粉的生肉条，旁边一碗红色酱汁，尚未炸熟；冲突点：文字为“Cook in the air fryer until golden. 炸至…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-tangcu-liji/s2.jpg |
| Air Fryer Sweet & Sour Pork Tenderloin | 3 | Rest 2 minutes and serve. 静置 2 分钟即可上桌。 | 炸篮里是裹红棕色糖醋酱的熟肉条，呈成品状态 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-tangcu-liji/s3.jpg |
| Air Fryer Crispy Wontons | 1 | Preheat air fryer to 375°F for 3 minutes. 空气炸锅预热至 375°F。 | 白案板上铺着切成方形的生馄饨皮，没有空气炸锅预热；冲突点：文字为“Preheat air fryer to 375°F for 3 minut…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-wontons/s1.jpg |
| Air Fryer Crispy Wontons | 2 | Cook in the air fryer until golden. 炸至金黄。 | 馄饨皮上放着蟹棒、芝士、肉末等馅料，正在包制，尚未炸金黄；冲突点：文字为“Cook in the air fryer until golden. 炸至…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-wontons/s2.jpg |
| Air Fryer Crispy Wontons | 3 | Rest 2 minutes and serve. 静置 2 分钟即可上桌。 | 碗中成品馄饨配紫菜、香菜和葱花，是装好的汤馄饨 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/air-fryer-wontons/s3.jpg |
| Almond Paste | 1 | Soak southern almonds and rice separately for 2 hours, then blend them together … | 搅拌机杯中装着杏仁和米的混合液，正在打浆 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/almond-paste/s1.jpg |
| Almond Paste | 2 | Strain the rice slurry and pour it into the pot. | 锅里是白色米浆/杏仁浆，勺子撇取或搅动，呈煮前/煮中状态 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/almond-paste/s2.jpg |
| Almond Paste | 3 | Cook over low heat, stirring constantly, until thick. Add rock sugar and cook un… | 勺子里舀起近乎黑色的浓稠糊状液体，滴入玻璃碗，颜色与白色杏仁糊不符；冲突点：文字为“Cook over low heat, stirring constantl…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/almond-paste/s3.jpg |
| Anhui Rock Fern & Chicken Stew | 1 | Soak 30g of dried rock ear mushrooms in warm water for 2 hours, rinsing repeated… | 砂锅里围着中间圆口摆放切碎的黑色石耳/木耳，是泡发后处理状态 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/anhui-rock-fern-chicken-stew/s1.jpg |
| Anhui Rock Fern & Chicken Stew | 2 | Place chicken pieces in a pot of cold water, add 20ml of cooking wine and ginger… | 白盘里盛着煮熟的鸡块，没有冷水下锅或焯煮动作；冲突点：文字为“Place chicken pieces in a pot of cold …”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/anhui-rock-fern-chicken-stew/s2.jpg |
| Anhui Rock Fern & Chicken Stew | 3 | Add 2000ml of clean water to a clay pot, add chicken pieces, rock ear mushrooms,… | 砂锅里是鸡块和黑色石耳，黄勺正加入白色盐，配料基本对应 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/anhui-rock-fern-chicken-stew/s3.jpg |
| Anhui Rock Fern & Chicken Stew | 4 | Add 4g of salt to season. | 砂锅里是加入调料后的黄褐色鸡汤和鸡块、石耳，呈炖煮状态 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/anhui-rock-fern-chicken-stew/s4.jpg |
| Anhui Rock Fern & Chicken Stew | 5 | Sprinkle with 15g of chopped scallions; serve with the soup and ingredients. | 玻璃碗里是类似馄饨的面食配紫菜香菜汤，看不到鸡块石耳炖汤；冲突点：文字为“Sprinkle with 15g of chopped scallions…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/anhui-rock-fern-chicken-stew/s5.jpg |
| Anhui-Style Stuffed Duck Feet | 1 | Trim the nails from 8 duck web feet and blanch in cold water for 5 minutes. Wash… | 砂锅里是已捆扎的鸭脚、姜片和豆类，旁边有豆瓣酱包装，不是剪甲焯水；冲突点：文字为“Trim the nails from 8 duck web feet an…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/anhui-style-stuffed-duck-feet/s1.jpg |
| Anhui-Style Stuffed Duck Feet | 2 | Cut pork belly, 30g of dried bamboo shoots, and 30g of ham into thin strips. | 砂锅中是鸭脚和深色汤汁，蓝勺加盐，看不到猪肉、笋干、火腿切丝；冲突点：文字为“Cut pork belly, 30g of dried bamboo sh…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/anhui-style-stuffed-duck-feet/s2.jpg |
| Anhui-Style Stuffed Duck Feet | 3 | Stuff the palm of each of the 8 duck web feet with strips of pork, 30g of dried … | 砂锅里深色液体沸腾，带豆类和鸭脚，不是往鸭脚掌内填馅；冲突点：文字为“Stuff the palm of each of the 8 duck w…”，图却是上述内容 | 不符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/anhui-style-stuffed-duck-feet/s3.jpg |
| Anhui-Style Stuffed Duck Feet | 4 | Add ginger, 2 star anise, and seasonings to a pot. Add water and bring to a boil… | 燃气灶蓝火正加热砂锅底部，对应加水煮开的加热步骤 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/anhui-style-stuffed-duck-feet/s4.jpg |
| Anhui-Style Stuffed Duck Feet | 5 | Add the duck feet packages to the pot and braise on low heat for 60 minutes. Tur… | 砂锅里是炖好的鸭脚和豆类，表面撒大量葱段并有两根干辣椒，呈成品 | 符合 | https://jimmyta0899.github.io/wokmaster-steps/steps/anhui-style-stuffed-duck-feet/s5.jpg |

## 统计

- 第一批 20 道，共查看 73 张步骤图（下载成功 73 张，下载失败 0 张）。
- 不符合：34 张。
- 看不到图/看不清：0 张。
- 剩余未审计：1217 - 20 = 1197 道。

## 不符合的典型冲突点

- `abalone-rice` 第 2 步：文字要求蒸饭后把饭压入碗中，图里却是已切花刀的生鲍鱼，没有米饭。
- `air-fryer-general-tso` 第 1/2 步：文字分别是预热和炸至金黄，图里先是淀粉水、后是生裹粉肉片，阶段明显错位。
- `anhui-style-stuffed-duck-feet` 第 2/3 步：文字要求切肉丝/笋丝/火腿丝并填入鸭脚，图里却是砂锅鸭脚汤和沸腾锅，完全不同操作。
