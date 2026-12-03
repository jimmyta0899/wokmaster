import 'dart:async';
import 'dart:convert';
import 'dart:html' as html;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/l10n/zh_annotation.dart';
import '../../core/theme/design_tokens.dart';
import '../../core/utils/time_format.dart';
import '../../core/utils/nutrition.dart';
import '../../core/utils/serving_scaler.dart';
import '../../core/utils/step_media.dart';
import '../../core/services/auth_gate.dart';
import '../../core/widgets/device_hint_card.dart';
import '../../core/widgets/serving_scale_control.dart';
import '../../core/widgets/guest_banner.dart';
import '../../core/widgets/nutrition_card.dart';
import '../../core/widgets/share_sheet.dart';
import '../../core/widgets/recipe_growth_sections.dart';
import '../../data/models/community_rating.dart';
import '../../data/models/ingredient.dart';
import '../../data/models/recipe.dart';
import '../../data/models/recipe_detail.dart';
import '../../data/models/recipe_step.dart';
import '../../data/recipe_labels.dart';
import '../../data/repositories/recipe_repository.dart';
import '../../providers/cart_provider.dart';
import '../../providers/community_providers.dart';
import '../../providers/recipe_providers.dart';
import '../collection/add_to_collection_sheet.dart';
import '../community/post_recipe_sheet.dart';
import '../event/create_event_sheet.dart';
import 'log_cook_sheet.dart';
import 'recipe_comments_section.dart';

/// 菜谱落地页（信息顺序对齐参考菜谱 App 的落地页）：
///   大图 → 标题/中文名 → Prep·Cook·Serves·难度·菜系 → 视频 →
///   Ingredients（主料）→ Seasonings（调味料 + 调味提示）→ Equipment →
///   Steps（编号 + 阶段/火候徽章 + 步骤图/视频 + 计时）→ 社区评分 → 评论
///
/// 图片取舍（库里的真实情况）：
///   · hero 只有自带域名的地址可用，1500+ 行是裸文件名（`1884_p1.jpg`），
///     前端拼不出 URL，硬渲染就是裂图 → 走「无图版式」，不显示灰块。
///   · unsplash 那批是跨菜谱复用的占位图，内容与菜名不符 → 不用。
///   · 步骤图只认参考源的原始 CDN（每张全库唯一）；其余是同一个占位图重复。
///   · recipe.video_url 有 1475 行指向同一个 soup 视频（导入填充错误）→
///     只有当 URL 里含自己的 slug 时才认，避免全站放同一个错视频。
class RecipeDetailPage extends ConsumerStatefulWidget {
  final String slug;
  const RecipeDetailPage({super.key, required this.slug});

  @override
  ConsumerState<RecipeDetailPage> createState() => _RecipeDetailPageState();
}

class _RecipeDetailPageState extends ConsumerState<RecipeDetailPage> {
  static const double _heroExpanded = 272;

  final ScrollController _scroll = ScrollController();
  /// 大图滚出视口后，把菜名淡入顶栏，避免折叠后导航条一片空白。
  bool _showTitle = false;
  /// 上一次写入 <head> 的 JSON-LD 对应 slug，避免每帧重复序列化。
  String? _seoSlug;
  /// P2-6 份量档位：½x / 1x / 2x。默认 1x。
  ServingScale _servingScale = ServingScale.one;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  void _onScroll() {
    final v = _scroll.hasClients && _scroll.offset > _heroExpanded - 96;
    if (v != _showTitle) setState(() => _showTitle = v);
  }

