import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/business_search.dart';

class SupabaseDiscoveryDataSource {
  const SupabaseDiscoveryDataSource(this._client);

  final SupabaseClient _client;

  Future<List<Map<String, dynamic>>> getCategories() async {
    final rows = await _client
        .from('categories')
        .select('id, slug, name, icon_key, sort_order')
        .eq('is_active', true)
        .order('sort_order');
    return rows;
  }

  Future<List<Map<String, dynamic>>> searchBusinesses(
    BusinessSearch search,
  ) async {
    final rows = await _client.rpc(
      'search_public_businesses',
      params: {
        'p_query': search.query,
        'p_category_id': search.categoryId,
        'p_county': search.county,
        'p_neighbourhood': search.neighbourhood,
        'p_business_id': search.businessId,
        'p_limit': search.limit,
        'p_offset': search.offset,
      },
    );
    return List<Map<String, dynamic>>.from(rows as List);
  }
}
