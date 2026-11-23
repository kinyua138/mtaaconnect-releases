import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../app/providers.dart';
import '../../auth/presentation/auth_providers.dart';
import '../data/datasources/supabase_enquiry_data_source.dart';
import '../data/repositories/supabase_enquiry_repository.dart';
import '../domain/entities/enquiry.dart';
import '../domain/repositories/enquiry_repository.dart';

final enquiryRepositoryProvider = Provider<EnquiryRepository?>((ref) {
  final client = ref.watch(supabaseClientProvider);
  if (client == null) return null;
  return SupabaseEnquiryRepository(SupabaseEnquiryDataSource(client));
});

final customerEnquiriesProvider = FutureProvider<List<Enquiry>>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  final repository = ref.watch(enquiryRepositoryProvider);
  if (user == null || repository == null) return Future.value(const []);
  return repository.getCustomerEnquiries();
});

final businessEnquiriesProvider = FutureProvider.family<List<Enquiry>, String>((
  ref,
  businessId,
) {
  final repository = ref.watch(enquiryRepositoryProvider);
  if (repository == null) return Future.value(const []);
  return repository.getBusinessEnquiries(businessId);
});
