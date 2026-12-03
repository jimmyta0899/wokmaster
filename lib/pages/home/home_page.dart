import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/l10n/zh_annotation.dart';
import '../../core/services/supabase_service.dart';
import '../../core/widgets/glass_dock.dart';
import '../../core/widgets/ink_icon.dart';
import '../../core/widgets/porcelain_frame.dart';
import '../../core/widgets/recipe_card.dart';
import '../../core/theme/design_tokens.dart';
import '../../data/models/recipe.dart';
import '../../data/shortcut_catalog.dart';
import '../../providers/cart_provider.dart';
import '../../providers/recipe_providers.dart';
import '../browse/browse_page.dart';
import '../community/community_page.dart';
import '../growth/growth_page.dart';
import '../profile/profile_page.dart';

/// 首页：底部导航 Home / Browse / Search / Profile。
///
/// 快捷入口（vibe / quick picks / cuisine）是**两级结构**：
/// 落地菜单 → 某个入口的结果页；结果页左上角（以及面包屑）都能退回上级菜单。
class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomePage> {
  int _tab = 0;
  Shortcut? _sel; // null = 落地菜单；非空 = 在某个快捷入口的结果页
  final _searchController = TextEditingController();
  String _query = '';
  // SOP4：搜索 300ms 防抖——连续输入不刷库，停顿后才触发。
  Timer? _searchDebounce;

  @override
  void dispose() {
    _searchController.dispose();
    _searchDebounce?.cancel();
    super.dispose();
  }

  void _open(Shortcut s) => setState(() {
        _sel = s;
        _tab = 0;
      });

  /// 退回上级菜单（结果页 → 落地菜单）。
  void _backToMenu() => setState(() => _sel = null);

