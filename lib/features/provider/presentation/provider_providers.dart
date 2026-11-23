import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../app/providers.dart';
import '../../auth/presentation/auth_providers.dart';
import '../../discovery/domain/entities/business_service.dart';
import '../data/datasources/supabase_provider_data_source.dart';
import '../data/repositories/supabase_provider_repository.dart';
import '../domain/entities/provider_business.dart';
import '../domain/repositories/provider_repository.dart';

final providerRepositoryProvider = Provider<ProviderRepository?>((ref) {
  final client = ref.watch(supabaseClientProvider);
  if (client == null) return null;
  return SupabaseProviderRepository(SupabaseProviderDataSource(client));
});

final ownedBusinessesProvider = FutureProvider<List<ProviderBusiness>>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  final repository = ref.watch(providerRepositoryProvider);
  if (user == null || repository == null) return Future.value(const []);
  return repository.getOwnedBusinesses(user.id);
});

final ownedBusinessProvider = FutureProvider.family<ProviderBusiness?, String>((
  ref,
  businessId,
) {
  final user = ref.watch(authStateProvider).valueOrNull;
  final repository = ref.watch(providerRepositoryProvider);
  if (user == null || repository == null) return Future.value(null);
  return repository.getOwnedBusiness(user.id, businessId);
});

final ownedServicesProvider =
    FutureProvider.family<List<BusinessService>, String>((ref, businessId) {
      final repository = ref.watch(providerRepositoryProvider);
      if (repository == null) return Future.value(const []);
      return repository.getServices(businessId);
    });
