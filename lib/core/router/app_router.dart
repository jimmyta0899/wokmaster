import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../pages/auth/login_page.dart';
import '../services/supabase_service.dart';
import '../../pages/onboarding/onboarding_page.dart';
import '../../pages/home/home_page.dart';
import '../../pages/browse/browse_page.dart';
import '../../pages/recipe/recipe_detail_page.dart';
import '../../pages/cook/cook_page.dart';
import '../../pages/fridge/fridge_page.dart';
import '../../pages/tonight/tonight_page.dart';
import '../../pages/shopping/shopping_list_page.dart';
import '../../pages/profile/profile_page.dart';
import '../../pages/profile/taste_profile_page.dart';
import '../../pages/profile/user_profile_page.dart';
import '../../pages/growth/growth_page.dart';
import '../../pages/lessons/lessons_page.dart';
import '../../pages/lessons/lesson_detail_page.dart';
import '../../pages/progress/skill_tree_page.dart';
import '../../pages/progress/badges_page.dart';
import '../../pages/event/event_page.dart';
import '../../pages/event/events_page.dart';
import '../../pages/community/post_detail_page.dart';
import '../../pages/collection/collections_page.dart';
import '../../pages/collection/collection_page.dart';
import '../../pages/plan/weekly_plan_page.dart';
import '../../pages/technique/failure_fixes_page.dart';
import '../../core/widgets/pro_sheet.dart';

/// 路由 + 首启问卷标记预加载（redirect 同步判断用）。
class AppRouter {
  AppRouter._();

  static const String kOnboardingKey = 'onboarding_done';
  static bool onboardingDone = false;
  // SOP1：登录门。未登录强制 /login；登录后未问卷强制 /onboarding。
  static bool authSignedIn = false;

  /// 访客只读模式（INBOX v35 返工）。未登录用户在登录墙点「先看看，不登录」
  /// 后置位。仅内存态：刷新页面回到登录墙，符合「清登录态→打开首页→点进访客」
  /// 的验收路径；写操作仍由 AuthGate.ensure 拦下（isGuest = !authSignedIn）。
  static bool guestMode = false;

  /// 登录墙的「访客入口」：进只读模式看首页与菜谱，不强制注册。
  static void enterAsGuest() {
    guestMode = true;
    router.refresh();
  }

  /// 分享链接的落点：朋友点开 `/recipe/<slug>` 或 `/event/<code>` 时
  /// 还没登录，会被拦到登录页。这里记住他原本要去的路径，
  /// 登录 / 做完问卷后直接续上 —— 否则外链分享等于把人丢回首页。
  static String? pendingLocation;

  /// 游客被拦下来时想做的事（claim / vote / comment…），登录页据此换文案。
  static String? guestReason;

  static void remember(String loc) {
    if (loc.isEmpty || loc == '/' || loc == '/login' || loc == '/onboarding') return;
    pendingLocation = loc;
  }

  /// 只看一眼，不消费。登录页用它判断「这人是不是从分享链接来的」。
  static String? peekPending() => pendingLocation;

  /// 分享落地页：菜谱、饭局、社区帖。
  ///
  /// V1.6 起这三种页面允许**未登录只读**——分享出去的东西，朋友点开
  /// 应该先看到内容，而不是先看到注册页。数据层已配好 anon SELECT
  /// （recipes/steps/comments/adjusted_recipes 本来就 public，
  /// meal_event_* 由 v16_guest_read.py 补）。写操作仍然要登录，
  /// 由 `AuthGate.ensure()` 拦下来并记住当前路径。
  ///
  /// 注意 `/events`（我的饭局列表）不在白名单里——那是私人视图。
  static bool isPublicLanding(String loc) =>
      loc.startsWith('/recipe/') ||
      loc.startsWith('/event/') ||
      loc.startsWith('/community/post/') ||
      // P2-4 菜谱集分享落地：朋友打开链接先看到集合内容，不拿注册页挡门。
      // 数据层是本机 SharedPreferences，同一浏览器内可读；跨设备需 Supabase
      // （DDL 见归档），本地无后端时不伪造跨设备读取。
      loc.startsWith('/collection/');

