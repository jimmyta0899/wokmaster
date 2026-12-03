import 'package:flutter/material.dart';

import '../l10n/zh_annotation.dart';

/// Pro 价值页（INBOX v63 改 2）。
///
/// 定位从「更多菜谱」改成「技法体系 + 体验层」：
/// - 200 道免费菜保留全文可读，不锁菜谱本身；
/// - Pro 卖精确克数、火候秒数、分步视频、失败排查；
/// - 全部 1,216 道菜是附带的，不是唯一卖点。
///
/// 注意：这里只做价值说明，不做真实扣款。结账入口在评审通过前保持关闭，
/// 避免用未上线的价格对用户产生误导。
class ProPage extends StatelessWidget {
  const ProPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(zx('WokMaster Pro', 'WokMaster Pro'))),
      body: const ProContent(),
    );
  }
}

class ProContent extends StatelessWidget {
  const ProContent({super.key});

  static const _features = <(IconData, String, String)>[
    (
      Icons.local_fire_department_outlined,
      'Stove & pan matched heat',
      '火候按你的灶具/锅具改',
    ),
    (
      Icons.straighten,
      'Exact grams and tolerances',
      '精确克数与容错区间',
    ),
    (
      Icons.calculate_outlined,
      'Serving math that scales',
      '份量换算自动算',
    ),
    (
      Icons.play_circle_outline,
      'Step videos for hard moves',
      '关键动作分步视频',
    ),
    (
      Icons.troubleshoot,
      'Failure fixes, by symptom',
      '按症状排查失败原因',
    ),
    (
      Icons.menu_book_outlined,
      'All 1,216 recipes',
      '全部 1,216 道菜',
    ),
  ];

  static const _plans = <(String, String, String, bool)>[
    ('Monthly', '\$6.99', 'per month', false),
    ('Annual', '\$49.99', 'per year · best value', true),
    ('First year', '\$29.99', 'intro price', false),
    ('Lifetime', '\$149.99', 'one payment', false),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Icon(Icons.workspace_premium,
                    color: theme.colorScheme.primary, size: 26),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    zx('A technique system, not a bigger recipe pile',
                        '卖技法体系，不是更大的菜谱堆'),
                    style: theme.textTheme.titleLarge
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              zx(
                'Everything below is matched to your stove, pans and serving size.',
                '下面每一项都按你的灶具、锅具和份量来适配。',
              ),
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: theme.hintColor, height: 1.45),
            ),
            const SizedBox(height: 16),
            ..._features.map(
              (f) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(f.$1, size: 20, color: theme.colorScheme.primary),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(f.$2,
                              style: const TextStyle(fontWeight: FontWeight.w600)),
                          Text(f.$3, style: theme.textTheme.bodySmall),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 6),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.colorScheme.tertiaryContainer.withValues(alpha: 0.55),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                zx(
                  '200 free recipes stay fully readable — every step, every ingredient. Pro only adds the precision layer.',
                  '200 道免费菜全文可读 —— 每一步、每样配料都开放；Pro 只加"精确"这一层。',
                ),
                style: theme.textTheme.bodySmall?.copyWith(height: 1.45),
              ),
            ),
            const SizedBox(height: 18),
            Text(zx('Planned pricing', '拟定价格'),
                style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            ..._plans.map(
              (p) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: p.$4
                        ? theme.colorScheme.primaryContainer.withValues(alpha: 0.65)
                        : theme.colorScheme.surfaceContainerHighest
                            .withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(p.$1,
                            style: const TextStyle(fontWeight: FontWeight.w600)),
                      ),
                      Text(p.$2,
                          style: theme.textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w700)),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(p.$3,
                            textAlign: TextAlign.right,
                            style: theme.textTheme.bodySmall),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              zx(
                'Family 5 / student pricing is planned but not shown here. Checkout stays closed until review passes.',
                '家庭 5 人 / 学生价在规划中，本页不展示；评审通过前不开放结账。',
              ),
              style: theme.textTheme.bodySmall?.copyWith(color: theme.hintColor),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(zx(
                        'Pro checkout is not live yet — this build is for review.',
                        'Pro 结账尚未上线 —— 当前构建仅供评审。',
                      )),
                    ),
                  );
                },
                child: Text(zx('Pro is coming after review', '评审后开放 Pro')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