  @override
  void dispose() {
    _scroll.removeListener(_onScroll);
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final useMetric = ref.watch(useMetricProvider);
    final detailAsync = ref.watch(recipeDetailProvider(widget.slug));

    return Scaffold(
      body: detailAsync.when(
        loading: () => _shell(
          context,
          const Padding(
            padding: EdgeInsets.all(48),
            child: CircularProgressIndicator(),
          ),
        ),
        error: (e, _) => _shell(
          context,
          Padding(
            padding: const EdgeInsets.all(24),
            child: Text('${zx('Could not load this recipe', '菜谱加载失败')}\n$e',
                textAlign: TextAlign.center),
          ),
        ),
        data: (detail) {
          if (detail == null) {
            return _shell(
              context,
              Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  zx('This recipe is unavailable.', '这道菜谱暂不可用。'),
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          final r = detail.recipe;
          // SEO：进入详情就把这道菜的 Recipe 结构化数据写进 <head>，
          // 让搜索引擎拿到菜品/用料/步骤/时长，而不是一屏 canvas。
          final seoKey = (r.slug ?? '').trim().isEmpty ? r.id : r.slug!.trim();
          if (_seoSlug != seoKey) {
            _seoSlug = seoKey;
            _injectRecipeJsonLd(detail);
          }
          // 深链兜底：列表已按忌口过滤，但直接改 URL 仍能打开详情。
          final vocab = allergensForExclusions(ref.watch(exclusionsProvider));
          final hits =
              r.allergensContains.where(vocab.contains).toList(growable: false);
          if (hits.isNotEmpty) {
            return _shell(context, _blocked(context, r, hits));
          }
          return _content(context, ref, detail, useMetric, _servingScale, setState);
        },
      ),
      bottomNavigationBar: detailAsync.maybeWhen(
        data: (detail) {
          if (detail == null) return null;
          final r = detail.recipe;
          final vocab = allergensForExclusions(ref.watch(exclusionsProvider));
          if (r.allergensContains.any(vocab.contains)) return null;
          return _bottomBar(context, ref, detail);
        },
        orElse: () => null,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 骨架 / 异常态
  // ---------------------------------------------------------------------------
  Widget _shell(BuildContext context, Widget child) => CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            leading: _backButton(context),
            title: Text(zx('Recipe', '菜谱')),
          ),
          SliverFillRemaining(hasScrollBody: false, child: Center(child: child)),
        ],
      );

  Widget _blocked(BuildContext context, Recipe r, List<String> hits) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.gpp_maybe, size: 44, color: theme.colorScheme.error),
          const SizedBox(height: 12),
          Text(zx('Hidden for your safety', '已按你的忌口隐藏'),
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(
            zx(
                '${r.title} contains ${hits.map(allergenLabel).join(', ')} — on your "I don\'t eat" list.',
                '${r.titleZh ?? r.title} 含 ${hits.map(allergenLabel).join('、')}，在你的忌口清单里。'),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          FilledButton.tonal(
            onPressed: () => context.push('/profile'),
            child: Text(zx('Adjust my diet', '调整我的忌口')),
          ),
          TextButton(
            onPressed: () => _back(context),
            child: Text(zx('Back', '返回')),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 正文
  // ---------------------------------------------------------------------------
  Widget _content(BuildContext context, WidgetRef ref, RecipeDetail detail,
      bool useMetric, ServingScale servingScale, void Function(VoidCallback) setStateFn) {
    final theme = Theme.of(context);
    final r = detail.recipe;
    final hero = _heroUrl(r.heroImageUrl);
    final video = _recipeVideo(r);

    return CustomScrollView(
      controller: _scroll,
      slivers: [
        // 1) 大图（无图时用品牌色渐变 + 菜品图标，高度收窄，不留大片空白）
        SliverAppBar(
          pinned: true,
          expandedHeight: hero == null ? 96 : _heroExpanded,
          backgroundColor: theme.scaffoldBackgroundColor,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0.5,
          leading: _backButton(context),
          title: AnimatedOpacity(
            opacity: _showTitle ? 1 : 0,
            duration: const Duration(milliseconds: 180),
            child: Text(
              r.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
          actions: [
            // V1.1 模块三：I made this —— 一键打卡（Quick Log / Rate & Review 双轨）
            IconButton(
              tooltip: zx('I made this', '我做了这道菜'),
              icon: const Icon(Icons.check_circle_outline),
              onPressed: () {
                if (!AuthGate.ensure(context, reason: 'cook')) return;
                showLogCookSheet(
                  context,
                  recipeId: r.id,
                  slug: r.slug ?? r.id,
                  title: r.title,
                  recipe: r,
                  onShare: () {
                    if (!context.mounted) return;
                    showShareSheet(
                      context,
                      ShareTarget.cookLog(
                        title: r.title,
                        slug: r.slug ?? r.id,
                        headline: r.difficultyLevel <= 2
                            ? zx('easier than it looks', '比看起来简单')
                            : zx('worth the effort', '值得花这个功夫'),
                        imageUrl: r.heroImageUrl,
                      ),
                      onInvite: () async {
                        final code = await showCreateEventSheet(context, seed: r);
                        if (code != null && context.mounted) context.push('/event/$code');
                      },
                    );
                  },
                );
              },
            ),
            // P2-4：把当前菜存进一个菜谱集（整组再分享）。
            IconButton(
              tooltip: zx('Save to a cookbook', '存进菜谱集'),
              icon: const Icon(Icons.bookmark_add_outlined),
              onPressed: () => showAddToCollectionSheet(context, recipe: r),
            ),
            // 随时可以把这道菜分享给朋友；顺带能开一桌把菜带进饭局。
            IconButton(
              tooltip: zx('Share', '分享'),
              icon: const Icon(Icons.ios_share),
              onPressed: () => showShareSheet(
                context,
                ShareTarget.recipe(
                  title: r.title,
                  slug: r.slug ?? r.id,
                  subtitle:
                      '${r.totalTimeMin} min · Lv ${r.difficultyLevel} · ${r.servingsBase} ${zx('servings', '人份')}',
                  imageUrl: r.heroImageUrl,
                ),
                onInvite: () async {
                  final code = await showCreateEventSheet(context, seed: r);
                  if (code != null && context.mounted) context.push('/event/$code');
                },
              ),
            ),
            IconButton(
              tooltip: useMetric ? 'Switch to imperial' : 'Switch to metric',
              icon: Icon(useMetric ? Icons.straighten : Icons.square_foot),
              onPressed: () =>
                  ref.read(useMetricProvider.notifier).state = !useMetric,
            ),
            const SizedBox(width: 4),
          ],
          flexibleSpace: FlexibleSpaceBar(
            collapseMode: CollapseMode.parallax,
            background: hero == null ? _heroFallback(context, r) : _heroPhoto(hero, r),
          ),
        ),

        // 1.5) 游客提示：从分享链接进来的客人看到的第一条，不挡内容
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: GuestBanner(
              en: 'Shared link — sign in to cook along, comment or save it.',
              zh: '这是朋友分享的页面。登录后可一起做、评论、收藏。',
              reason: 'cook',
            ),
          ),
        ),

        // 2) 标题 + meta + 视频
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  r.title,
                  style: theme.textTheme.headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w700, height: 1.2),
                ),
                if ((r.titleZh ?? '').trim().isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      r.titleZh!,
                      style: theme.textTheme.titleMedium
                          ?.copyWith(color: theme.hintColor),
                    ),
                  ),
                const SizedBox(height: 10),
                _metaLine(context, r),
                const SizedBox(height: 10),
                _tagLine(context, r),
                // INBOX v63 改 4：正文里给一个看得见的一键分享入口。
                const SizedBox(height: 12),
                RecipeShareCta(
                  onShare: () => showShareSheet(
                    context,
                    ShareTarget.recipe(
                      title: r.title,
                      slug: r.slug ?? r.id,
                      subtitle:
                          '${r.totalTimeMin} min · Lv ${r.difficultyLevel} · ${r.servingsBase} ${zx('servings', '人份')}',
                      imageUrl: r.heroImageUrl,
                    ),
                    onInvite: () async {
                      final code = await showCreateEventSheet(context, seed: r);
                      if (code != null && context.mounted) {
                        context.push('/event/$code');
                      }
                    },
                  ),
                ),
                if (video != null) ...[
                  const SizedBox(height: 12),
                  _videoCard(context, r, video),
                ],
              ],
            ),
          ),
        ),

        // 3) 过敏原 / 饮食标签（pork/meat 这类饮食码只做过滤，不当过敏原显示）
        if (displayAllergens(r.allergensContains).isNotEmpty || r.dietTags.isNotEmpty)
          SliverToBoxAdapter(child: _dietBlock(context, r)),