  void _onSearchChanged(String v) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 300), () {
      if (mounted) setState(() => _query = v);
    });
  }

  @override
  Widget build(BuildContext context) {
    final onHome = _tab == 0;
    final inResults = onHome && _sel != null;
    final tabs = [
      _HomeFeed(sel: _sel, onOpen: _open, onBack: _backToMenu),
      const BrowsePage(),
      const CommunityPage(),
      _SearchTab(
        controller: _searchController,
        query: _query,
        onChanged: _onSearchChanged,
      ),
      const GrowthPage(),
      const ProfilePage(),
    ];
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        // 关键：进了任何快捷入口都要能一键回菜单，不能把用户困住。
        leading: inResults
            ? IconButton(
                tooltip: zx('Back to the menu', '返回上级菜单'),
                icon: const Icon(Icons.arrow_back),
                onPressed: _backToMenu,
              )
            : null,
        title: Text(inResults
            ? _sel!.label
            : (_tab == 2 ? 'Community' : 'WokMaster')),
        actions: [
          // P2-7：周计划入口（排一周 → 按过道生成购物清单）。
          IconButton(
            tooltip: 'Weekly plan',
            icon: const Icon(Icons.calendar_month_outlined),
            onPressed: () => context.push('/plan'),
          ),
          // SOP5：购物清单入口（含数量角标）。
          Consumer(builder: (context, ref, _) {
            final count = ref.watch(cartProvider).items.length;
            return IconButton(
              tooltip: 'Shopping list',
              icon: Badge(
                isLabelVisible: count > 0,
                label: Text('$count'),
                child: const Icon(Icons.shopping_cart_outlined),
              ),
              onPressed: () => context.push('/list'),
            );
          }),
        ],
      ),
      body: IndexedStack(index: _tab, children: tabs),
      bottomNavigationBar: GlassDock(
        index: _tab,
        onTap: (i) => setState(() {
          _tab = i;
          if (i == 0) _sel = null; // 点 Home = 回菜单
        }),
        items: const [
          GlassDockItem(
              icon: Icons.home_outlined,
              activeIcon: Icons.home_rounded,
              label: 'Home'),
          GlassDockItem(
              icon: Icons.grid_view_outlined,
              activeIcon: Icons.grid_view_rounded,
              label: 'Browse'),
          GlassDockItem(
              icon: Icons.forum_outlined,
              activeIcon: Icons.forum_rounded,
              label: 'Feed'),
          GlassDockItem(
              icon: Icons.search_outlined,
              activeIcon: Icons.search_rounded,
              label: 'Search'),
          GlassDockItem(
              icon: Icons.insights_outlined,
              activeIcon: Icons.insights_rounded,
              label: 'Growth'),
          GlassDockItem(
              icon: Icons.person_outline_rounded,
              activeIcon: Icons.person_rounded,
              label: 'You'),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// 首页 Feed：落地菜单 / 快捷入口结果页
// ---------------------------------------------------------------------------
class _HomeFeed extends ConsumerStatefulWidget {
  final Shortcut? sel;
  final ValueChanged<Shortcut> onOpen;
  final VoidCallback onBack;
  const _HomeFeed({required this.sel, required this.onOpen, required this.onBack});

  @override
  ConsumerState<_HomeFeed> createState() => _HomeFeedState();
}

class _HomeFeedState extends ConsumerState<_HomeFeed> {
  /// 已展开的分组入口（Party Alternatives / Quick Snack）。
  final Set<String> _expanded = {};
  bool _showAllCuisines = false;

  @override
  Widget build(BuildContext context) {
    if (widget.sel != null) {
      return _ShortcutResults(sh: widget.sel!, onBack: widget.onBack);
    }
    return _menu(context);
  }

  /// INBOX v63 改 1：首屏定位语。
  /// 卖点从「菜谱多」改成「一定能做成功」：灶具/锅具适配 + 火候 + 份量换算。
  Widget _positioningHero(BuildContext context, ThemeData theme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '1,216 Recipes. 200 Free.',
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            zx('Cook it right — in your kitchen.',
                '在你家厨房，一次做对。'),
            style: theme.textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700, height: 1.2),
          ),
          const SizedBox(height: 6),
          Text(
            zx(
              'Stove-matched heat, exact grams and serving math — so the dish works on your equipment, not just in the video.',
              '按你的灶具改火候、按克数给配料、按人数自动换算 —— 在你的设备上也能成，不只在视频里好看。',
            ),
            style: theme.textTheme.bodySmall?.copyWith(height: 1.45),
          ),
        ],
      ),
    );
  }

  Widget _menu(BuildContext context) {
    final theme = Theme.of(context);
    // 计数失败不强阻塞：没有计数就把数字省掉，入口照样可点。
    final facets = ref.watch(facetCountsProvider).valueOrNull ??
        const <String, Map<String, int>>{};
    final hasCounts = facets.isNotEmpty;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        // INBOX v63 改 0/1：首屏先给数字锚 slogan，再卖「在你厨房里做成功」，
        // 不把菜谱数量当第一卖点。
        EntranceAnimation(index: 0, child: _positioningHero(context, theme)),
        const SizedBox(height: 14),
        // 横版头图：女孩与熊猫完整显示；左侧宣纸留白区叠放「冰箱 / 今晚吃什么」两入口
        EntranceAnimation(
          index: 0,
          child: MascotPortrait(
            leftSlots: [
              _entry(context, const InkIcon.bamboo(size: 26),
                  "What's in my fridge?", () => context.push('/fridge'),
                  compact: true),
              _entry(context, const InkIcon.wok(size: 26),
                  'What are you cooking tonight?', () => context.push('/tonight'),
                  compact: true),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // 饭搭子
        EntranceAnimation(
          index: 2,
          child: _buddyEntry(context, theme),
        ),
        const SizedBox(height: 14),

        // 下面每一个板块都有独立青花瓷框
        EntranceAnimation(
          index: 3,
          child: _section(
            theme,
            en: 'Jump into a vibe',
            zh: '选个调性',
            body: _chips(context, ShortcutCatalog.vibe, facets, hasCounts),
          ),
        ),
        const SizedBox(height: 14),

        EntranceAnimation(
          index: 4,
          child: _section(
            theme,
            en: 'Quick picks',
            zh: '快捷选菜',
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: _quickPicks(context, facets, hasCounts),
            ),
          ),
        ),
        const SizedBox(height: 14),

        EntranceAnimation(
          index: 5,
          child: _section(
            theme,
            en: 'Pick a cuisine',
            zh: '选菜系',
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _chips(
                  context,
                  _showAllCuisines
                      ? [...ShortcutCatalog.cuisines, ...ShortcutCatalog.moreCuisines]
                      : ShortcutCatalog.cuisines,
                  facets,
                  hasCounts,
                ),
                if (ShortcutCatalog.moreCuisines.isNotEmpty)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: () =>
                          setState(() => _showAllCuisines = !_showAllCuisines),
                      icon: Icon(
                          _showAllCuisines
                              ? Icons.expand_less
                              : Icons.add_circle_outline,
                          size: 18),
                      label: Text(_showAllCuisines
                          ? zx('Show fewer cuisines', '收起菜系')
                          : zx('More cuisines (${ShortcutCatalog.moreCuisines.length})',
                              '更多菜系 (${ShortcutCatalog.moreCuisines.length})')),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),

        EntranceAnimation(
          index: 6,
          child: _section(
            theme,
            en: 'Recommended for you',
            zh: '为你推荐',
            body: _feed(context),
          ),
        ),
      ],
    );
  }

  /// 每个板块 = 一块青花瓷框，标题在框内，四角卷云持续呼吸。
  Widget _section(
    ThemeData theme, {
    required String en,
    required String zh,
    required Widget body,
  }) {
    return PorcelainFrame(
      animated: true,
      radius: Tokens.rLg,
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(en,
                  style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700, color: Tokens.ink)),
              const SizedBox(width: 6),
              Text(zh,
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: Tokens.inkFaint)),
            ],
          ),
          const SizedBox(height: 10),
          body,
        ],
      ),
    );
  }

  List<Widget> _quickPicks(
      BuildContext context, Map<String, Map<String, int>> facets, bool hasCounts) {
    final theme = Theme.of(context);
    final groups = ShortcutCatalog.quickPicks.where((s) => s.isGroup).toList();
    final leaves = ShortcutCatalog.quickPicks.where((s) => !s.isGroup).toList();
    return [
      _chips(context, groups, facets, hasCounts, groupMode: true),
      // 子项缩进 + 左侧竖线，明确“这是上一行的下级”，否则和同级 chip 混在一起。
      for (final g in groups)
        if (_expanded.contains(g.key))
          Padding(
            padding: const EdgeInsets.only(left: 6, top: 8),
            child: Container(
              padding: const EdgeInsets.only(left: 10),
              decoration: BoxDecoration(
                border: Border(left: BorderSide(color: theme.dividerColor, width: 2)),
              ),
              child: _chips(context, g.children, facets, hasCounts, dense: true),
            ),
          ),
      const SizedBox(height: 8),
      _chips(context, leaves, facets, hasCounts),
    ];
  }

  /// 一排 chip。数量为 0 的入口直接隐藏（避免点进去没菜）；
  /// 有 children 的入口点击是“展开子项”，不是跳转。
  Widget _chips(
    BuildContext context,
    List<Shortcut> items,
    Map<String, Map<String, int>> facets,
    bool hasCounts, {
    bool groupMode = false,
    bool dense = false,
  }) {
    final theme = Theme.of(context);
    final visible = items.where((s) {
      if (!hasCounts) return true;
      final n = s.countIn(facets);
      return n == null || n > 0;
    }).toList();
    if (visible.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Text(zx('No recipes in this group yet.', '该分组暂无菜谱。'),
            style: theme.textTheme.bodySmall?.copyWith(color: theme.hintColor)),
      );
    }
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final s in visible)
          Builder(builder: (context) {
            final n = s.countIn(facets);
            final label = (!hasCounts || n == null) ? s.label : '${s.label} · $n';
            final open = _expanded.contains(s.key);
            return ActionChip(
              visualDensity: dense ? VisualDensity.compact : null,
              labelPadding: dense ? const EdgeInsets.symmetric(horizontal: 2) : null,
              label: Row(mainAxisSize: MainAxisSize.min, children: [
                Text(label, style: TextStyle(fontSize: dense ? 12 : 13)),
                if (groupMode && s.isGroup)
                  Icon(open ? Icons.expand_less : Icons.expand_more, size: 16),
              ]),
              onPressed: () {
                if (groupMode && s.isGroup) {
                  setState(() {
                    if (open) {
                      _expanded.remove(s.key);
                    } else {
                      _expanded.add(s.key);
                    }
                  });
                  return;
                }
                widget.onOpen(s);
              },
            );
          }),
      ],
    );
  }

  Widget _feed(BuildContext context) {
    final theme = Theme.of(context);
    final recipesAsync = ref.watch(recipesProvider);
    return recipesAsync.when(
      loading: () => const Padding(
          padding: EdgeInsets.all(24), child: Center(child: CircularProgressIndicator())),
      error: (e, _) => _ErrorBox(message: '$e'),
      data: (list) {
        if (list.isEmpty) {
          // 空态三种成因：忌口过滤太严 / 账号问卷未落库（RLS 拦截）/ 真的没数据。
          // 无论哪种都必须给出口，绝不能只留一片空白。
          final strict = ref.watch(exclusionsProvider).isNotEmpty;
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(children: [
              const Icon(Icons.no_food, size: 40),
              const SizedBox(height: 8),
              Text(
                strict
                    ? zx('No recipes match your strict diet.', '没有符合你严格忌口的菜谱。')
                    : zx('Your feed is empty.', '你的推荐暂时是空的。'),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Text(
                zx(
                    'If you just signed in on a new device, finish the 6 questions — your feed unlocks once they are saved.',
                    '如果你刚在新设备登录，请把 6 题问卷填完 —— 答案保存后推荐才会解锁。'),
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(color: theme.hintColor),
              ),
              const SizedBox(height: 12),
              FilledButton.tonal(
                onPressed: () => context.push('/onboarding'),
                child: Text(zx('Finish the 6 questions', '去填 6 题问卷')),
              ),
              if (strict) ...[
                const SizedBox(height: 8),
                FilledButton.tonal(
                  onPressed: () => context.push('/profile'),
                  child: Text(zx('Adjust my diet', '调整我的忌口')),
                ),
              ],
              TextButton.icon(
                onPressed: () => ref.invalidate(recipesProvider),
                icon: const Icon(Icons.refresh, size: 16),
                label: Text(zx('Reload recipes', '重新加载菜谱')),
              ),
            ]),
          );
        }
        return Column(
            children: list
                .map((r) => Padding(
                    padding: const EdgeInsets.only(bottom: 12), child: RecipeCard(recipe: r)))
                .toList());
      },
    );
  }

  /// 饭搭子入口：一起选菜 / 一起做一顿饭。青花瓷纹样底 + 熊猫点睛。
  Widget _buddyEntry(BuildContext context, ThemeData theme) {
    return _AnimatedPorcelainEntry(
      onTap: () => context.push('/events'),
      borderRadius: 16,
      child: PorcelainFrame.pattern(
        animated: true,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            const InkIcon.panda(size: 36),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(zx('Claim my dishes for a Potluck', '认领我的菜，凑一桌'),
                      style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700, color: Tokens.ink)),
                  const SizedBox(height: 2),
                  Text(
                    zx('Share a link, pick the dishes together, claim what you cook.',
                        '发个链接，一起决定吃什么，各自认领要做的菜。'),
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: Tokens.inkSoft),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Tokens.porcelain),
          ],
        ),
      ),
    );
  }

  Widget _entry(BuildContext context, Widget icon, String label, VoidCallback onTap,
      {bool compact = false}) {
    final theme = Theme.of(context);
    return _AnimatedPorcelainEntry(
      onTap: onTap,
      borderRadius: 16,
      child: PorcelainFrame(
        animated: true,
        padding: compact
            ? const EdgeInsets.symmetric(vertical: 10, horizontal: 12)
            : const EdgeInsets.symmetric(vertical: 18, horizontal: 10),
        child: compact
            ? Row(
                children: [
                  icon,
                  const SizedBox(width: 8),
                  Expanded(
                    // INBOX v46 任务2：402px 下头图左侧槽位只有约 66px 文字宽，
                    // 12px/2 行会把 "What are you cooking tonight?" 断成
                    // "What are you / you"（无省略号）。降到 10.5px、放宽到
                    // 4 行并给规范省略号，两句都能完整落在卡片里。
                    child: Text(label,
                        textAlign: TextAlign.left,
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium?.copyWith(
                            color: Tokens.ink,
                            fontWeight: FontWeight.w600,
                            fontSize: 10.5,
                            height: 1.15)),
                  ),
                ],
              )
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  icon,
                  const SizedBox(height: 8),
                  Text(label,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleSmall?.copyWith(
                          color: Tokens.ink, fontWeight: FontWeight.w600)),
                ],
              ),
      ),
    );
  }
}

