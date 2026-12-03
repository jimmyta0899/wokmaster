import 'package:flutter/material.dart';

import '../l10n/zh_annotation.dart';
import '../services/share_service.dart';

/// 分享场景：同一个面板承载 5 种入口，文案与主操作不同。
enum ShareKind {
  /// 菜谱详情页右上角，随时能分享。
  recipe,

  /// 打卡完成后「晒一下」。
  cookLog,

  /// 社区里发布 / 修改了自己的版本。
  adjusted,

  /// 饭局邀请。
  event,

  /// P2-4 菜谱集 / 文件夹分享：把一组菜谱打包给人。
  collection,
}

class ShareTarget {
  final ShareKind kind;
  final String title;
  final String? subtitle;
  final String? imageUrl;
  final String url;
  final String caption;
  final String? emailSubject;

  const ShareTarget({
    required this.kind,
    required this.title,
    required this.url,
    required this.caption,
    this.subtitle,
    this.imageUrl,
    this.emailSubject,
  });

  /// 菜谱：任何时候都能分享。
  factory ShareTarget.recipe({
    required String title,
    required String slug,
    String? subtitle,
    String? imageUrl,
  }) =>
      ShareTarget(
        kind: ShareKind.recipe,
        title: title,
        subtitle: subtitle,
        imageUrl: imageUrl,
        url: ShareService.recipeUrl(slug),
        caption:
            'Try this $title on WokMaster — step-by-step, with a timer for every step.',
        emailSubject: 'Try $title on WokMaster',
      );

  /// 打卡：「我今天做了这道」。
  factory ShareTarget.cookLog({
    required String title,
    required String slug,
    String? headline,
    String? imageUrl,
  }) =>
      ShareTarget(
        kind: ShareKind.cookLog,
        title: title,
        subtitle: headline,
        imageUrl: imageUrl,
        url: ShareService.recipeUrl(slug),
        caption: headline == null || headline.isEmpty
            ? 'I cooked $title tonight 🍳'
            : 'I cooked $title tonight — $headline 🍳',
        emailSubject: 'I cooked $title',
      );

  /// 发布自己改过的版本（社区帖）。
  factory ShareTarget.adjusted({
    required String title,
    required String postId,
    String? recipeSlug,
    String? imageUrl,
    String? headline,
  }) =>
      ShareTarget(
        kind: ShareKind.adjusted,
        title: title,
        subtitle: headline,
        imageUrl: imageUrl,
        url: ShareService.communityPostUrl(postId),
        caption: headline == null || headline.isEmpty
            ? 'My own take on $title — posted on WokMaster.'
            : 'My own take on $title — $headline',
        emailSubject: 'My version of $title',
      );

  factory ShareTarget.event({
    required String title,
    required String code,
    String? subtitle,
  }) =>
      ShareTarget(
        kind: ShareKind.event,
        title: title,
        subtitle: subtitle,
        url: ShareService.eventUrl(code),
        caption: '$title — pick a dish and tell me what you want to cook.',
        emailSubject: 'Cook with me: $title',
      );

  /// P2-4 菜谱集：把一组菜谱打包分享。
  factory ShareTarget.collection({
    required String title,
    required String id,
    String? subtitle,
    String? imageUrl,
  }) =>
      ShareTarget(
        kind: ShareKind.collection,
        title: title,
        subtitle: subtitle,
        imageUrl: imageUrl,
        url: ShareService.collectionUrl(id),
        caption: 'My "$title" cookbook on WokMaster — $subtitle',
        emailSubject: 'My cookbook: $title',
      );
}

/// 底部分享面板：美式主流渠道（短信 / WhatsApp / 邮件 / Facebook / X / Pinterest）
/// + 复制链接 + 系统分享兜底。
///
/// [onInvite] 传入时显示「Invite a cooking buddy」，用于把当前内容带进饭局。
Future<void> showShareSheet(
  BuildContext context,
  ShareTarget target, {
  VoidCallback? onInvite,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _ShareSheet(target: target, onInvite: onInvite),
  );
}

class _ShareSheet extends StatefulWidget {
  final ShareTarget target;
  final VoidCallback? onInvite;
  const _ShareSheet({required this.target, this.onInvite});