        // 4) 食材 + 调味料（P2-6）：档位切换 + 公制/美制并列
        SliverToBoxAdapter(
          child: _section(
            context,
            titleEn: 'Ingredients',
            titleZh: '食材',
            trailing: Text(
              useMetric ? zx('Metric', '公制') : zx('Imperial', '英制'),
              style: theme.textTheme.bodySmall?.copyWith(color: theme.hintColor),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ServingScaleControl(
                  selected: servingScale,
                  onChanged: (s) => setStateFn(() => _servingScale = s),
                  baseServings: r.servingsBase,
                ),
                const SizedBox(height: 14),
                ..._ingredientLists(
                    context, detail.ingredients, useMetric, servingScale),
              ],
            ),
          ),
        ),

        // 4.5) 每份营养（P2-2）：库里有来源值用来源值，否则按食材估算并标注 Est.
        _nutritionSection(context, detail),

        // 5) 厨具
        if (r.equipmentRequired.isNotEmpty || r.equipmentOptional.isNotEmpty)
          SliverToBoxAdapter(
            child: _section(
              context,
              titleEn: 'Equipment',
              titleZh: '厨具',
              child: _equipment(context, r),
            ),
          ),

        // INBOX v63 改 6：带货条（系统浏览器外跳；联盟标签待申请通过后填）。
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: AffiliateStrip(),
          ),
        ),

        // 6) 步骤
        SliverToBoxAdapter(
          child: _section(
            context,
            titleEn: 'Steps',
            titleZh: '步骤',
            trailing: detail.steps.isEmpty
                ? null
                : Text(
                    zx('${detail.steps.length} steps', '共 ${detail.steps.length} 步'),
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: theme.hintColor),
                  ),
            child: detail.steps.isEmpty
                ? Container(
                    width: double.infinity,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.55),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      zx('Cooking steps for this recipe are still being completed.',
                          '这道菜的做法还在补录中。'),
                      style: TextStyle(fontSize: 12.5, color: theme.hintColor),
                    ),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: _steps(context, detail.steps, r.totalTimeMin),
                  ),
          ),
        ),

        // INBOX v63 改 5/3：照着做失败时的技法入口；免费菜读完给 Pro 引导。
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: TechniqueFixLink(),
          ),
        ),
        if (!r.isPremium)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16, 4, 16, 12),
              child: FreeRecipeUpgradeHook(),
            ),
          ),

        // 7) 社区评分 / 评论
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 改过这道菜？直接发到社区（发布链路的主入口之一）
                _PostMyVersionCta(recipe: r),
                const SizedBox(height: 20),
                _CommunityRatingSection(recipeId: r.id),
                const SizedBox(height: 20),
                RecipeCommentsSection(recipeId: r.id),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Hero
  // ---------------------------------------------------------------------------
  Widget _heroPhoto(String url, Recipe r) => Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            url,
            fit: BoxFit.cover,
            // 加载中给个底色，避免图没到之前是白块。
            loadingBuilder: (ctx, child, progress) => progress == null
                ? child
                : Container(color: Theme.of(ctx).colorScheme.surfaceContainerHighest),
            errorBuilder: (ctx, _, __) => _heroFallback(ctx, r),
          ),
          // 顶部压一层暗角，保证返回箭头在浅色食物图上仍然可见。
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.center,
                colors: [Color(0x66000000), Color(0x00000000)],
              ),
            ),
          ),
        ],
      );

  Widget _heroFallback(BuildContext context, Recipe r) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [cs.primaryContainer, cs.surfaceContainerHighest],
        ),
      ),
      child: Center(
        child: Text(dishEmoji(r.dish), style: const TextStyle(fontSize: 44)),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 标题下的信息行
  // ---------------------------------------------------------------------------
  Widget _metaLine(BuildContext context, Recipe r) {
    final theme = Theme.of(context);
    final diff = difficultyLabel(r.difficultyLevel, r.difficultyLabel);
    final cui = cuisineLabel(r.cuisine);
    // V3.2：prep = 切配 + 调和 + 浸泡 + 腌制，装盘已单列为后道工序（plate_time_min）。
    // 展示时把「等待」单拎出来，否则鱼翅那种 24 小时泡发会显示成「备料 1 天」，读起来像错值。
    // 四段相加正好是总计：备料 + 等待 + 烹饪 + 装盘 = total。
    final waitMin = r.soakTimeMin + r.marinateTimeMin;
    final handMin = r.prepTimeMin - waitMin > 0 ? r.prepTimeMin - waitMin : 0;
    final bits = <String>[
      '${zx('Total', '总计')} ${formatMinutes(r.totalTimeMin)}',
      if (waitMin > 0) '${zx('Waiting', '等待')} ${formatMinutes(waitMin)}',
      if (handMin > 0) '${zx('Prep', '备料')} ${formatMinutes(handMin)}',
      if (handMin > 0 || waitMin > 0)
        '${zx('Cook', '烹饪')} ${formatMinutes(r.cookTimeMin)}',
      if (r.plateTimeMin > 0)
        '${zx('Plate', '装盘')} ${formatMinutes(r.plateTimeMin)}',
      zx('${r.servingsBase} servings', '${r.servingsBase} 人份'),
      zx(diff.$1, diff.$2),
      if (cui.$1.isNotEmpty) zx(cui.$1, cui.$2),
    ];
    return Wrap(
      spacing: 6,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (var i = 0; i < bits.length; i++) ...[
          if (i > 0)
            Text('·', style: TextStyle(color: theme.hintColor, fontSize: 13)),
          Text(
            bits[i],
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: 13,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.78),
            ),
          ),
        ],
      ],
    );
  }

  /// 口味 / 场景 / 风格标签（有才显示，最多 6 个，避免刷屏）。
  Widget _tagLine(BuildContext context, Recipe r) {
    final theme = Theme.of(context);
    final tags = <String>[
      if (r.spiceLevel > 0)
        '${zx('Spice', '辣度')} ${List.filled(r.spiceLevel.clamp(1, 3), '🌶').join()}',
      ...r.styleTags.take(2).map(equipmentLabel),
      ...r.occasionTags.take(2).map(equipmentLabel),
    ].where((e) => e.trim().isNotEmpty).toList();
    if (tags.isEmpty) return const SizedBox.shrink();
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (final t in tags.take(6))
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(t, style: const TextStyle(fontSize: 11.5)),
          ),
      ],
    );
  }

  Widget _videoCard(BuildContext context, Recipe r, String url) {
    final theme = Theme.of(context);
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => html.window.open(url, '_blank'),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: theme.colorScheme.primary.withValues(alpha: 0.07),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
              color: theme.colorScheme.primary.withValues(alpha: 0.22)),
        ),
        child: Row(children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: theme.colorScheme.primary,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.play_arrow,
                color: theme.colorScheme.onPrimary, size: 22),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(zx('Watch the cooking video', '看烹饪视频'),
                    style: const TextStyle(
                        fontSize: 13.5, fontWeight: FontWeight.w600)),
                Text(zx('Opens in a new tab', '在新标签页打开'),
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: theme.hintColor)),
              ],
            ),
          ),
          Icon(Icons.open_in_new, size: 16, color: theme.hintColor),
        ]),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 过敏原 / 饮食标签
  // ---------------------------------------------------------------------------
  Widget _dietBlock(BuildContext context, Recipe r) {
    final theme = Theme.of(context);
    final shown = displayAllergens(r.allergensContains);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (shown.isNotEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: theme.colorScheme.errorContainer.withValues(alpha: 0.55),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(children: [
                Icon(Icons.warning_amber_rounded,
                    size: 18, color: theme.colorScheme.onErrorContainer),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${zx('Contains', '含')}: ${shown.map(allergenLabel).join(', ')}',
                    style: TextStyle(
                        fontSize: 12.5,
                        color: theme.colorScheme.onErrorContainer),
                  ),
                ),
              ]),
            ),
          if (r.dietTags.isNotEmpty) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final t in r.dietTags.take(6))
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.secondaryContainer
                          .withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(equipmentLabel(t),
                        style: const TextStyle(fontSize: 11.5)),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 通用区块壳（标题 + 右侧计数）
  // ---------------------------------------------------------------------------
  Widget _section(
    BuildContext context, {
    required String titleEn,
    required String titleZh,
    required Widget child,
    Widget? trailing,
  }) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 22, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                zx(titleEn, titleZh),
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const Spacer(),
              if (trailing != null) trailing,
            ],
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 食材 / 调味料
  // ---------------------------------------------------------------------------
  /// P2-6：按份量档位换算后的公制 + 美制数量。
  /// 库里 936 行 qty=0 且没有单位（导入时原始描述丢了）→ scaler 返回未知态，渲染破折号，
  /// 比「Ginger 0」更诚实。
  ScaledQuantity _scaledQty(Ingredient ing, ServingScale scale) =>
      ServingScaler.scale(
        metricValue: ing.metricValue,
        metricUnit: ing.unitMetric,
        imperialValue: ing.qty,
        imperialUnit: ing.unitImperial,
        scale: scale,
      );

  List<Widget> _ingredientLists(BuildContext context,
      List<Ingredient> ingredients, bool useMetric, ServingScale scale) {
    final theme = Theme.of(context);
    final mains = <Ingredient>[];
    final seasonings = <Ingredient>[];
    for (final i in ingredients) {
      final cat = (i.ingredientCategory ?? '').toLowerCase();
      if (cat == 'seasoning') {
        seasonings.add(i);
      } else {
        mains.add(i);
      }
    }

    Widget row(Ingredient ing) {
      final zh = (ing.itemZh ?? '').trim();
      final qty = _scaledQty(ing, scale);
      final unknown = !qty.known;
      // 主用量按计量偏好排在前面，另一个单位并列在下一行（小字）。
      final primary = useMetric ? qty.metricText : qty.imperialText;
      final secondary = useMetric ? qty.imperialText : qty.metricText;
      return InkWell(
        onTap: () => _showIngredientInfo(context, theme, ing, useMetric),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 9),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(ing.item, style: const TextStyle(fontSize: 14.5)),
                    if (zh.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 1),
                        child: Text(zh,
                            style: TextStyle(
                                fontSize: 12, color: theme.hintColor)),
                      ),
                    if ((ing.prepNote ?? '').trim().isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(ing.prepNote!,
                            style: TextStyle(
                                fontSize: 11.5, color: theme.hintColor)),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    primary,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: unknown ? FontWeight.w400 : FontWeight.w600,
                      color: unknown ? theme.hintColor : null,
                    ),
                  ),
                  if (!unknown && secondary != primary)
                    Padding(
                      padding: const EdgeInsets.only(top: 1),
                      child: Text(
                        secondary,
                        style: TextStyle(
                          fontSize: 11.5,
                          color: theme.hintColor,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      );
    }

    Widget divider() => Divider(
        height: 1, thickness: 1, color: theme.dividerColor.withValues(alpha: 0.28));

    return [
      if (mains.isEmpty && seasonings.isEmpty)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest
                .withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            zx('The ingredient list for this recipe is still being completed.',
                '这道菜的食材还在补录中。'),
            style: TextStyle(fontSize: 12.5, color: theme.hintColor),
          ),
        ),
      for (var i = 0; i < mains.length; i++) ...[
        if (i > 0) divider(),
        row(mains[i]),
      ],
      if (seasonings.isNotEmpty) ...[
        const SizedBox(height: 18),
        Text(
          zx('Seasonings', '调味料'),
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.75),
          ),
        ),
        const SizedBox(height: 2),
        for (var i = 0; i < seasonings.length; i++) ...[
          if (i > 0) divider(),
          row(seasonings[i]),
        ],
        const SizedBox(height: 10),
        // 对应参考 App 的 Seasoning Guide：给的是方法论，不是额外数据。
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest
                .withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('🧂', style: TextStyle(fontSize: 13)),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                zx(
                    'Seasoning guide: start with the amounts above, taste as you go, then fine-tune salt, sugar, acid and finishing oil in small steps.',
                    '调味提示：先按上面的量放，边尝边调，盐、糖、酸和收尾的油都要一点点加。'),
                style: TextStyle(fontSize: 12, height: 1.45, color: theme.hintColor),
              ),
            ),
          ]),
        ),
      ],
    ];
  }

  /// 半屏小知识卡：showModalBottomSheet 自带「点击外部关闭 + 背后不可滚动」。
  void _showIngredientInfo(BuildContext context, ThemeData theme,
      Ingredient ing, bool useMetric) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(ing.item, style: theme.textTheme.titleLarge),
            if (ing.itemZh?.isNotEmpty == true)
              Text(ing.itemZh!,
                  style: theme.textTheme.titleMedium
                      ?.copyWith(color: theme.hintColor)),
            const SizedBox(height: 10),
            _infoRow(
                theme,
                '🧺',
                '${zx('Category', '类别')}: '
                    '${equipmentLabel(ing.ingredientCategory ?? 'other')}'),
            _infoRow(theme, '⚖️',
                '${zx('This recipe uses', '本菜谱用量')}: ${ing.quantityText(useMetric: useMetric)}'),
            if (ing.prepNote?.isNotEmpty == true)
              _infoRow(theme, '🔪', ing.prepNote!),
            if (ing.substitutes.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(zx('Swaps that work', '可这样替换'),
                  style: theme.textTheme.titleSmall
                      ?.copyWith(fontWeight: FontWeight.bold)),
              ...ing.substitutes.map((s) => Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: _infoRow(theme, '↔️',
                        '${s.substituteName}${s.ratio.isNotEmpty ? ' (${s.ratio})' : ''}'),
                  )),
            ],
          ]),
        ),
      ),
    );
  }

  Widget _infoRow(ThemeData theme, String emoji, String text) => Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(emoji),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ]),
      );

  // ---------------------------------------------------------------------------
  // 厨具
  // ---------------------------------------------------------------------------
  Widget _equipment(BuildContext context, Recipe r) {
    final theme = Theme.of(context);
    Widget chip(String slug, {required bool required}) {
      final label = equipmentLabel(slug);
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
        decoration: BoxDecoration(
          color: required
              ? theme.colorScheme.primary.withValues(alpha: 0.10)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: required
                ? theme.colorScheme.primary.withValues(alpha: 0.35)
                : theme.dividerColor.withValues(alpha: 0.6),
          ),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(
            required ? Icons.check_circle : Icons.circle_outlined,
            size: 13,
            color: required ? theme.colorScheme.primary : theme.hintColor,
          ),
          const SizedBox(width: 5),
          Text(label, style: const TextStyle(fontSize: 12.5)),
          const SizedBox(width: 5),
          Text(
            required ? zx('required', '必备') : zx('optional', '可选'),
            style: TextStyle(fontSize: 10.5, color: theme.hintColor),
          ),
        ]),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final e in r.equipmentRequired) chip(e, required: true),
            for (final e in r.equipmentOptional) chip(e, required: false),
          ],
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 每份营养（P2-2）
  // ---------------------------------------------------------------------------
  /// 来源值优先：库里 calories/protein/carbs/fat 四项齐全时直接用来源值；
  /// 缺列/缺项则按食材结构估算，卡片自动显示 "Est." 标记，不伪装精确值。
  Widget _nutritionSection(BuildContext context, RecipeDetail detail) {
    final r = detail.recipe;
    final hasSource = r.calories != null &&
        r.proteinG != null &&
        r.carbsG != null &&
        r.fatG != null;
    final facts = hasSource
        ? NutritionFacts(
            calories: r.calories!,
            proteinG: r.proteinG!,
            carbsG: r.carbsG!,
            fatG: r.fatG!,
            source: 'source')
        : estimateNutrition(detail.ingredients, r.servingsBase);
    if (!facts.hasData) return const SliverToBoxAdapter(child: SizedBox.shrink());
    return SliverToBoxAdapter(
      child: _section(
        context,
        titleEn: 'Nutrition',
        titleZh: '营养',
        child: NutritionCard(facts: facts),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 步骤
  // ---------------------------------------------------------------------------
  /// 无明确单步时间时的估算：总时长 / 步数，夹在 1–10 分钟。
  /// V2.2：口径下沉到 RecipeStep，烹饪模式共用同一个函数。
  int _estSeconds(int totalTimeMin, List<RecipeStep> steps) =>
      RecipeStep.estimateSeconds(totalTimeMin, steps.length);

  List<Widget> _steps(
      BuildContext context, List<RecipeStep> steps, int totalTimeMin) {
    final theme = Theme.of(context);
    final est = _estSeconds(totalTimeMin, steps);
    final sorted = [...steps]
      ..sort((a, b) => a.stepNumber.compareTo(b.stepNumber));
    // P2-1：按用户灶火/锅具调整火候提示，游客/未选设备时为空。
    final device = ref.watch(deviceHintProvider);

    final out = <Widget>[];
    if (device.isConfigured && device.deviceLabel.isNotEmpty) {
      out.add(Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Row(children: [
          Icon(Icons.tune, size: 15, color: Tokens.brand),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              zx('Heat cues tuned for your setup',
                  '火候提示已按你的设备调整'),
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Tokens.brandDeep),
            ),
          ),
          Text(device.deviceLabel,
              style: TextStyle(fontSize: 11.5, color: theme.hintColor)),
        ]),
      ));
    }
    for (final s in sorted) {
      final phase = phaseLabel(s.phase);
      final skill = skillLabel(s.skillTag);
      final img = _stepImage(s.imageUrl);
      // V1.1 模块四：切配完成图（Target Look）——运营补齐后才有值
      final target = _stepImage(s.doneStateImageUrl);
      final vid = (s.videoUrl ?? '').trim().startsWith('http')
          ? s.videoUrl!.trim()
          : null;
      final explicit =
          s.timerSeconds ?? (s.durationMin != null ? s.durationMin! * 60 : null);
      final zh = (s.instructionZh ?? '').trim();
      final deviceHint = device.forStep(s);

      out.add(Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: theme.dividerColor.withValues(alpha: 0.35)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 24,
                  height: 24,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '${s.stepNumber}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    s.instruction,
                    style: const TextStyle(fontSize: 14.5, height: 1.5),
                  ),
                ),
              ],
            ),
            if (zh.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(left: 34, top: 6),
                child: Text(zh,
                    style: TextStyle(
                        fontSize: 12.5, height: 1.5, color: theme.hintColor)),
              ),
            if (img != null)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: AspectRatio(
                    aspectRatio: 16 / 10,
                    child: Image.network(
                      img,
                      fit: BoxFit.cover,
                      loadingBuilder: (ctx, child, p) => p == null
                          ? child
                          : Container(
                              color: theme.colorScheme.surfaceContainerHighest),
                      errorBuilder: (ctx, _, __) =>
                          const SizedBox.shrink(),
                    ),
                  ),
                ),
              ),
            // —— V1.1 Target Look：这一步「做完该长什么样」——
            if (target != null) ...[
              const SizedBox(height: 12),
              Row(children: [
                Icon(Icons.center_focus_strong,
                    size: 16, color: theme.colorScheme.primary),
                const SizedBox(width: 5),
                Text(zx('Target Look', '成品参照'),
                    style: theme.textTheme.labelLarge
                        ?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(zx('what it should look like', '这一步该有的样子'),
                      style: TextStyle(fontSize: 11.5, color: theme.hintColor)),
                ),
              ]),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: AspectRatio(
                  aspectRatio: 16 / 10,
                  child: Image.network(
                    target,
                    fit: BoxFit.cover,
                    loadingBuilder: (ctx, child, p) => p == null
                        ? child
                        : Container(
                            color: theme.colorScheme.surfaceContainerHighest),
                    errorBuilder: (ctx, _, __) => const SizedBox.shrink(),
                  ),
                ),
              ),
              if ((s.commonMistake ?? '').trim().isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    zx('⚠ Common mistake: ${s.commonMistake}',
                        '⚠ 常见错误：${s.commonMistake}'),
                    style: TextStyle(
                        fontSize: 12,
                        height: 1.4,
                        color: theme.colorScheme.error),
                  ),
                ),
            ],
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(left: 34),
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  _badge(context, phase.$1, phase.$2),
                  if (skill != null) _badge(context, skill.$1, skill.$2),
                  if (vid != null)
                    _videoBadge(context, () => html.window.open(vid, '_blank')),
                  _StepTimerChip(
                    seconds: explicit ?? est,
                    estimated: explicit == null || s.isApprox,
                    stepLabel: 'Step ${s.stepNumber}',
                  ),
                ],
              ),
            ),
            if ((s.tip ?? '').trim().isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(left: 34, top: 8),
                child: Text('💡 ${s.tip}',
                    style: TextStyle(fontSize: 12, color: theme.hintColor)),
              ),
            // P2-1：设备提示追加在原文之后，不覆盖/改写菜谱内容。
            if (deviceHint != null)
              Padding(
                padding: const EdgeInsets.only(left: 34, top: 8),
                child: DeviceHintCard(hint: deviceHint, compact: true),
              ),
            // 有 Target Look 时，common_mistake 已经跟着参照图展示了，不再重复
            if (target == null && (s.commonMistake ?? '').trim().isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(left: 34, top: 4),
                child: Text('⚠️ ${s.commonMistake}',
                    style: TextStyle(
                        fontSize: 12, color: theme.colorScheme.error)),
              ),
          ],
        ),
      ));
    }
    return out;
  }

  Widget _badge(BuildContext context, String en, String zh) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(zx(en, zh), style: const TextStyle(fontSize: 11)),
    );
  }

  Widget _videoBadge(BuildContext context, VoidCallback onTap) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: theme.colorScheme.primary.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.play_circle_outline,
              size: 13, color: theme.colorScheme.primary),
          const SizedBox(width: 4),
          Text(zx('Video', '视频'),
              style: TextStyle(
                  fontSize: 11, color: theme.colorScheme.primary)),
        ]),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 底部常驻操作条
  // ---------------------------------------------------------------------------
  Widget _bottomBar(BuildContext context, WidgetRef ref, RecipeDetail detail) {
    final theme = Theme.of(context);
    final r = detail.recipe;
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          border: Border(
              top:
                  BorderSide(color: theme.dividerColor.withValues(alpha: 0.4))),
        ),
        child: Row(children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {
                if (!AuthGate.ensure(context, reason: 'claim')) return;
                ref.read(cartProvider.notifier).addRecipe(
                      r.title,
                      [
                        for (final ing in detail.ingredients)
                          (ing.item, ing.ingredientCategory),
                      ],
                    );
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(zx(
                        'Added ${detail.ingredients.length} items to your shopping list',
                        '已把 ${detail.ingredients.length} 项食材加入购物清单'))));
              },
              icon: const Icon(Icons.playlist_add),
              label: Text(zx('Add to List', '清单'),
                  maxLines: 1,
                  style: const TextStyle(fontSize: 13),
                  overflow: TextOverflow.ellipsis),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: FilledButton.icon(
              onPressed: () => context.push('/cook/${r.slug ?? r.id}'),
              icon: const Icon(Icons.play_arrow),
              label: Text(zx('Cook this', '开做'),
                  maxLines: 1,
                  style: const TextStyle(fontSize: 13),
                  overflow: TextOverflow.ellipsis),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _backButton(BuildContext context) => Center(
        child: Material(
          color: Colors.black.withValues(alpha: 0.32),
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: () => _back(context),
            child: const SizedBox(
              width: 34,
              height: 34,
              child: Icon(Icons.arrow_back, size: 19, color: Colors.white),
            ),
          ),
        ),
      );

  void _back(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/');
    }
  }

  // ---------------------------------------------------------------------------
  // 图片来源白名单
  // ---------------------------------------------------------------------------
  /// hero 图：库里 1500+ 行是裸文件名（`1884_p1.jpg`），拼不出可访问 URL；
  /// unsplash 那批是跨菜谱复用的占位图，内容与菜名对不上 → 都不用。
  static String? _heroUrl(String? url) {
    final u = (url ?? '').trim();
    if (!u.startsWith('http')) return null;
    if (u.contains('images.unsplash.com')) return null;
    return u;
  }

  /// 步骤图：只认「一图一步、全库唯一」的两类来源：
  ///   · 参考源原始 CDN（stariidata）
  ///   · 我们自己裁的 /steps/<slug>/sN.jpg
  /// 其余（unsplash / themealdb / pexels）是跨菜谱复用的占位图，宁可不显示。
  /// 步骤图 2026-10-31 起迁到独立图床仓库 wokmaster-steps（本仓库只管站点本身），
  /// 旧仓库 wokmaster/steps 的图仍在，两个前缀都接受，便于平滑过渡。
  static String? _stepImage(String? url) => usableStepImage(url);

  /// 全菜谱视频。库里有两类来源，判据都是「URL 必须能证明它属于这道菜」：
  ///   · 自建源：`/recipes/<slug>/video/sN.mp4`，路径里带 slug。
  ///   · 外链源（懒饭 chuimg）：路径是哈希，看不出归属，入库时在末尾挂
  ///     `?src=lanfan&slug=<slug>` 作为标记。CDN 忽略未知 query（实测
  ///     200 且字节数一致、Range 仍 206），不影响播放。
  /// 仍然挡掉那 1475 行指向同一个 soup 视频、以及 174 行 demo 死链的脏数据。
  static String? _recipeVideo(Recipe r) =>
      usableRecipeVideo(r.videoUrl, r.slug ?? '');

  // ---------------------------------------------------------------------------
  // SEO：Recipe 结构化数据
  // ---------------------------------------------------------------------------
  /// Flutter web 是 canvas 渲染，正文对爬虫几乎是空的。JSON-LD 是把
  /// 「菜名 / 菜系 / 时长 / 份量 / 用料 / 分步」交给 Google 与 Bing 的唯一可靠通道。
  /// 只在 web 编译下有效（本文件已 import dart:html）。
  static const String _siteOrigin = 'https://jimmyta0899.github.io/wokmaster';

  static void _injectRecipeJsonLd(RecipeDetail detail) {
    try {
      final r = detail.recipe;
      final slug = (r.slug ?? '').trim().isEmpty ? r.id : r.slug!.trim();
      if (slug.isEmpty) return;
      final url = '$_siteOrigin/#/recipe/$slug';

      final img = _heroUrl(r.heroImageUrl);

      final ings = <String>[];
      for (final i in detail.ingredients) {
        final line = _ingredientLine(i);
        if (line.isNotEmpty) ings.add(line);
      }

      final steps = <Map<String, dynamic>>[];
      for (final s in detail.steps) {
        final t = s.instruction.trim();
        if (t.isEmpty) continue;
        final stepImg = _stepImage(s.imageUrl);
        steps.add(<String, dynamic>{
          '@type': 'HowToStep',
          'position': s.stepNumber,
          'text': t,
          if (stepImg != null) 'image': stepImg,
          if ((s.tip ?? '').trim().isNotEmpty) 'tip': s.tip!.trim(),
        });
      }

      final kw = <String>{
        ...r.styleTags,
        ...r.occasionTags,
        ...r.dietTags,
        if ((r.difficultyLabel ?? '').trim().isNotEmpty) r.difficultyLabel!.trim(),
      }.where((e) => e.trim().isNotEmpty).toList(growable: false);

      final rating = _scoreAvg(r);
      final data = <String, dynamic>{
        '@context': 'https://schema.org',
        '@type': 'Recipe',
        'name': r.title,
        if ((r.titleZh ?? '').trim().isNotEmpty) 'alternateName': r.titleZh!.trim(),
        'url': url,
        'mainEntityOfPage': <String, dynamic>{'@type': 'WebPage', '@id': url},
        'inLanguage': 'en-US',
        'recipeCuisine': 'Chinese',
        if (r.cuisine.trim().isNotEmpty) 'recipeCategory': r.cuisine,
        if (kw.isNotEmpty) 'keywords': kw.join(', '),
        if (img != null) 'image': <String>[img],
        'description': _seoDescription(r),
        if (r.prepTimeMin > 0) 'prepTime': _isoDuration(r.prepTimeMin),
        if (r.cookTimeMin > 0) 'cookTime': _isoDuration(r.cookTimeMin),
        if (r.totalTimeMin > 0) 'totalTime': _isoDuration(r.totalTimeMin),
        if (r.servingsBase > 0) 'recipeYield': '${r.servingsBase} servings',
        if (r.equipmentRequired.isNotEmpty)
          'tool': r.equipmentRequired.where((e) => e.trim().isNotEmpty).toList(),
        if (ings.isNotEmpty) 'recipeIngredient': ings,
        if (steps.isNotEmpty) 'recipeInstructions': steps,
        'author': <String, dynamic>{
          '@type': 'Organization',
          'name': 'WokMaster',
          'url': '$_siteOrigin/',
        },
        'publisher': <String, dynamic>{
          '@type': 'Organization',
          'name': 'WokMaster',
          'url': '$_siteOrigin/',
        },
        // 没有真实评分就不写 aggregateRating：伪造评分会被 Google 判定
        // 结构化数据滥用，直接影响整站展示资格。
        if (rating != null && r.communityRatingCount > 0)
          'aggregateRating': <String, dynamic>{
            '@type': 'AggregateRating',
            'ratingValue': rating,
            'ratingCount': r.communityRatingCount,
            'bestRating': 5,
            'worstRating': 1,
          },
      };

      final head = html.document.head;
      if (head == null) return;
      var node = head.querySelector('#wm-recipe-jsonld');
      if (node == null) {
        node = html.ScriptElement()
          ..id = 'wm-recipe-jsonld'
          ..type = 'application/ld+json';
        head.append(node);
      }
      (node as html.ScriptElement).text = jsonEncode(data);

      // 与 JSON-LD 同步 title / description / og，避免分享卡片空白。
      html.document.title = '${r.title} · WokMaster';
      final desc = _seoDescription(r);
      _setMeta('name', 'description', desc);
      _setMeta('property', 'og:title', '${r.title} · WokMaster');
      _setMeta('property', 'og:description', desc);
      _setMeta('property', 'og:type', 'article');
      _setMeta('property', 'og:url', url);
      if (img != null) _setMeta('property', 'og:image', img);
    } catch (_) {
      // SEO 是增强项，不能因为写 head 失败而影响页面渲染。
    }
  }

  static void _setMeta(String attr, String key, String content) {
    final head = html.document.head;
    if (head == null) return;
    var el = head.querySelector('meta[$attr="$key"]');
    if (el == null) {
      el = html.MetaElement()..setAttribute(attr, key);
      head.append(el);
    }
    el.setAttribute('content', content);
  }

  /// 色香味三项里取已评分部分的均值（都未评分返回 null，不写进 JSON-LD）。
  static String? _scoreAvg(Recipe r) {
    final vals = <double>[
      r.communityAppearanceScore,
      r.communityAromaScore,
      r.communityTasteScore,
    ].where((v) => v > 0).toList(growable: false);
    if (vals.isEmpty) return null;
    final avg = vals.reduce((a, b) => a + b) / vals.length;
    return avg.toStringAsFixed(1);
  }

  /// ISO-8601 duration，schema.org 的 prepTime/cookTime/totalTime 只认这个格式。
  static String _isoDuration(int minutes) {
    if (minutes <= 0) return 'PT0M';
    final h = minutes ~/ 60;
    final m = minutes % 60;
    if (h == 0) return 'PT${m}M';
    if (m == 0) return 'PT${h}H';
    return 'PT${h}H${m}M';
  }

  static String _ingredientLine(Ingredient i) {
    final item = i.item.trim();
    if (item.isEmpty) return '';
    final parts = <String>[];
    final q = i.qty;
    if (q > 0) {
      parts.add(q == q.roundToDouble() ? q.toInt().toString() : q.toString());
    }
    final unit = i.unitImperial.trim();
    if (unit.isNotEmpty) parts.add(unit);
    parts.add(item);
    return parts.join(' ');
  }

  static String _seoDescription(Recipe r) {
    final zh = (r.titleZh ?? '').trim();
    final mins =
        r.totalTimeMin > 0 ? r.totalTimeMin : (r.prepTimeMin + r.cookTimeMin);
    final b = StringBuffer('How to cook ${r.title}');
    if (zh.isNotEmpty) b.write(' ($zh)');
    b.write(' at home, step by step');
    if (r.cuisine.trim().isNotEmpty) b.write(' — ${r.cuisine} cuisine');
    if (mins > 0) b.write(', ready in about $mins minutes');
    if (r.servingsBase > 0) b.write(', serves ${r.servingsBase}');
    b.write('. Exact quantities, per-step timings and the equipment you need.');
    return b.toString();
  }
}

