import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/l10n/zh_annotation.dart';
import '../../core/router/app_router.dart';
import '../../core/services/supabase_service.dart';

/// SOP1：强制登录门 —— 未登录只能看到本页（Email 注册/登录）。
/// 注册成功（邮箱已配置免确认）即登录 → 强制进入 6 题问卷 → 首页。
class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});
  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _inviteCode = TextEditingController(); // F3 邀请制：可选，注册后兑换
  bool _busy = false;
  bool _isSignUp = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _inviteCode.dispose();
    super.dispose();
  }

  bool get _formOk =>
      _email.text.contains('@') && _password.text.length >= 6;

  /// 从分享链接被带进来的客人，登录页第一句要说清「为什么值得登录」。
  String _shareReasonText() {
    switch (AppRouter.guestReason) {
      case 'claim':
        return zx(
            'Sign in to claim the dish you will bring — then you are on the table.',
            '登录后就能认领你要做的那道菜，正式上桌。');
      case 'vote':
        return zx('Sign in to vote on the menu your friends picked.',
            '登录后就能给菜单投票。');
      case 'add':
        return zx('Sign in to add a dish to this table.',
            '登录后就能往这桌上加一道菜。');
      case 'comment':
        return zx('Sign in to leave a comment or a photo.',
            '登录后就能评论、发图。');
      case 'cook':
        return zx('Sign in to log the cook and keep your streak.',
            '登录后就能打卡，攒连续天数。');
      default:
        return zx(
            'Sign in to join in — or keep browsing what your friend shared.',
            '登录后可参与这一页；也可以先看看朋友分享的内容。');
    }
  }

  Future<void> _submit() async {
    if (_busy || !_formOk) return;
    setState(() { _busy = true; _error = null; }); // 防抖：立即置灰 + Loading
    try {
      final c = SupabaseService.client;
      if (_isSignUp) {
        await c.auth.signUp(
          email: _email.text.trim(),
          password: _password.text,
        );
      } else {
        await c.auth.signInWithPassword(
          email: _email.text.trim(),
          password: _password.text,
        );
      }
      // 未拿到 session（项目开了邮箱确认）→ 不放行，提示去邮箱确认，
      // 否则会以匿名身份进入业务页（RLS 只给 public 读，写入会失败）。
      final session = c.auth.currentSession;
      if (session == null) {
        if (!mounted) return;
        setState(() => _error = zx(
            'Check your inbox to confirm the email, then sign in.',
            '请先到邮箱点确认链接，再回来登录。'));
        return;
      }
      // F3 邀请制：注册时填了邀请码就兑换归因，失败不阻断注册流程。
      if (_isSignUp && _inviteCode.text.trim().isNotEmpty) {
        try {
          await c.rpc('redeem_invite_code',
              params: {'p_code': _inviteCode.text.trim()});
        } catch (_) {}
      }
      if (!mounted) return;
      // 顺序很关键：先把服务端问卷状态取回来，再触发路由刷新。
      // 否则 setSignedIn 的 refresh 会用旧的本地标记抢跑，把已完成用户送进问卷页。
      AppRouter.authSignedIn = true;
      await AppRouter.syncOnboardingFromServer(refresh: false);
      if (!mounted) return;
      AppRouter.setSignedIn(true);
      // 分享链接落地：先回原本要去的页面（如 /recipe/x、/event/ABC123），
      // 没有就直接进首页 / 问卷。
      context.go(AppRouter.takePending() ??
          (AppRouter.onboardingDone ? '/' : '/onboarding'));
    } on AuthException catch (e) {
      setState(() => _error = e.message);
    } catch (e) {
      // 网络类错误给出可操作提示，避免用户以为“死锁”。
      final s = '$e';
      final net = s.contains('SocketException') ||
          s.contains('ClientException') ||
          s.contains('Failed host lookup') ||
          s.contains('XMLHttpRequest') ||
          s.contains('Connection');
      setState(() => _error = net
          ? zx('Network unavailable — check your connection and retry.',
              '网络不可用 —— 请检查网络后重试。')
          : s);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // INBOX v46 任务1：本页全是 Material 文本（含 FilledButton/TextButton 的
    // label），而 shadcn 底座派生的 textTheme 是 Geist 族、无 CJK 字形。
    // app.dart 已在 Theme 层给 textTheme 补过 NotoSansSC 回退，这里对页面
    // 显式用到的三处 style 再补一次，保证登录墙任何路径都有中文回退。
    TextStyle? zh(TextStyle? s) =>
        s?.copyWith(fontFamilyFallback: const <String>['NotoSansSC']);
    // 从分享链接来的客人：先说清「登录是为了干什么」，并给一条不登录的退路。
    final pending = AppRouter.peekPending();
    final fromShare = pending != null;
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (fromShare) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.tertiaryContainer.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.link,
                            size: 18,
                            color: theme.colorScheme.onTertiaryContainer),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _shareReasonText(),
                            style: zh(theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onTertiaryContainer,
                                height: 1.4)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                Text('🥢 WokMaster',
                    textAlign: TextAlign.center,
                    style: zh(theme.textTheme.headlineMedium
                        ?.copyWith(fontWeight: FontWeight.bold))),
                const SizedBox(height: 6),
                // INBOX v63 改 0：数字锚 slogan，替换与 Holia 撞车的旧句。
                Text('1,216 Recipes. 200 Free.',
                    textAlign: TextAlign.center,
                    style: zh(theme.textTheme.titleMedium?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w700))),
                const SizedBox(height: 8),
                // INBOX v63 改 1：首屏卖「在你厨房里能做成功」，不卖菜谱数量。
                Text(
                    zx(
                        'Cook any Chinese dish in your kitchen — matched to your stove, pans and servings.',
                        '任何中餐都能在你家厨房做成功 —— 按你的灶具、锅具和份量适配。'),
                    textAlign: TextAlign.center,
                    style: zh(theme.textTheme.bodyMedium
                        ?.copyWith(height: 1.4))),
                const SizedBox(height: 4),
                Text(
                    zx(
                        'Sign in to sync your questionnaire, XP and shopping list.',
                        '登录后同步问卷、经验值与购物清单。'),
                    textAlign: TextAlign.center,
                    style: zh(theme.textTheme.bodySmall
                        ?.copyWith(color: theme.hintColor))),
                const SizedBox(height: 24),
                TextField(
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: zx('Email', '邮箱'),
                    border: const OutlineInputBorder(),
                    prefixIcon: const Icon(Icons.mail_outline),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _password,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: zx('Password (min 6 chars)', '密码（至少 6 位）'),
                    border: const OutlineInputBorder(),
                    prefixIcon: const Icon(Icons.lock_outline),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                if (_isSignUp) ...[
                  const SizedBox(height: 12),
                  TextField(
                    controller: _inviteCode,
                    textCapitalization: TextCapitalization.characters,
                    decoration: InputDecoration(
                      labelText: zx('Invite code (optional)', '邀请码（可选）'),
                      border: const OutlineInputBorder(),
                      prefixIcon: const Icon(Icons.card_giftcard),
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                if (_error != null) ...[
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.errorContainer,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(_error!,
                        style: TextStyle(
                            color: theme.colorScheme.onErrorContainer,
                            fontSize: 13)),
                  ),
                  const SizedBox(height: 12),
                ],
                FilledButton(
                  onPressed: (_busy || !_formOk) ? null : _submit,
                  child: _busy
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2))
                      : Text(_isSignUp
                          ? zx('Create account', '注册并开始')
                          : zx('Sign in', '登录')),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: _busy
                      ? null
                      : () => setState(() {
                          _isSignUp = !_isSignUp;
                          _error = null;
                        }),
                  child: Text(_isSignUp
                      ? zx('Already have an account? Sign in', '已有账号？去登录')
                      : zx('New here? Create a free account', '第一次来？免费注册')),
                ),
                // INBOX v35 返工：访客入口对所有未登录用户可见（不再只在
                // 分享链接场景显示）。点击进只读访客模式，整站可浏览，
                // 写操作仍由 AuthGate.ensure 拦回登录页。
                const SizedBox(height: 4),
                TextButton(
                  onPressed: _busy
                      ? null
                      : () {
                          AppRouter.enterAsGuest();
                          context.go('/');
                        },
                  child: Text(zx('Keep reading without an account',
                      '先看看，不登录')),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
