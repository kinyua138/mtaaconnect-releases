import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../auth/presentation/auth_providers.dart';
import '../data/supabase_review_repository.dart';
import '../domain/review.dart';
import '../domain/review_repository.dart';

final reviewRepositoryProvider = Provider<ReviewRepository?>((ref) {
  final client = ref.watch(supabaseClientProvider);
  if (client == null) return null;
  return SupabaseReviewRepository(client);
});

final enquiryReviewProvider = FutureProvider.family<Review?, String>((
  ref,
  enquiryId,
) {
  final user = ref.watch(authStateProvider).valueOrNull;
  final repository = ref.watch(reviewRepositoryProvider);
  if (user == null || repository == null) return null;
  return repository.getByEnquiry(enquiryId);
});