/// 单步倒计时器：点开始 → 逐秒倒计时 → 可暂停/继续 → 结束打勾，可重置。
/// explicit=false 时时间为估算值（≈ 前缀提示）。
class _StepTimerChip extends StatefulWidget {
  final int seconds;
  final bool estimated;

  /// 计时结束时 Toast 里用（如 `Step 3`）。
  final String? stepLabel;

  /// V1.1：只对 15 分钟以内的步骤提供本地倒计时（更长的属于腌制/炖煮，
  /// 该用手机自带闹钟，页面内倒计时没意义还容易误以为要守着）。
  static const int kMaxCountdownSeconds = 900;

  const _StepTimerChip({
    required this.seconds,
    this.estimated = false,
    this.stepLabel,
  });

  /// `1h20m` / `45m` / `30s`
  static String humanize(int seconds) {
    if (seconds <= 0) return '0s';
    if (seconds < 60) return '${seconds}s';
    final m = seconds ~/ 60;
    if (m < 60) return '${m}m';
    final h = m ~/ 60;
    final rem = m % 60;
    return rem == 0 ? '${h}h' : '${h}h${rem}m';
  }

  @override
  State<_StepTimerChip> createState() => _StepTimerChipState();
}

class _StepTimerChipState extends State<_StepTimerChip> {
  late int _remaining = widget.seconds;
  Timer? _timer;
  bool _running = false;
  bool _done = false;
  // QA4.1：墙钟截止点——切后台/锁屏回来按真实时间扣减。
  DateTime? _deadline;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _toggle() {
    if (_done) {
      _reset();
      return;
    }
    setState(() {
      if (_running) {
        _remaining = _deadline!.difference(DateTime.now()).inSeconds;
        if (_remaining < 0) _remaining = 0;
        _timer?.cancel();
        _running = false;
      } else {
        _running = true;
        _deadline = DateTime.now().add(Duration(seconds: _remaining));
        _timer = Timer.periodic(const Duration(seconds: 1), (_) {
          if (!mounted) return;
          setState(() {
            _remaining = _deadline!.difference(DateTime.now()).inSeconds;
            if (_remaining <= 0) {
              _remaining = 0;
              _done = true;
              _running = false;
              _timer?.cancel();
              // V1.1：计时结束弹 Toast（Web 无本地通知，用 SnackBar 替代）
              _notifyDone();
            }
          });
        });
      }
    });
  }

