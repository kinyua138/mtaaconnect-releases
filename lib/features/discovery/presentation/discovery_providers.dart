import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/providers.dart';
import '../data/datasources/supabase_discovery_data_source.dart';
import '../data/repositories/supabase_discovery_repository.dart';
import '../domain/entities/business.dart';
import '../domain/entities/business_category.dart';
import '../domain/entities/business_search.dart';
import '../domain/repositories/discovery_repository.dart';

final discoveryRefreshProvider = StateProvider<int>((ref) => 0);

final discoveryRepositoryProvider = Provider<DiscoveryRepository?>((ref) {
  final client = ref.watch(supabaseClientProvider);
  if (client == null) return null;
  return SupabaseDiscoveryRepository(SupabaseDiscoveryDataSource(client));
});

final businessCategoriesProvider = FutureProvider<List<BusinessCategory>>((
  ref,
) {
  ref.watch(discoveryRefreshProvider);
  final repository = ref.watch(discoveryRepositoryProvider);
  if (repository == null) return Future.value(const []);
  return repository.getCategories();
});

final businessSearchProvider =
    FutureProvider.family<List<Business>, BusinessSearch>((ref, search) {
      ref.watch(discoveryRefreshProvider);
      final repository = ref.watch(discoveryRepositoryProvider);
      if (repository == null) return Future.value(const []);
      return repository.searchBusinesses(search);
    });

final businessDetailsProvider = FutureProvider.family<Business?, String>((
  ref,
  businessId,
) {
  ref.watch(discoveryRefreshProvider);
  final repository = ref.watch(discoveryRepositoryProvider);
  if (repository == null) return Future.value(null);
  return repository.getBusiness(businessId);
});
