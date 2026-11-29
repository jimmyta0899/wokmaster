import 'package:supabase_flutter/supabase_flutter.dart';

import '../../data/repositories/community_repository.dart';
import '../../data/repositories/recipe_repository.dart';

/// Supabase 初始化与访问入口。
/// URL / anonKey 通过 --dart-define 注入（publishable key，可公开）。
class SupabaseService {
  SupabaseService._();

  static const _url = String.fromEnvironment('SUPABASE_URL');
  static const _anonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  static bool get isConfigured => _url.isNotEmpty && _anonKey.isNotEmpty;

  static Future<void> init() async {
    if (!isConfigured) return; // 未配置则不初始化，App 仍可启动（数据请求会报错）
    await Supabase.initialize(url: _url, anonKey: _anonKey);
  }

  static SupabaseClient get client {
    if (!isConfigured) {
      throw StateError('Supabase 未配置：缺少 SUPABASE_URL / SUPABASE_ANON_KEY dart-define');
    }
    return Supabase.instance.client;
  }

  static RecipeRepository get recipeRepository =>
      RecipeRepository(isConfigured ? client : (null as dynamic));

  /// 与 recipeRepository 同款防御：未配置时传 null client，避免访问 client getter
  /// 抛 StateError 冒泡成首页报错横幅。仓储内部方法各自有 try/catch / 早返回。
  static CommunityRepository get communityRepository =>
      CommunityRepository(isConfigured ? client : (null as dynamic));

  /// 判断当前用户是否为团队成员（可发种子评论）。
  /// 目前通过邮箱后缀判断：@wokmaster.app 或 @testkitchen.local
  /// 生产环境建议改用 Supabase custom claims: user.app_metadata['role'] == 'team'
  static bool get isTeamMember {
    if (!isConfigured) return false;
    final user = client.auth.currentUser;
    if (user == null) return false;
    final email = user.email ?? '';
    return email.endsWith('@wokmaster.app') || email.endsWith('@testkitchen.local');
  }
}