  /// 倒计时到点提示。
  void _notifyDone() {
    final label = widget.stepLabel;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      duration: const Duration(seconds: 4),
      content: Text(zx(
        '⏰ Timer done — ${label == null ? 'this step' : label} is ready',
        '⏰ 计时结束 —— ${label == null ? '这一步' : label}可以继续了',
      )),
    ));
  }

  void _reset() {
    _timer?.cancel();
    _deadline = null;
    setState(() {
      _remaining = widget.seconds;
      _running = false;
      _done = false;
    });
  }

  static String _fmt(int s) =>
      '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // V1.1：超过 15 分钟的步骤不给本地倒计时，只给静态时长提示。
    if (widget.seconds > _StepTimerChip.kMaxCountdownSeconds) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.timer_outlined, size: 16),
          const SizedBox(width: 4),
          Text(
            zx(
              '⏱ ${_StepTimerChip.humanize(widget.seconds)} — long rest/marinate, use your own alarm',
              '⏱ ${_StepTimerChip.humanize(widget.seconds)} —— 长时间腌制/炖煮，请用手机闹钟',
            ),
            style: const TextStyle(fontSize: 12.5),
          ),
        ]),
      );
    }
    final bg = _done
        ? theme.colorScheme.primaryContainer
        : _running
            ? theme.colorScheme.tertiaryContainer
            : theme.colorScheme.surfaceContainerHighest;
    return Wrap(spacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
      InkWell(
        onTap: _toggle,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            if (_done) ...[
              const Icon(Icons.check_circle, size: 16),
              const SizedBox(width: 4),
              Text(zx('Done!', '完成！'), style: const TextStyle(fontSize: 13)),
            ] else ...[
              if (widget.estimated && !_running && _remaining == widget.seconds)
                Text('≈', style: TextStyle(fontSize: 13, color: theme.hintColor)),
              const Icon(Icons.timer, size: 16),
              const SizedBox(width: 4),
              Text(_fmt(_remaining), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
              const SizedBox(width: 6),
              // V1.1：未启动时给明确的 [Start]，避免只靠一个播放图标让人猜
              if (!_running && _remaining == widget.seconds)
                Text(zx('Start', '开始'),
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.primary))
              else
                Icon(_running ? Icons.pause : Icons.play_arrow, size: 16),
            ],
          ]),
        ),
      ),
      if (_running || _remaining != widget.seconds)
        ActionChip(
          label: const Icon(Icons.restart_alt, size: 16),
          visualDensity: VisualDensity.compact,
          onPressed: _reset,
        ),
    ]);
  }
}