  /// 取一次就清空，避免反复劫持后续导航。
  static String? takePending() {
    final p = pendingLocation;
    pendingLocation = null;
    return p;
  }

  static Future<void> preload() async {
    final prefs = await SharedPreferences.getInstance();
    onboardingDone = prefs.getBool(kOnboardingKey) ?? false;
  }

  /// 登录态变更后调用（main.dart 的 auth 监听 / 登录页 / 登出）。
  static void setSignedIn(bool v) {
    authSignedIn = v;
    // INBOX v47：登录或退出都必须清访客态。旧实现只在 v=true 时清，
    // 访客态点 Sign out 后 guestMode 仍为 true，redirect 里
    // "!authSignedIn && guestMode && loc == '/login' → '/'" 会把刚跳的
    // /login 又打回首页，表现为"退出已生效但界面不切换，刷新才回登录墙"。
    if (v) guestMode = false; // 真正登录后退出访客态
    else guestMode = false; // 退出登录同样退出访客态
    router.refresh();
  }

  /// 问卷状态的唯一事实来源是服务端 users.onboarding_completed。
  /// 本地 SharedPreferences 只是加速缓存：换设备、清缓存、或旧版本
  /// 落库失败留下的“本地已完成 / 服务端未完成”错位，必须在登录后校正，
  /// 否则会放行进首页 → RLS 把 recipes 拦成 0 条 → 用户看到空首页。
  static Future<void> syncOnboardingFromServer({bool refresh = true}) async {
    if (!SupabaseService.isConfigured) return;
    final session = SupabaseService.client.auth.currentSession;
    if (session == null) return;
    bool? serverDone;
    int? serverSpice;
    String? serverSkill;
    try {
      final row = await SupabaseService.client
          .from('users')
          .select('onboarding_completed, spice_pref, skill_level')
          .eq('id', session.user.id)
          .maybeSingle();
      // 行不存在 = 注册后未落库，一律视为未完成（要求重做问卷）。
      serverDone = row == null ? false : row['onboarding_completed'] == true;
      // V1.1：换设备登录时把口味偏好带回本机（软过滤依赖它）。
      if (row != null) {
        final sp = row['spice_pref'];
        if (sp is num) serverSpice = sp.toInt();
        final sk = row['skill_level'];
        if (sk is String && sk.isNotEmpty) serverSkill = sk;
      }
    } catch (_) {
      return; // 网络/权限异常：保留当前状态，不误踢人。
    }
    if (serverSpice != null || serverSkill != null) {
      final p = await SharedPreferences.getInstance();
      if (serverSpice != null) await p.setInt('spice_pref', serverSpice);
      if (serverSkill != null) await p.setString('skill_level', serverSkill);
    }
    if (serverDone == onboardingDone) return;
    onboardingDone = serverDone;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(kOnboardingKey, serverDone);
    if (refresh) router.refresh();
  }

  /// 本地标记与服务端不一致时回退（服务端说没做完 → 清本地）。
  static Future<void> resetOnboarding() async {
    onboardingDone = false;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(kOnboardingKey, false);
    router.refresh();
  }

