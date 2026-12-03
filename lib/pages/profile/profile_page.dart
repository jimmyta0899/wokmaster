import 'dart:html' as html;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/l10n/zh_annotation.dart';
import '../../core/router/app_router.dart';
import '../../core/services/supabase_service.dart';
import '../../core/widgets/porcelain_frame.dart';
import '../../providers/recipe_providers.dart';
import '../../providers/community_providers.dart';

/// 个人资料：问卷偏好 + 硬过滤排除项编辑 + 经验/徽章/小课堂入口 + 订阅占位。
class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});
  @override
  ConsumerState<ProfilePage> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfilePage> {
  String _goal = '';
  String _occasion = '';
  String _shopping = 'both';
  String _measure = 'both';
  int _servings = 2;
  List<String> _exclusions = const [];
  bool _loaded = false;
  String _email = '';
  String? _inviteCode; // F3 邀请制：用户邀请码
  bool _inviteCodeLoading = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    var email = '';
    try {
      email = SupabaseService.client.auth.currentUser?.email ?? '';
    } catch (_) {}
    if (!mounted) return;
    setState(() {
      _email = email;
      _goal = p.getString('goal') ?? '';
      _occasion = p.getString('default_occasions') ?? '';
      _shopping = p.getString('shopping_pref') ?? 'both';
      _measure = p.getString('measurement_pref') ?? 'both';
      _servings = p.getInt('default_servings') ?? 2;
      _exclusions = p.getStringList('exclusions') ?? const [];
      _loaded = true;
      _loadInviteCode();
    });
  }

  Future<void> _loadInviteCode() async {
    setState(() => _inviteCodeLoading = true);
    try {
      final code = await ref.read(communityRepositoryProvider).fetchMyInviteCode();
      if (mounted) setState(() => _inviteCode = code);
    } catch (_) {
      if (mounted) setState(() => _inviteCode = null);
    } finally {
      if (mounted) setState(() => _inviteCodeLoading = false);
    }
  }

  Future<void> _removeExclusion(String v) async {
    final next = _exclusions.where((e) => e != v).toList();
    setState(() => _exclusions = next);
    ref.read(exclusionsProvider.notifier).state = next;
    final p = await SharedPreferences.getInstance();
    await p.setStringList('exclusions', next);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (!_loaded) return const Center(child: CircularProgressIndicator());
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        CircleAvatar(radius: 36, child: Text(_goal.isNotEmpty ? _goal[0] : 'W', style: const TextStyle(fontSize: 28))),
        const SizedBox(height: 12),
        Center(child: Text('WokMaster member', style: theme.textTheme.titleMedium)),
        const SizedBox(height: 20),
        // Growth system entries: Progress / Badges / Lessons
        PorcelainFrame(
          child: Column(children: [
            ListTile(
              leading: const Icon(Icons.trending_up),
              title: Text(zx('Progress', '成长')),
              subtitle: Text(zx('Skill tree · level titles', '技能树 · 等级称号')),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push('/progress'),
            ),
            ListTile(
              leading: const Icon(Icons.emoji_events),
              title: Text(zx('Badges', '徽章')),
              subtitle: Text(zx('Unlock achievements as you cook', '做菜打卡解锁成就')),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push('/badges'),
            ),
            ListTile(
              leading: const Icon(Icons.school),
              title: Text(zx('Lessons', '小课堂')),
              subtitle: Text(zx(
                  'Knife · heat · seasoning · timing — 20 lessons',
                  '刀工 · 火候 · 调味 · 时间 — 20 节课')),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push('/lessons'),
            ),
            // P2-9：口味画像（打卡/评分回流推荐权重），可查看可改。
            ListTile(
              leading: const Icon(Icons.psychology_outlined),
              title: Text(zx('Taste profile', '口味画像')),
              subtitle: Text(zx(
                  'Learned from your cooks — tunes Tonight picks',
                  '从你的做菜记录学到 —— 调整今晚推荐')),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push('/taste-profile'),
            ),
          ]),
        ),
        const SizedBox(height: 16),
        PorcelainFrame(
          child: ListTile(
            leading: const Icon(Icons.auto_stories_outlined),
            title: Text(zx('My cookbooks', '我的菜谱集')),
            subtitle: Text(zx('Group recipes and share the whole set',
                '把菜谱打包成组，整组分享')),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/collections'),
          ),
        ),
        const SizedBox(height: 16),
        PorcelainFrame(
          child: Column(children: [
            ListTile(leading: const Icon(Icons.flag), title: const Text('Goal'), trailing: Text(_goal.isEmpty ? '—' : _goal)),
            ListTile(leading: const Icon(Icons.group), title: const Text('Default servings'), trailing: Text('$_servings')),
            ListTile(leading: const Icon(Icons.calendar_today), title: const Text('Usual occasion'), trailing: Text(_occasion.isEmpty ? '—' : _occasion)),
            ListTile(leading: const Icon(Icons.store), title: const Text('Shopping'), trailing: Text(_shopping)),
            ListTile(leading: const Icon(Icons.straighten), title: const Text('Measurement'), trailing: Text(_measure)),
          ]),
        ),
        const SizedBox(height: 16),
        Text('Dietary exclusions (hard filter)', style: theme.textTheme.titleSmall),
        const SizedBox(height: 8),
        _exclusions.isEmpty
            ? const Text('None set.')
            : Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _exclusions.map((e) => InputChip(label: Text(e), onDeleted: () => _removeExclusion(e))).toList(),
              ),
        const SizedBox(height: 24),
        PorcelainFrame(
          child: ListTile(
            leading: const Icon(Icons.workspace_premium),
            // INBOX v63 改 2：Pro 不再卖「更多菜谱」。
            // 200 道免费菜全文可读；Pro 卖技法体系（灶具适配/火候/换算/失败排查）
            // + 全部 1,216 道。
            title: Text(zx('WokMaster Pro', 'WokMaster Pro')),
            subtitle: Text(ref.watch(isProProvider).valueOrNull == true
                ? zx('Pro — technique system + all 1,216 recipes',
                    'Pro —— 技法体系 + 全部 1,216 道')
                : zx(
                    'Free: 200 recipes, fully readable. Pro adds the technique system + all 1,216.',
                    '免费：200 道全文可读；Pro 加技法体系 + 全部 1,216 道。')),
            trailing: TextButton(
              onPressed: () => context.push('/pro'),
              child: Text(zx('See Pro', '看看 Pro')),
            ),
          ),
        ),
        const SizedBox(height: 12),
        // F3 邀请制：显示用户邀请码，供分享给朋友
        if (_inviteCode != null) ...[
          PorcelainFrame(
            child: ListTile(
              leading: const Icon(Icons.card_giftcard),
              title: Text(zx('Invite code', '邀请码')),
              subtitle: Text(zx('Share with friends to unlock premium lessons',
                  '分享给朋友，解锁高级课程')),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(_inviteCode!,
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(fontWeight: FontWeight.bold, letterSpacing: 1)),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.copy, size: 18),
                    tooltip: zx('Copy invite code', '复制邀请码'),
                    onPressed: () async {
                      await html.window.navigator.clipboard?.writeText(_inviteCode!);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(zx('Invite code copied', '邀请码已复制'))),
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
        ] else if (_inviteCodeLoading) ...[
          PorcelainFrame(
            child: ListTile(
              leading: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)),
              title: Text('Loading invite code...'),
            ),
          ),
          const SizedBox(height: 12),
        ],
        OutlinedButton.icon(
          onPressed: () async {
            // 重新做问卷：清除首启标记，回到 /onboarding（答案会覆盖保存）。
            final prefs = await SharedPreferences.getInstance();
            await prefs.setBool('onboarding_done', false);
            if (context.mounted) context.go('/onboarding');
          },
          icon: const Icon(Icons.assignment_outlined),
          label: Text(zx('Retake questionnaire', '重新做问卷')),
        ),
        OutlinedButton.icon(
          onPressed: () async {
            // SOP1：登出 → 回登录页（强制登录门）。
            try {
              await SupabaseService.client.auth.signOut();
            } catch (_) {}
            AppRouter.setSignedIn(false);
            if (context.mounted) context.go('/login');
          },
          icon: const Icon(Icons.logout),
          label: Text(zx(
              'Sign out${_email.isEmpty ? '' : ' ($_email)'}',
              '退出登录${_email.isEmpty ? '' : '（$_email）'}')),
        ),
      ],
    );
  }
}
