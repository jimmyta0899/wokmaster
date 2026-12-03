import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/l10n/zh_annotation.dart';
import '../../core/utils/time_format.dart';
import '../../core/utils/taste_learning.dart';
import '../../data/models/recipe.dart';
import '../../data/models/taste_profile.dart';
import '../../providers/recipe_providers.dart';
import '../../providers/taste_profile_provider.dart';

/// 流动式引导（spec v3 §四）：
/// Step1 几道菜 → Step2 愿意花多少时间（选项随道数变化）→ Step3 挑战度 → 结果。
/// 结果 = 组合套餐（1 主菜 + N-1 副菜搭配）；
/// 基础用户限看 3 个组合，付费用户（subscriptions active）不限。
/// 与注册问卷（/onboarding）完全独立。

/// 一套组合：主菜在前，副菜在后。
class _Combo {
  final List<Recipe> dishes;
  const _Combo(this.dishes);
  int get totalMin => dishes.fold(0, (s, r) => s + r.totalTimeMin);
  String get name =>
      dishes.map((d) => d.titleZh?.isNotEmpty == true ? d.titleZh! : d.title).join(' + ');
}

/// 免费层开放 150 道组合供新用户试用，Pro 的价值放在课程/技能树/独家内容。
const _freeComboLimit = 150;
const _maxCombos = 150;
const _mains = {'stir_fry', 'braise', 'steam', 'roast', 'stew'};

/// 由候选菜谱生成组合：每个组合 1 主菜 + (N-1) 副菜；副菜轮转分配保证多样。
/// QA2.2 防混搭：同一组合的副菜避免同 dish_type 堆叠（不全凉菜/全汤/全沙拉）。
List<_Combo> _buildCombos(List<Recipe> list, int dishCount) {
  if (dishCount <= 1) {
    return [for (final r in list.take(_maxCombos)) _Combo([r])];
  }
  final mains = list.where((r) => _mains.contains(r.dishType)).toList();
  final sides = list.where((r) => !_mains.contains(r.dishType)).toList();
  final combos = <_Combo>[];
  if (mains.isEmpty) mains.addAll(list.take(_maxCombos));
  const singletonTypes = {'cold', 'salad', 'soup'}; // 同类型副菜一道封顶
  for (var i = 0; i < mains.length && combos.length < _maxCombos; i++) {
    final dishes = <Recipe>[mains[i]];
    final usedTypes = <String>{};
    for (var k = 0; k < dishCount - 1; k++) {
      Recipe? pick;
      for (var off = 0; off < sides.length; off++) {
        final cand = sides[(i * (dishCount - 1) + k + off) % sides.length];
        if (dishes.contains(cand)) continue;
        if (singletonTypes.contains(cand.dishType) &&
            !usedTypes.add(cand.dishType ?? '')) {
          continue; // 该类型已有副菜，跳过换下一个
        }
        pick = cand;
        break;
      }
      if (pick == null) break;
      dishes.add(pick);
      if (singletonTypes.contains(pick.dishType)) usedTypes.add(pick.dishType!);
    }
    if (dishes.length == dishCount) combos.add(_Combo(dishes));
  }
  return combos;
}

class TonightPage extends ConsumerStatefulWidget {
  const TonightPage({super.key});
  @override
  ConsumerState<TonightPage> createState() => _TonightPageState();
}

class _TonightPageState extends ConsumerState<TonightPage> {
  final _controller = PageController();
  int _step = 0; // 0 道数 / 1 时间 / 2 挑战度 / 3 结果

  int? _dishCount; // 1/2/3/4(=4+)
  int? _timeCap; // 分钟；9999 表示无上限
  String? _timeLabel;
  int _maxLevel = 2; // Easy=1, Medium=2, Challenging=99
  String? _challenge;

  static const _dishOpts = ['1', '2', '3', '4+'];
  static const _challengeOpts = const [
    ('🟢 Easy', 'easy', 1),
    ('🟡 Medium', 'medium', 2),
    ('🔴 Challenging', 'challenging', 99),
  ];

