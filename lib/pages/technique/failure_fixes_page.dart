import 'package:flutter/material.dart';

import '../../core/l10n/zh_annotation.dart';

/// 「为什么照着做还是失败」技法内容（INBOX v63 改 5）。
///
/// 把最常见的失败拆成可搜索的独立场景，每个场景给一条感官化的自检线索
/// 和一条可执行的修正动作。内容先内置在客户端，等审计达标后再决定是否
/// 接后端 CMS。
class FailureFixesPage extends StatefulWidget {
  const FailureFixesPage({super.key});

  @override
  State<FailureFixesPage> createState() => _FailureFixesPageState();
}

class _FailureFixesPageState extends State<FailureFixesPage> {
  final _controller = TextEditingController();
  String _q = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  static const _fixes = <(String, String, String, String)>[
    (
      'Stir-fry came out steamed, not seared',
      '炒菜出水、没有锅气',
      'The pan was crowded, so the food released water faster than the wok could drive it off.',
      'Heat the wok until a drop of water skates, then cook in two batches and keep the food moving.',
    ),
    (
      'Meat turned out tough',
      '肉又老又柴',
      'You sliced with the grain, so every bite is a bundle of long muscle fibers.',
      'Freeze 20 minutes, slice across the grain, then velvet with cornstarch and a little water.',
    ),
    (
      'Sauce tastes only salty',
      '酱汁只有咸味',
      'Soy sauce went in early and reduced, concentrating salt without building aroma.',
      'Bloom aromatics first, add soy at the end, then balance with sugar and a few drops of vinegar.',
    ),
    (
      'Dish tastes flat',
      '菜寡淡、不香',
      'Aromatics were added to cold oil instead of blooming in hot oil.',
      'Wait for the oil to shimmer, add ginger/garlic/scallion for 10–15 seconds, then add the main ingredient.',
    ),
    (
      'Chicken breast is dry',
      '鸡胸肉发干',
      'It stayed on the heat past 74°C/165°F while you waited for color.',
      'Slice thin, velvet with cornstarch, and pull it at 71°C/160°F — carryover finishes the job.',
    ),
    (
      'Tofu fell apart',
      '豆腐碎成渣',
      'Soft tofu was stirred like meat instead of being pushed from underneath.',
      'Press firm tofu 15 minutes, sear one side undisturbed, then turn with a spatula — never stir.',
    ),
    (
      'Noodles stuck together',
      '面条粘成一坨',
      'Starch was left on the noodles and they were not tossed with oil after draining.',
      'Use a big pot of water, rinse briefly, drain hard, then toss with a teaspoon of oil.',
    ),
    (
      'Fried rice is mushy',
      '炒饭黏成一团',
      'Fresh rice carries too much surface moisture; it steams before it fries.',
      'Use day-old rice, break up clumps by hand, and dry it in the fridge uncovered for 30 minutes.',
    ),
    (
      'Vegetables lost their crunch',
      '青菜不脆',
      'They sat in residual heat after blanching instead of stopping the cooking.',
      'Blanch 20–40 seconds, move straight to ice water, drain completely, then stir-fry on high heat.',
    ),
    (
      'Fish smells muddy',
      '鱼有土腥味',
      'The fish was not dried, so the skin steamed and the aromatics could not cling.',
      'Pat bone-dry, rub with ginger-scallion water, score the skin, and sear skin-side down first.',
    ),
    (
      'Dumplings burst in the pot',
      '饺子煮破',
      'The filling was over-portioned and the water boiled too hard.',
      'Leave a thumb-width rim, seal with pleats, and keep the water at a gentle simmer — add cold water twice.',
    ),
    (
      'Color came out pale',
      '颜色发白、不上色',
      'Light soy was used where dark soy was needed, or the sugar was never caramelized.',
      'Use dark soy for color, light soy for salt; caramelize sugar first when the dish calls for red-braise.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final q = _q.trim().toLowerCase();
    final visible = q.isEmpty
        ? _fixes
        : _fixes
            .where((f) => '${f.$1} ${f.$2} ${f.$3} ${f.$4}'
                .toLowerCase()
                .contains(q))
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(zx('Why it still fails', '为什么照着做还是失败')),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          Text(
            zx(
              'I followed every step. It still didn\'t look like the photo. I don\'t know what went wrong.',
              '每一步都照做了，成品还是不像照片，我也不知道哪一步错了。',
            ),
            style: theme.textTheme.titleSmall?.copyWith(height: 1.45),
          ),
          const SizedBox(height: 4),
          Text(
            zx(
              'Search by what you see — soggy, tough, pale, broken — then fix that one variable.',
              '按你看到的现象搜 —— 出水、发柴、发白、碎掉 —— 一次只改一个变量。',
            ),
            style: theme.textTheme.bodySmall?.copyWith(color: theme.hintColor),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _controller,
            onChanged: (v) => setState(() => _q = v),
            decoration: InputDecoration(
              hintText: zx('Search symptoms…', '搜索症状…'),
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              suffixIcon: _q.isEmpty
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _controller.clear();
                        setState(() => _q = '');
                      },
                    ),
            ),
          ),
          const SizedBox(height: 16),
          if (visible.isEmpty)
            Padding(
              padding: const EdgeInsets.all(24),
              child: Center(
                child: Text(zx('No matching symptom yet.', '暂时没有匹配的症状。')),
              ),
            )
          else
            ...visible.map(
              (f) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest
                        .withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(f.$1,
                          style: const TextStyle(fontWeight: FontWeight.w700)),
                      Text(f.$2, style: theme.textTheme.bodySmall),
                      const SizedBox(height: 8),
                      Text(f.$3, style: theme.textTheme.bodyMedium),
                      const SizedBox(height: 6),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.build_circle_outlined,
                              size: 18, color: theme.colorScheme.primary),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(f.$4,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