/// 带悬停/点击缩放动画的瓷框入口包装器。
class _AnimatedPorcelainEntry extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double borderRadius;
  const _AnimatedPorcelainEntry({
    required this.child,
    this.onTap,
    this.borderRadius = 16,
  });

  @override
  State<_AnimatedPorcelainEntry> createState() => _AnimatedPorcelainEntryState();
}

class _AnimatedPorcelainEntryState extends State<_AnimatedPorcelainEntry>
    with SingleTickerProviderStateMixin {
  late final AnimationController _scaleCtrl;
  late final Animation<double> _scaleAnim;
  bool _hovering = false;

  @override
  void initState() {
    super.initState();
    _scaleCtrl = AnimationController(
      duration: const Duration(milliseconds: 120),
      vsync: this,
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.96).animate(
      CurvedAnimation(parent: _scaleCtrl, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _scaleCtrl.dispose();
    super.dispose();
  }

  void _onTapDown(_) => _scaleCtrl.forward();
  void _onTapUp(_) => _scaleCtrl.reverse();
  void _onTapCancel() => _scaleCtrl.reverse();
  void _onEnter(_) => setState(() => _hovering = true);
  void _onExit(_) => setState(() => _hovering = false);

  @override
  Widget build(BuildContext context) {
    final scale = _hovering ? 1.02 : _scaleAnim.value;
    return MouseRegion(
      onEnter: _onEnter,
      onExit: _onExit,
      child: GestureDetector(
        onTapDown: _onTapDown,
        onTapUp: _onTapUp,
        onTapCancel: _onTapCancel,
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: scale,
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeOut,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 120),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              boxShadow: _hovering ? Tokens.shadowMd : null,
            ),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

/// 快捷入口结果页（含返回上级菜单）。
class _ShortcutResults extends ConsumerWidget {
  final Shortcut sh;
  final VoidCallback onBack;
  const _ShortcutResults({required this.sh, required this.onBack});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final async = ref.watch(shortcutRecipesProvider(sh.key));
    final facets =
        ref.watch(facetCountsProvider).valueOrNull ?? const <String, Map<String, int>>{};
    final count = async.valueOrNull?.length;
    final expected = sh.countIn(facets);
    // 三种情况分开说清楚，不能笼统写成 “Showing X of Y”：
    // ① 真的被上限截断；② 被用户忌口过滤；③ 全部都在。
    final truncated = count != null &&
        expected != null &&
        count >= kShortcutFetchLimit &&
        expected > count;
    final dietFiltered =
        count != null && expected != null && expected > count && !truncated;
    final countLabel = count == null
        ? null
        : truncated
            ? zx('Showing $count of $expected', '显示前 $count 条 / 共 $expected 条')
            : dietFiltered
                ? zx('$count recipes · ${expected - count} filtered by your diet',
                    '$count 道菜 · 按忌口过滤掉 ${expected - count} 道')
                : zx('$count recipes', '$count 道菜');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 4, 16, 0),
          child: Row(children: [
            TextButton.icon(
              onPressed: onBack,
              icon: const Icon(Icons.arrow_back, size: 18),
              label: Text(zx('All shortcuts', '全部快捷入口')),
            ),
            const Spacer(),
            if (countLabel != null)
              Text(countLabel, style: theme.textTheme.bodySmall),
          ]),
        ),
        Expanded(
          child: async.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Padding(padding: const EdgeInsets.all(16), child: _ErrorBox(message: '$e')),
            data: (list) {
              if (list.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      const Icon(Icons.no_food, size: 40),
                      const SizedBox(height: 8),
                      Text(
                        zx('Nothing here yet — your dietary exclusions may have filtered them all out.',
                            '这里暂时没有菜 —— 可能是你的忌口把它们全过滤掉了。'),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      FilledButton.tonal(
                        onPressed: onBack,
                        child: Text(zx('Back to the menu', '返回上级菜单')),
                      ),
                    ]),
                  ),
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                itemCount: list.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (_, i) => RecipeCard(recipe: list[i]),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 搜索
// ---------------------------------------------------------------------------
class _SearchTab extends ConsumerStatefulWidget {
  final TextEditingController controller;
  final String query; // 防抖后的生效查询词
  final ValueChanged<String> onChanged;
  const _SearchTab({required this.controller, required this.query, required this.onChanged});
  @override
  ConsumerState<_SearchTab> createState() => _SearchTabState();
}

class _SearchTabState extends ConsumerState<_SearchTab> {
  Future<List<Recipe>>? _future;
  String? _forQuery;

  @override
  void didUpdateWidget(_SearchTab old) {
    super.didUpdateWidget(old);
    final q = widget.query.trim();
    if (q != _forQuery) {
      _forQuery = q;
      _future = q.isEmpty ? null : _doSearch(q);
    }
  }

  /// 搜索：别名扩展（西红柿→Tomato 同时搜）+ 用户忌口硬过滤。
  Future<List<Recipe>> _doSearch(String q) async {
    final repo = ref.read(recipeRepositoryProvider);
    final filter = ref.read(recipeFilterProvider).copyWith(savoryOnly: false);
    final extras = <String>[];
    if (!SupabaseService.isConfigured) {
      return repo.search(q, extraTerms: extras, filter: filter);
    }
    final c = SupabaseService.client;
    // 搜索：忌口/辣度/技能照常生效，但允许搜到酒和甜点（用户是主动找它）。
    try {
      final lq = q.toLowerCase();
      final aRes = await c
          .from('ingredient_alias')
          .select('alias_zh,alias_en,canonical_id')
          .or('alias_zh.ilike.%$lq%,alias_en.ilike.%$lq%')
          .limit(5);
      final rows = (aRes as List)
          .map((e) => Map<String, dynamic>.from(e as Map))
          .toList();
      final cids = rows
          .map((r) => r['canonical_id'] as String?)
          .whereType<String>()
          .toSet()
          .toList();
      if (cids.isNotEmpty) {
        final lRes = await c
            .from('ingredient_library')
            .select('id,ingredient_name')
            .inFilter('id', cids);
        for (final row in (lRes as List)) {
          final m = Map<String, dynamic>.from(row as Map);
          final name = (m['ingredient_name'] ?? '') as String;
          if (name.isNotEmpty) extras.add(name);
        }
      }
    } catch (_) {
      // 别名扩展失败不阻塞主搜索
    }
    return repo.search(q, extraTerms: extras, filter: filter);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: widget.controller,
            decoration: InputDecoration(
              hintText: zx('Search recipes…', '搜索菜谱（中英文均可）…'),
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              suffixIcon: widget.query.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        widget.controller.clear();
                        widget.onChanged('');
                      })
                  : null,
            ),
            onChanged: widget.onChanged,
            onSubmitted: widget.onChanged,
          ),
        ),
        Expanded(
          child: widget.query.trim().isEmpty
              ? Center(child: Text(zx('Try "Mapo" or "Kung Pao"', '试试搜「麻婆」或「宫保」')))
              : FutureBuilder<List<Recipe>>(
                  key: ValueKey(widget.query),
                  future: _future,
                  builder: (context, snap) {
                    if (snap.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (snap.hasError) return _ErrorBox(message: '${snap.error}');
                    final list = snap.data ?? const [];
                    // SOP4：无结果降级提示，不白屏。
                    if (list.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(zx(
                              'No matches. Try another keyword, or the dish may be hidden by your allergy settings.',
                              '没有匹配结果。换个关键词试试，或该菜谱因你的忌口设置被隐藏。')),
                        ),
                      );
                    }
                    return ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      itemCount: list.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (_, i) => RecipeCard(recipe: list[i]),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class _ErrorBox extends StatelessWidget {
  final String message;
  const _ErrorBox({required this.message});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: theme.colorScheme.errorContainer, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Icon(Icons.error_outline, color: theme.colorScheme.onErrorContainer),
          const SizedBox(width: 8),
          Expanded(
              child: Text(message,
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: theme.colorScheme.onErrorContainer))),
        ],
      ),
    );
  }
}