  // spec v3 §四 Step2：时间选项随 dish_count 变化
  List<(String, int)> get _timeOpts {
    switch (_dishCount) {
      case 1:
        return const [('15 min', 15), ('30 min', 30), ('45 min', 45)];
      case 2:
        return const [('30 min', 30), ('45 min', 45), ('60 min', 60)];
      case 3:
        return const [('45 min', 45), ('60 min', 60), ('90+ min', 9999)];
      default:
        return const [('60 min', 60), ('90 min', 90), ('120+ min', 9999)];
    }
  }

  late Future<List<Recipe>> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<List<Recipe>> _load() {
    return ref.read(recipeRepositoryProvider).fetchTonight(
          maxTotalTimeMin: _timeCap ?? 60,
          maxLevel: _maxLevel,
          filter: ref.read(recipeFilterProvider),
        );
  }

  void _next() {
    if (_step < 2) {
      _controller.nextPage(duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
      setState(() => _step++);
    } else {
      setState(() {
        _step = 3;
        _future = _load();
      });
    }
  }

  void _restart() {
    _controller.jumpToPage(0);
    setState(() {
      _step = 0;
      _dishCount = null;
      _timeCap = null;
      _timeLabel = null;
      _challenge = null;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final titles = [
      zx('How many dishes am I looking at?', '想做几道菜？'),
      zx('How much time am I willing to spend?', '愿意花多少时间？'),
      zx('How challenging do I want it?', '想要多大挑战？'),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(zx("What are you cooking tonight?", '今晚做什么？'))),
      body: Column(children: [
        if (_step < 3) ...[
          LinearProgressIndicator(value: (_step + 1) / 3, minHeight: 5),
          Expanded(
            child: PageView(
              controller: _controller,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _pick(title: titles[0], children: [
                  for (final d in _dishOpts)
                    _card(d, _dishCount.toString() == d || (_dishCount == 4 && d == '4+'), () {
                      setState(() => _dishCount = d == '4+' ? 4 : int.parse(d));
                    }),
                ]),
                _pick(title: titles[1], children: [
                  for (final o in _timeOpts)
                    _card(o.$1, _timeCap == o.$2, () {
                      setState(() { _timeCap = o.$2; _timeLabel = o.$1; });
                    }),
                ]),
                _pick(title: titles[2], children: [
                  for (final o in _challengeOpts)
                    _card(o.$1, _challenge == o.$2, () {
                      setState(() { _challenge = o.$2; _maxLevel = o.$3; });
                    }),
                ]),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: (_step == 0 ? _dishCount != null : _step == 1 ? _timeCap != null : _challenge != null)
                    ? _next
                    : null,
                child: Text(_step == 2 ? zx('Show me recipes', '给我看菜谱') : zx('Next', '下一步')),
              ),
            ),
          ),
        ] else
          Expanded(
            child: FutureBuilder<List<Recipe>>(
              future: _future,
              builder: (context, snap) {
                final header = Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                  child: Row(children: [
                    Expanded(
                      child: Text(
                        zx('$_dishCount dish${_dishCount! > 1 ? 'es' : ''} · under ${_timeLabel ?? ''} · $_challenge',
                            '$_dishCount 道菜 · $_timeLabel 内 · $_challenge'),
                        style: theme.textTheme.titleSmall,
                      ),
                    ),
                    TextButton(onPressed: _restart, child: Text(zx('Restart', '重来'))),
                  ]),
                );
                if (snap.connectionState == ConnectionState.waiting) {
                  return Column(children: [header, const Expanded(child: Center(child: CircularProgressIndicator()))]);
                }
                if (snap.hasError) {
                  return Column(children: [header, Expanded(child: Center(child: Text('Error: ${snap.error}')))]);
                }
                var list = snap.data ?? const <Recipe>[];
                // P2-9：画像驱动排序（改动推荐顺序，不过滤候选）。
                final taste = ref.watch(tasteProfileProvider).valueOrNull;
                list = rankRecipes(list, taste ?? TasteProfile.neutral());
                final combos = _buildCombos(list, _dishCount!);
                final isPro = ref.watch(isProProvider).valueOrNull ?? false;
                final visible = isPro ? combos : combos.take(_freeComboLimit).toList();
                final locked = combos.length - visible.length;
                final hint = _dishCount! >= 2
                    ? zx('Each combo pairs a main with sides — avoid all-soup / all-cold meals.',
                        '每个组合 = 1 主菜 + 副菜搭配，避免全汤/全凉菜。')
                    : null;
                return ListView(
                  padding: const EdgeInsets.only(bottom: 24),
                  children: [
                    header,
                    if (hint != null)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                        child: Text(hint, style: theme.textTheme.bodySmall),
                      ),
                    if (combos.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(32),
                        child: Column(children: [
                          const Icon(Icons.search_off, size: 40),
                          const SizedBox(height: 8),
                          // QA2.2：极端组合（如 15 分钟 + Challenging）优雅降级，不白屏。
                          Text(
                            zx(
                                'No combo fits ${_timeLabel ?? ''} for ${_challenge ?? ''}. Try removing a dish or extending time.',
                                '$_timeLabel 做 ${_challenge ?? ''} 的组合太难了 —— 试试减一道菜或延长时间。'),
                            textAlign: TextAlign.center,
                          ),
                        ]),
                      )
                    else ...[
                      for (var i = 0; i < visible.length; i++)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                          child: _ComboCard(combo: visible[i], index: i + 1),
                        ),
                      if (locked > 0)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: theme.colorScheme.outlineVariant),
                            ),
                            child: Column(children: [
                              const Icon(Icons.lock_outline),
                              const SizedBox(height: 6),
                              Text(
                                zx('$locked more combos for you', '还有 $locked 个组合适合你'),
                                style: theme.textTheme.titleSmall,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                zx('Free shows 3 picks tonight. Pro adds the technique system and all 1,216 recipes.',
                                    '免费版今晚给 3 个组合；Pro 加技法体系与全部 1,216 道菜。'),
                                style: theme.textTheme.bodySmall,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 8),
                              FilledButton.tonal(
                                onPressed: () => context.push('/pro'),
                                child: Text(zx('See Pro', '看看 Pro')),
                              ),
                            ]),
                          ),
                        ),
                    ],
                  ],
                );
              },
            ),
          ),
      ]),
    );
  }

  Widget _pick({required String title, required List<Widget> children}) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: theme.textTheme.headlineSmall),
        const SizedBox(height: 16),
        ...children,
      ]),
    );
  }

  Widget _card(String label, bool selected, VoidCallback onTap) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: selected ? theme.colorScheme.primaryContainer : theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            child: Row(children: [
              Expanded(child: Text(label)),
              if (selected) Icon(Icons.check_circle, color: theme.colorScheme.primary, size: 20),
            ]),
          ),
        ),
      ),
    );
  }
}