  @override
  State<_ShareSheet> createState() => _ShareSheetState();
}

class _ShareSheetState extends State<_ShareSheet> {
  late final TextEditingController _caption =
      TextEditingController(text: widget.target.caption);
  bool _busy = false;

  @override
  void dispose() {
    _caption.dispose();
    super.dispose();
  }

  String get _text => _caption.text.trim();

  void _toast(String msg) {
    final m = ScaffoldMessenger.maybeOf(context);
    m?.showSnackBar(
        SnackBar(content: Text(msg), duration: const Duration(seconds: 2)));
  }

  Future<void> _copyLink() async {
    await ShareService.copy(widget.target.url);
    if (mounted) _toast(zx('Link copied', '链接已复制'));
  }

  Future<void> _copyText() async {
    await ShareService.copy('$_text\n${widget.target.url}');
    if (mounted) _toast(zx('Caption + link copied', '文案和链接已复制'));
  }

  /// 具体渠道：直接拉对应 App / 站点。
  void _send(ShareChannel channel) {
    final link = ShareService.channelUrl(
      channel,
      text: _text,
      url: widget.target.url,
      subject: widget.target.emailSubject ?? widget.target.title,
      mediaUrl: widget.target.imageUrl,
    );
    if (link.isEmpty) return;
    ShareService.open(link);
    // 手机端跳走前留个短提示，回到页面时知道怎么了。
    if (mounted) {
      _toast(zx('Opening ${_channelName(channel)}…', '正在打开 ${_channelNameZh(channel)}…'));
    }
  }

