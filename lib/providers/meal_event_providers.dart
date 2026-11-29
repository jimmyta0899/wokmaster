import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/services/supabase_service.dart';
import '../data/models/meal_event.dart';
import '../data/repositories/meal_event_repository.dart';

final mealEventRepoProvider = Provider<MealEventRepository>((ref) {
  if (!SupabaseService.isConfigured) return MealEventRepository(null as dynamic);
  return MealEventRepository(SupabaseService.client);
});

/// 按邀请码读饭局；页面上的操作做完后 `ref.invalidate` 它即可刷新。
final mealEventProvider = FutureProvider.family<MealEvent?, String>((ref, code) {
  return ref.watch(mealEventRepoProvider).fetchByCode(code);
});

/// 我发起 / 我参与的饭局。
final myEventsProvider = FutureProvider<List<MealEvent>>((ref) {
  return ref.watch(mealEventRepoProvider).fetchMine();
});
