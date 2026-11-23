import '../../domain/entities/business.dart';
import '../../domain/entities/business_category.dart';
import '../../domain/entities/business_search.dart';
import '../../domain/repositories/discovery_repository.dart';
import '../datasources/supabase_discovery_data_source.dart';

class SupabaseDiscoveryRepository implements DiscoveryRepository {
  const SupabaseDiscoveryRepository(this._dataSource);

  final SupabaseDiscoveryDataSource _dataSource;

  @override
  Future<List<BusinessCategory>> getCategories() async {
    final rows = await _dataSource.getCategories();
    return rows.map(BusinessCategory.fromJson).toList(growable: false);
  }

  @override
  Future<List<Business>> searchBusinesses(BusinessSearch search) async {
    final rows = await _dataSource.searchBusinesses(search);
    return rows.map(Business.fromJson).toList(growable: false);
  }

  @override
  Future<Business?> getBusiness(String businessId) async {
    final results = await searchBusinesses(
      BusinessSearch(businessId: businessId, limit: 1),
    );
    return results.firstOrNull;
  }
}
