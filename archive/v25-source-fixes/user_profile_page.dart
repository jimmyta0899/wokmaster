import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/l10n/zh_annotation.dart';
import '../../core/services/supabase_service.dart';
import '../../core/widgets/share_sheet.dart';
import '../../data/models/community_post.dart';
import '../../providers/community_providers.dart';

/// F6 个人主页 v1：聚合某个用户的帖子 / 评论 / 徽章数。
///
/// 刻意不读 users 表（anon 与普通登录用户都读不到别人的行），
/// 作者名与头像用社区帖、评论里的冗余字段（author_name / author_avatar）。
class UserProfilePage extends ConsumerStatefulWidget {
  final String userId;
  const UserProfilePage({super.key, required this.userId});

  @override
  ConsumerState<UserProfilePage> createState() => _UserProfilePageState();
}

class _UserProfilePageState extends ConsumerState<UserProfilePage> {
  bool _loading = true;
  String? _error;
  String _name = 'Home cook';
  String? _avatar;
  bool _following = false;
  int _followers = 0;
  bool _isSelf = false;
  bool _followBusy = false;
  String? _myInviteCode; // F3 邀请码（仅自己可见）
  List<CommunityPost> _posts = const [];
  List<RecipeCommentItem> _comments = const [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final c = SupabaseService.client;
    try {
      final postsRaw = await c
          .from('v_community_feed')
          .select()
          .eq('user_id', widget.userId)
          .order('created_at', ascending: false)
          .limit(20);
      final posts = (postsRaw as List)
          .map((e) =>
              CommunityPost.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();

      final commentsRaw = await c
          .from('recipe_comments')
          .select()
          .eq('user_id', widget.userId)
          .order('created_at', ascending: false)
          .limit(20);
      final comments = (commentsRaw as List)
          .map((e) =>
              RecipeCommentItem.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();

      try {
        await c
            .from('user_badges')
            .select('badge_id')
            .eq('user_id', widget.userId)
            .limit(200);
      } catch (_) {}

      var name = 'Home cook';
      String? avatar;
      if (posts.isNotEmpty) {
        final n = (posts.first.authorName ?? '').trim();
        if (n.isNotEmpty) name = n;
        avatar = posts.first.authorAvatar;
      }
      if (name == 'Home cook' && comments.isNotEmpty) {
        final n = (comments.first.authorName ?? '').trim();
        if (n.isNotEmpty) name = n;
      }

      // F9 轻关注：关注状态与计数（失败不影响主页其它内容）
      var following = false;
      var followers = 0;
      String? myInviteCode;
      final meId = SupabaseService.client.auth.currentUser?.id;
      final isSelf = meId == widget.userId;
      if (!isSelf) {
        try {
          final repo = ref.read(communityRepositoryProvider);
          following = await repo.isFollowing(widget.userId);
          final cnt = await repo.fetchFollowCounts(widget.userId);
          followers = cnt['followers'] ?? 0;
        } catch (_) {}
      } else {
        // 自己的主页：取邀请码
        try {
          final repo = ref.read(communityRepositoryProvider);
          myInviteCode = await repo.fetchMyInviteCode();
        } catch (_) {}
      }

      if (!mounted) return;
      setState(() {
        _posts = posts;
        _comments = comments;
        _name = name;
        _avatar = avatar;
        _following = following;
        _followers = followers;
        _isSelf = isSelf;
        _myInviteCode = myInviteCode;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = '$e';
        _loading = false;
      });
    }
  }

  String get _initial {
    final n = _name.trim();
    return n.isEmpty ? '?' : n[0].toUpperCase();
  }

  String _ago(DateTime? t) {
    if (t == null) return '';
    final d = DateTime.now().difference(t);
    if (d.inMinutes < 60) return '${d.inMinutes.clamp(1, 59)}m';
    if (d.inHours < 24) return '${d.inHours}h';
    if (d.inDays < 30) return '${d.inDays}d';
    return '${(d.inDays / 30).floor()}mo';
  }

  Widget _followButton(ThemeData theme) {
    if (_followBusy) {
      return const Padding(
        padding: EdgeInsets.only(left: 8),
        child: SizedBox(
            width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)),
      );
    }
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: _following
          ? OutlinedButton(
              onPressed: _toggleFollow,
              child: Text(zx('Following', '已关注')))
          : FilledButton(
              onPressed: _toggleFollow,
              child: Text(zx('Follow', '关注'))),
    );
  }