/// 社区评分：外观/香气/口味均分 + 综合分（community_ratings 表）。
class _CommunityRatingSection extends ConsumerWidget {
  final String recipeId;
  const _CommunityRatingSection({required this.recipeId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final async = ref.watch(communityRatingProvider(recipeId));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(zx('Community rating', '社区评分'), style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        async.when(
          loading: () => const Padding(
            padding: EdgeInsets.all(12),
            child: Center(child: SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))),
          ),
          error: (e, _) => Text('${zx('Failed to load rating', '评分加载失败')}: $e',
              style: theme.textTheme.bodySmall),
          data: (CommunityRating? cr) {
            if (cr == null || cr.ratingCount == 0) {
              return Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                    zx('No community ratings yet — cook this dish and rate it!',
                        '还没有社区评分 —— 做完这道菜去打卡页评分吧！'),
                    style: theme.textTheme.bodySmall),
              );
            }
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(children: [
                  _bar(context, '🎨', zx('Look', '外观'), cr.avgAppearance),
                  _bar(context, '👃', zx('Aroma', '香气'), cr.avgAroma),
                  _bar(context, '😋', zx('Taste', '口味'), cr.avgTaste),
                  const Divider(height: 16),
                  Row(children: [
                    Text(
                        zx('Overall ${cr.overallScore.toStringAsFixed(1)}',
                            '综合 ${cr.overallScore.toStringAsFixed(1)}'),
                        style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
                    const Spacer(),
                    Text(zx('${cr.ratingCount} ratings', '${cr.ratingCount} 人评分'),
                        style: theme.textTheme.bodySmall),
                  ]),
                ]),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _bar(BuildContext context, String emoji, String label, double score) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(children: [
        SizedBox(
            width: 110,
            child: Text('$emoji $label',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall)),
        Expanded(
          child: LinearProgressIndicator(
            value: score / 5,
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        SizedBox(
          width: 40,
          child: Text(score.toStringAsFixed(1),
              textAlign: TextAlign.end, style: theme.textTheme.bodySmall),
        ),
      ]),
    );
  }
}


/// 「我按自己的做法做过」→ 发到社区（V1.5 发布链路在菜谱页的入口）。
class _PostMyVersionCta extends ConsumerStatefulWidget {
  final Recipe recipe;
  const _PostMyVersionCta({required this.recipe});

  @override
  ConsumerState<_PostMyVersionCta> createState() => _PostMyVersionCtaState();
}

class _PostMyVersionCtaState extends ConsumerState<_PostMyVersionCta> {
  bool _busy = false;

  Future<void> _post() async {
    if (!AuthGate.ensure(context, reason: 'comment')) return;
    setState(() => _busy = true);
    final id = await showPostRecipeSheet(context, seed: widget.recipe);
    if (!mounted) return;
    setState(() => _busy = false);
    if (id == null) return;
    final post = await ref.read(communityPostProvider(id).future);
    if (!mounted) return;
    if (post != null) {
      await showShareSheet(
        context,
        ShareTarget.adjusted(
          title: post.recipeTitle ?? post.title,
          postId: post.id,
          imageUrl: post.photoUrl,
          headline: post.changesText.length > 80
              ? '${post.changesText.substring(0, 78)}…'
              : post.changesText,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(Icons.edit_note, color: theme.colorScheme.onPrimaryContainer),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(zx('Cooked it your way?', '按你的做法做过？'),
                    style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: theme.colorScheme.onPrimaryContainer)),
                const SizedBox(height: 2),
                Text(zx('Post your changes so the next cook can copy them.',
                        '把你的改动发到社区，下一个人照着做。'),
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: theme.colorScheme.onPrimaryContainer)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          FilledButton(
            onPressed: _busy ? null : _post,
            child: Text(zx('Post', '发布')),
          ),
        ],
      ),
    );
  }
}