  Future<void> _native() async {
    setState(() => _busy = true);
    final ok = await ShareService.nativeShare(
      title: widget.target.title,
      text: _text,
      url: widget.target.url,
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (!ok) {
      await _copyText();
      if (mounted) {
        _toast(zx('Sharing isn\'t available in this browser — caption copied instead',
            '此浏览器不支持系统分享，已复制文案'));
      }
      return;
    }
    if (mounted) Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final t = widget.target;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
            20, 0, 20, 16 + MediaQuery.of(context).viewInsets.bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _thumb(t),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _headerFor(t.kind),
                        style: theme.textTheme.labelSmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant),
                      ),
                      const SizedBox(height: 2),
                      Text(t.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w700)),
                      if (t.subtitle != null && t.subtitle!.isNotEmpty)
                        Text(t.subtitle!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _caption,
              minLines: 2,
              maxLines: 4,
              style: theme.textTheme.bodyMedium,
              decoration: InputDecoration(
                labelText: zx('Say something', '说一句'),
                isDense: true,
                filled: true,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Icon(Icons.link,
                      size: 14, color: theme.colorScheme.onSurfaceVariant),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      t.url,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall
                          ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // ---- 渠道网格：4 列 × 2 行 ----
            Row(children: [
              _channel(ShareChannel.sms,
                  label: 'Messages', color: const Color(0xFF34C759),
                  icon: Icons.sms_outlined, badge: 'SMS'),
              _channel(ShareChannel.whatsapp,
                  label: 'WhatsApp', color: const Color(0xFF25D366),
                  icon: Icons.chat_outlined, badge: 'W'),
              _channel(ShareChannel.email,
                  label: 'Email', color: const Color(0xFF5B6B7C),
                  icon: Icons.mail_outline, badge: null),
              _channel(ShareChannel.facebook,
                  label: 'Facebook', color: const Color(0xFF1877F2),
                  icon: null, badge: 'f'),
            ]),
            const SizedBox(height: 10),
            Row(children: [
              _channel(ShareChannel.x,
                  label: 'X', color: const Color(0xFF111111),
                  icon: null, badge: 'X'),
              _channel(ShareChannel.pinterest,
                  label: 'Pinterest', color: const Color(0xFFE60023),
                  icon: null, badge: 'P'),
              _channel(ShareChannel.copy,
                  label: zx('Copy', '复制'),
                  color: theme.colorScheme.secondaryContainer,
                  icon: Icons.link,
                  onTapOverride: _copyLink,
                  fgOverride: theme.colorScheme.onSecondaryContainer),
              _channel(ShareChannel.more,
                  label: zx('More', '更多'),
                  color: theme.colorScheme.surfaceContainerHighest,
                  icon: _busy ? null : Icons.more_horiz,
                  onTapOverride: _busy ? null : _native,
                  fgOverride: theme.colorScheme.onSurface),
            ]),

            const SizedBox(height: 14),
            if (widget.onInvite != null) ...[
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.of(context).maybePop();
                    widget.onInvite!();
                  },
                  icon: const Icon(Icons.groups_2_outlined, size: 18),
                  label: Text(zx('Invite a cooking buddy', '邀请饭搭子')),
                ),
              ),
              const SizedBox(height: 8),
            ],
            Text(
              zx('Anyone who opens the link can see it right away.',
                  '朋友打开链接就能直接看到这一页。'),
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
            // INBOX v63 改 4：comment-to-DM 漏斗的站内提示。
            // ManyChat 的关键词自动化在站外配置；这里只负责把动作说清楚。
            if (widget.target.kind == ShareKind.recipe) ...[
              const SizedBox(height: 6),
              Text(
                zx(
                  'Want it in a DM? Comment “recipe” on our posts and we will send this link to you.',
                  '想要私信版？在我们的帖子下评论 “recipe”，我们会把这条链接发给你。',
                ),
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: theme.colorScheme.primary),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _headerFor(ShareKind k) => switch (k) {
        ShareKind.recipe => zx('Share this recipe', '分享这道菜谱'),
        ShareKind.cookLog => zx('You cooked it — show it off', '做完了，晒一下'),
        ShareKind.adjusted => zx('Share your version', '分享你的改版'),
        ShareKind.event => zx('Invite to your table', '邀请来吃饭'),
        ShareKind.collection =>
          zx('Share this cookbook', '分享这个菜谱集'),
      };

  String _channelName(ShareChannel c) => switch (c) {
        ShareChannel.sms => 'Messages',
        ShareChannel.whatsapp => 'WhatsApp',
        ShareChannel.email => 'Email',
        ShareChannel.facebook => 'Facebook',
        ShareChannel.x => 'X',
        ShareChannel.pinterest => 'Pinterest',
        _ => 'share',
      };

  String _channelNameZh(ShareChannel c) => switch (c) {
        ShareChannel.sms => '短信',
        ShareChannel.whatsapp => 'WhatsApp',
        ShareChannel.email => '邮件',
        ShareChannel.facebook => 'Facebook',
        ShareChannel.x => 'X',
        ShareChannel.pinterest => 'Pinterest',
        _ => '分享',
      };

  Widget _thumb(ShareTarget t) {
    final theme = Theme.of(context);
    final url = (t.imageUrl ?? '').trim();
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: 56,
        height: 56,
        child: url.startsWith('http')
            ? Image.network(
                url,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _thumbFallback(theme),
              )
            : _thumbFallback(theme),
      ),
    );
  }

  Widget _thumbFallback(ThemeData theme) => Container(
        color: theme.colorScheme.primaryContainer,
        child: Icon(Icons.restaurant_menu,
            color: theme.colorScheme.onPrimaryContainer),
      );

  /// 一个渠道按钮：彩色圆角方块 + 品牌首字母/图标 + 名称。
  Widget _channel(
    ShareChannel channel, {
    required String label,
    required Color color,
    IconData? icon,
    String? badge,
    VoidCallback? onTapOverride,
    Color? fgOverride,
  }) {
    final theme = Theme.of(context);
    final fg = fgOverride ?? Colors.white;
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTapOverride ?? () => _send(channel),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            children: [
              Container(
                width: 46,
                height: 46,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: icon != null
                    ? Icon(icon, size: 22, color: fg)
                    : Text(
                        badge ?? '',
                        style: TextStyle(
                          color: fg,
                          fontSize: 21,
                          fontWeight: FontWeight.w800,
                          height: 1,
                        ),
                      ),
              ),
              const SizedBox(height: 5),
              Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 2,
                style: theme.textTheme.labelSmall?.copyWith(fontSize: 10.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
