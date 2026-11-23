import 'package:supabase_flutter/supabase_flutter.dart';

import '../domain/favorites_repository.dart';

class SupabaseFavoritesRepository implements FavoritesRepository {
  const SupabaseFavoritesRepository(this._client);

  final SupabaseClient _client;

  @override
  Future<List<String>> getFavoriteBusinessIds() async {
    final rows = await _client
        .from('favorites')
        .select('business_id')
        .order('created_at', ascending: false);

    return rows
        .map((row) => row['business_id'] as String)
        .toList(growable: false);
  }

  @override
  Future<void> addFavorite(String businessId) async {
    await _client.from('favorites').insert({'business_id': businessId});
  }

  @override
  Future<void> removeFavorite(String businessId) async {
    await _client.from('favorites').delete().eq('business_id', businessId);
  }
}
