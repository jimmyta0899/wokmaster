import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/services/supabase_service.dart';
import '../data/models/community_post.dart';
import '../data/repositories/community_repository.dart';

final communityRepositoryProvider = Provider<CommunityRepository>((ref) {
  if (!SupabaseService.isConfigured) return CommunityRepository(null as dynamic);
  return SupabaseService.communityRepository;
});

/// 社区 feed（所有用户发布的改版）。
final communityFeedProvider = FutureProvider<List<CommunityPost>>((ref) async {
  if (!SupabaseService.isConfigured) return const <CommunityPost>[];
  try { return await ref.watch(communityRepositoryProvider).fetchFeed(); }
  catch (_) { return const <CommunityPost>[]; }
});

/// 单个帖子（详情页）。
final communityPostProvider =
    FutureProvider.family<CommunityPost?, String>((ref, id) async {
  if (!SupabaseService.isConfigured) return null;
  try { return await ref.watch(communityRepositoryProvider).fetchPost(id); }
  catch (_) { return null; }
});

/// 我发过的改版。
final myPostsProvider = FutureProvider<List<CommunityPost>>((ref) async {
  if (!SupabaseService.isConfigured) return const <CommunityPost>[];
  try { return await ref.watch(communityRepositoryProvider).fetchMine(); }
  catch (_) { return const <CommunityPost>[]; }
});

/// 我赞过的帖子 id（登录态变化时由页面 invalidate）。
final likedPostsProvider = FutureProvider<Set<String>>((ref) async {
  if (!SupabaseService.isConfigured) return const <String>{};
  try { return await ref.watch(communityRepositoryProvider).likedPostIds(); }
  catch (_) { return const <String>{}; }
});

/// 菜谱详情页评论（recipe_comments，带图）。
final recipeCommentsProvider =
    FutureProvider.family<List<RecipeCommentItem>, String>((ref, recipeId) async {
  if (!SupabaseService.isConfigured) return const <RecipeCommentItem>[];
  try { return await ref.watch(communityRepositoryProvider).fetchRecipeComments(recipeId); }
  catch (_) { return const <RecipeCommentItem>[]; }
});

/// 社区帖详情页评论（adjusted_recipe_comments）。
final postCommentsProvider =
    FutureProvider.family<List<PostComment>, String>((ref, postId) async {
  if (!SupabaseService.isConfigured) return const <PostComment>[];
  try { return await ref.watch(communityRepositoryProvider).fetchPostComments(postId); }
  catch (_) { return const <PostComment>[]; }
});