/// 一套组合卡片：组合序号 + 总时长 + 每道菜（点击进详情）。
class _ComboCard extends StatelessWidget {
  final _Combo combo;
  final int index;
  const _ComboCard({required this.combo, required this.index});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 4),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Text(zx('Combo $index', '组合 $index'),
                style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
            const Spacer(),
            Icon(Icons.schedule, size: 14, color: theme.hintColor),
            const SizedBox(width: 4),
            Text(zx('~${formatMinutes(combo.totalMin)} total', '共约 ${formatMinutes(combo.totalMin)}'),
                style: theme.textTheme.bodySmall),
          ]),
          const SizedBox(height: 4),
          for (final r in combo.dishes)
            ListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              title: Text(
                r.titleZh?.isNotEmpty == true ? '${r.title} · ${r.titleZh}' : r.title,
              ),
              subtitle: Text(zx('${formatMinutes(r.totalTimeMin)} · Lv ${r.difficultyLevel}',
                  '${formatMinutes(r.totalTimeMin)} · 难度 Lv ${r.difficultyLevel}')),
              trailing: _mains.contains(r.dishType)
                  ? Chip(
                      label: Text(zx('Main', '主菜'), style: const TextStyle(fontSize: 11)),
                      visualDensity: VisualDensity.compact,
                    )
                  : null,
              onTap: () => context.push('/recipe/${r.slug ?? r.id}'),
            ),
        ]),
      ),
    );
  }
}
