import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/providers.dart';
import '../data/datasources/supabase_profile_data_source.dart';
import '../data/repositories/supabase_profile_repository.dart';
import '../domain/entities/profile.dart';
import '../domain/repositories/profile_repository.dart';

final profileRepositoryProvider = Provider<ProfileRepository?>((ref) {
  final client = ref.watch(supabaseClientProvider);
  if (client == null) return null;
  return SupabaseProfileRepository(SupabaseProfileDataSource(client));
});

final profileProvider = FutureProvider.family<Profile?, String>((ref, userId) {
  final repository = ref.watch(profileRepositoryProvider);
  if (repository == null) return Future.value(null);
  return repository.getProfile(userId);
});
