import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../l10n/zh_annotation.dart';
import '../services/share_service.dart';
import '../../data/affiliate_catalog.dart';

/// 菜谱详情页的增长区块（INBOX v63 改 1/3/4/5/6）。
///
/// 集中放在一个文件里，避免把 72KB 的详情页再撑大；详情页只负责插入位置。

/// 改 4：显式的一键分享入口 + ManyChat 关键词提示。
/// 顶栏的分享图标保留，但正文里再给一个看得见的按钮，降低分享门槛。
class RecipeShareCta extends StatelessWidget {
  final VoidCallback onShare;
  const RecipeShareCta({super.key, required this.onShare});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: onShare,
            icon: const Icon(Icons.ios_share, size: 18),
            label: Text(zx('Share this dish', '分享这道菜')),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          zx(
            'Want it in a DM? Comment “recipe” on our posts and we will send this link to you.',
            '想要私信版？在我们的帖子下评论 “recipe”，我们会把这条链接发给你。',
          ),
          style: theme.textTheme.bodySmall?.copyWith(color: theme.hintColor),
        ),
      ],
    );
  }
}

/// 改 5：把「照着做还是失败」的技法页挂到每道菜旁边。
class TechniqueFixLink extends StatelessWidget {
  const TechniqueFixLink({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => context.push('/why-it-fails'),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(Icons.troubleshoot, color: theme.colorScheme.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      zx('It didn\'t look like the photo?', '成品不像照片？'),
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      zx(
                        'Search the symptom, fix one variable at a time.',
                        '按症状搜索，一次只改一个变量。',
                      ),
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}

/// 改 3：免费菜全文读完后出现 Pro 引导。
/// 只在非付费菜上出现；不在菜谱开头挡内容。
class FreeRecipeUpgradeHook extends StatelessWidget {
  const FreeRecipeUpgradeHook({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            zx('That is the whole recipe — free, forever.', '整道菜谱都在这，永久免费。'),
            style: theme.textTheme.titleSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            zx(
              'Pro adds the precision layer: exact gram tolerances, heat-by-second cues, step videos and failure fixes — plus all 1,216 recipes.',
              'Pro 加的是"精确"这一层：克数容错、按秒的火候提示、分步视频、失败排查，以及全部 1,216 道菜。',
            ),
            style: theme.textTheme.bodySmall?.copyWith(height: 1.45),
          ),
          const SizedBox(height: 12),
          FilledButton.tonal(
            onPressed: () => context.push('/pro'),
            child: Text(zx('See what Pro adds', '看看 Pro 多什么')),
          ),
        ],
      ),
    );
  }
}

/// 改 6：每道菜旁的带货条。
/// 系统浏览器新标签打开，App 内不嵌 Amazon 页面。
class AffiliateStrip extends StatelessWidget {
  const AffiliateStrip({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.shopping_bag_outlined,
                size: 18, color: theme.colorScheme.primary),
            const SizedBox(width: 6),
            Text(zx('Gear for this dish', '这道菜的锅具/调料'),
                style: theme.textTheme.titleSmall),
          ],
        ),
        const SizedBox(height: 8),
        ...kAffiliateProducts.map(
          (p) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: () => ShareService.open(p.url),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    border: Border.all(color: theme.colorScheme.outlineVariant),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(p.name,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600, fontSize: 13)),
                            Text(p.why,
                                style: theme.textTheme.bodySmall
                                    ?.copyWith(color: theme.hintColor)),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(Icons.open_in_new,
                          size: 18, color: theme.colorScheme.primary),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        Text(
          zx(
            'Affiliate links open in your browser. We may earn a commission; the price you pay does not change.',
            '联盟链接会在系统浏览器打开。我们可能获得佣金，你的购买价格不变。',
          ),
          style: theme.textTheme.bodySmall?.copyWith(color: theme.hintColor),
        ),
      ],
    );
  }
}