  static Future<void> completeOnboarding() async {
    onboardingDone = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(kOnboardingKey, true);
  }

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final loc = state.matchedLocation;
      // 本地模式：构建未注入 Supabase 配置（无鉴权可用）时，不卡登录页，
      // 直接用 LocalStorage 跑通「问卷 → 首页」（对应“无鉴权测试模式”）。
      // 生产构建已注入配置 → 仍强制登录门，红线不变。
      final localMode = !SupabaseService.isConfigured;
      if (localMode) {
        if (!onboardingDone && loc != '/onboarding') {
          remember(loc);
          return '/onboarding';
        }
        if (onboardingDone && loc == '/onboarding') return takePending() ?? '/';
        return null;
      }
      if (!authSignedIn && loc != '/login') {
        // 访客只读模式：整站可浏览（首页/菜谱/浏览/教程等），写操作仍由
        // AuthGate.ensure 单独拦到登录页。/onboarding 是登录后问卷，游客不去。
        if (guestMode) return loc == '/onboarding' ? '/' : null;
        // 分享落地页：让客人先看到菜谱 / 饭局，不拿注册页挡门。
        if (isPublicLanding(loc)) return null;
        remember(loc);
        return '/login';
      }
      // 游客从 /login 主动点「先看看」进首页：别再把他弹回登录页。
      if (!authSignedIn && guestMode && loc == '/login') return '/';
      if (authSignedIn && !onboardingDone && loc != '/onboarding') {
        remember(loc);
        return '/onboarding';
      }
      // 兜底：已完成问卷却停在问卷页（登录时服务端状态晚一步到达）→ 放行
      // 到分享链接原本要去的页面，没有就回首页。
      if (authSignedIn && onboardingDone && loc == '/onboarding') {
        return takePending() ?? '/';
      }
      if (authSignedIn && loc == '/login') return takePending() ?? '/';
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (_, __) => const LoginPage(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (_, __) => const OnboardingPage(),
      ),
      GoRoute(
        path: '/',
        builder: (_, __) => const HomePage(),
      ),
      GoRoute(
        path: '/browse',
        builder: (_, __) => const BrowsePage(),
      ),
      GoRoute(
        path: '/recipe/:slug',
        builder: (_, s) => RecipeDetailPage(slug: s.pathParameters['slug']!),
      ),
      GoRoute(
        path: '/fridge',
        builder: (_, __) => const FridgePage(),
      ),
      GoRoute(
        path: '/tonight',
        builder: (_, __) => const TonightPage(),
      ),
      GoRoute(
        path: '/cook/:slug',
        builder: (_, s) => CookPage(slug: s.pathParameters['slug']!),
      ),
      GoRoute(
        path: '/list',
        builder: (_, __) => const ShoppingListPage(),
      ),
      // P2-7 周计划（登录/游客均可排；本地存储，不进公开落地白名单）。
      GoRoute(
        path: '/plan',
        builder: (_, __) => const WeeklyPlanPage(),
      ),
      GoRoute(
        path: '/lessons',
        builder: (_, __) => const LessonsPage(),
      ),
      GoRoute(
        path: '/lesson/:slug',
        builder: (_, s) => LessonDetailPage(slug: s.pathParameters['slug']!),
      ),
      GoRoute(
        path: '/progress',
        builder: (_, __) => const SkillTreePage(),
      ),
      GoRoute(
        path: '/growth',
        builder: (_, __) => const GrowthPage(),
      ),
      GoRoute(
        path: '/badges',
        builder: (_, __) => const BadgesPage(),
      ),
      GoRoute(
        path: '/profile',
        builder: (_, __) => const ProfilePage(),
      ),
      // P2-9 口味画像：从打卡/评分学到的偏好，可查看可改。
      GoRoute(
        path: '/taste-profile',
        builder: (_, __) => const TasteProfilePage(),
      ),
      // F6 个人主页：从评论/帖子头像点进来
      GoRoute(
        path: '/u/:userId',
        builder: (_, s) =>
            UserProfilePage(userId: s.pathParameters['userId']!),
      ),
      // 分享落地：/event/<邀请码> 是外部链接的目的地，
      // /events 是「我的饭局」列表。
      GoRoute(
        path: '/event/:code',
        builder: (_, s) => EventPage(code: s.pathParameters['code']!),
      ),
      GoRoute(
        path: '/events',
        builder: (_, __) => const EventsPage(),
      ),
      // 社区帖详情（feed 卡片 / 分享链接的落点）
      GoRoute(
        path: '/community/post/:id',
        builder: (_, s) =>
            PostDetailPage(postId: s.pathParameters['id']!),
      ),
      // P2-4 菜谱集：列表 + 单个集合（分享链接落点）。
      GoRoute(
        path: '/collections',
        builder: (_, __) => const CollectionsPage(),
      ),
      GoRoute(
        path: '/collection/:id',
        builder: (_, s) => CollectionPage(id: s.pathParameters['id']!),
      ),
      // INBOX v63 改 5：能搜索的失败场景页（技法内容）。
      GoRoute(
        path: '/why-it-fails',
        builder: (_, __) => const FailureFixesPage(),
      ),
      // INBOX v63 改 2：Pro 价值页（技法体系 + 全部 1,216 道）。
      GoRoute(
        path: '/pro',
        builder: (_, __) => const ProPage(),
      ),
    ],
  );
}
