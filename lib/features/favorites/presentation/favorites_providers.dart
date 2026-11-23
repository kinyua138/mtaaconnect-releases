import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../auth/presentation/auth_providers.dart';
import '../data/supabase_favorites_repository.dart';
import '../domain/favorites_repository.dart';

final favoritesRepositoryProvider = Provider<FavoritesRepository?>((ref) {
  final client = ref.watch(supabaseClientProvider);
  if (client == null) return null;
  return SupabaseFavoritesRepository(client);
});

final favoriteBusinessIdsProvider = FutureProvider<List<String>>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  final repository = ref.watch(favoritesRepositoryProvider);
  if (user == null || repository == null) return const [];
  return repository.getFavoriteBusinessIds();
});

final favoriteBusinessIdProvider = Provider.family<bool, String>((
  ref,
  businessId,
) {
  final ids = ref.watch(favoriteBusinessIdsProvider).valueOrNull ?? const [];
  return ids.contains(businessId);
});