  Future<void> _toggleFollow() async {
    setState(() => _followBusy = true);
    try {
      final now =
          await ref.read(communityRepositoryProvider).toggleFollow(widget.userId);
      if (!mounted) return;
      setState(() {
        if (now != _following) {
          _followers += now ? 1 : -1;
          if (_followers < 0) _followers = 0;
        }
        _following = now;
      });
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(zx('Sign in to follow cooks', '登录后才能关注'))));
    } finally {
      if (mounted) setState(() => _followBusy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(_name)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(zx('Could not load this cook.', '无法加载这位用户。')),
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 32,
                          backgroundColor: theme.colorScheme.primaryContainer,
                          backgroundImage: (_avatar != null && _avatar!.isNotEmpty)
                              ? NetworkImage(_avatar!)
                              : null,
                          child: (_avatar == null || _avatar!.isEmpty)
                              ? Text(_initial,
                                  style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w700,
                                      color: theme.colorScheme.onPrimaryContainer))
                              : null,
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(_name,
                                  style: theme.textTheme.titleMedium
                                      ?.copyWith(fontWeight: FontWeight.w700)),
                              const SizedBox(height: 4),
                              Text(
                                  zx(
                                      '${_posts.length} posts · ${_comments.length} comments · $_followers followers',
                                      '${_posts.length} 帖子 · ${_comments.length} 评论 · $_followers 粉丝'),
                                  style: theme.textTheme.bodySmall
                                      ?.copyWith(color: theme.hintColor)),
                            ],
                          ),
                        ),
                        if (!_isSelf) _followButton(theme),
                      ],
                    ),
                    const SizedBox(height: 24),
                    // F3 邀请码：仅自己可见
                    if (_isSelf && _myInviteCode != null && _myInviteCode!.isNotEmpty) ...[
                      _InviteCodeCard(inviteCode: _myInviteCode!),
                      const SizedBox(height: 24),
                    ],
                    if (_posts.isNotEmpty) ...[
                      Text(zx('Posts', '发布的改版'),
                          style: theme.textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 8),
                      ..._posts.map((p) => Card(
                            margin: const EdgeInsets.only(bottom: 8),
                            child: ListTile(
                              title: Text(p.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis),
                              subtitle: Text(
                                  '${p.recipeTitle ?? ''} · ${_ago(p.createdAt)}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () =>
                                  context.push('/community/post/${p.id}'),
                            ),
                          )),
                      const SizedBox(height: 16),
                    ],
                    Text(zx('Comments', '评论'),
                        style: theme.textTheme.titleSmall
                            ?.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    if (_comments.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        child: Text(zx('No comments yet.', '还没有评论。'),
                            style: theme.textTheme.bodySmall
                                ?.copyWith(color: theme.hintColor)),
                      )
                    else
                      ..._comments.map((cm) => Card(
                            margin: const EdgeInsets.only(bottom: 8),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(children: [
                                    if (cm.isSeedComment) ...[
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 6, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: theme.colorScheme.primaryContainer,
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: Text(cm.seedTag,
                                            style: TextStyle(
                                                fontSize: 9.5,
                                                fontWeight: FontWeight.w700,
                                                color: theme.colorScheme
                                                    .onPrimaryContainer)),
                                      ),
                                      const SizedBox(width: 6),
                                    ],
                                    Text(_ago(cm.createdAt),
                                        style: theme.textTheme.bodySmall),
                                  ]),
                                  const SizedBox(height: 6),
                                  Text(cm.content,
                                      style: theme.textTheme.bodyMedium),
                                ],
                              ),
                            ),
                          )),
],
                ),
  );
  }
}

/// F3 邀请码卡片：显示/复制/分享
class _InviteCodeCard extends ConsumerWidget {
  final String inviteCode;
  const _InviteCodeCard({required this.inviteCode});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return Card(
      color: theme.colorScheme.tertiaryContainer.withValues(alpha: 0.6),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.confirmation_number_outlined,
                    color: theme.colorScheme.onTertiaryContainer),
                const SizedBox(width: 8),
                Text(zx('Your invite code', '你的邀请码'),
                    style: theme.textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w700)),
                const Spacer(),
                TextButton.icon(
                  onPressed: () => _copy(context, ref),
                  icon: const Icon(Icons.copy, size: 16),
                  label: Text(zx('Copy', '复制')),
                ),
                const SizedBox(width: 4),
                TextButton.icon(
                  onPressed: () => _share(context, ref),
                  icon: const Icon(Icons.share, size: 16),
                  label: Text(zx('Share', '分享')),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: theme.colorScheme.outlineVariant),
              ),
              child: SelectableText(
                inviteCode.toUpperCase(),
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontFamily: 'monospace',
                  letterSpacing: 2,
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.primary,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              zx(
                  'Friends who sign up with this code become your cooking buddies. You both get the Founding Cook badge.',
                  '好友用此码注册即成饭搭子，双方都能领「创始厨师」徽章。'),
              style: theme.textTheme.bodySmall?.copyWith(color: theme.hintColor),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _copy(BuildContext context, WidgetRef ref) async {
    await ref.read(communityRepositoryProvider).createShare(
          shareType: 'title',
          targetId: inviteCode,
          referrerCode: inviteCode,
        );
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(zx('Invite code copied', '邀请码已复制'))),
    );
  }

  Future<void> _share(BuildContext context, WidgetRef ref) async {
    final url = 'https://jimmyta0899.github.io/wokmaster/#/?invite=$inviteCode';
    await ref.read(communityRepositoryProvider).createShare(
          shareType: 'title',
          targetId: inviteCode,
          referrerCode: inviteCode,
          utmCampaign: 'invite',
        );
    if (!context.mounted) return;
    showShareSheet(
      context,
      ShareTarget(
        kind: ShareKind.recipe,
        title: zx('Join me on WokMaster!', '来 WokMaster 一起做菜！'),
        url: url,
        caption: zx(
            'Use my invite code $inviteCode to join WokMaster — we\'ll be cooking buddies!',
            '用我的邀请码 $inviteCode 加入 WokMaster，咱们就是饭搭子啦！'),
      ),
    );
  }
}
