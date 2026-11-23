import 'package:supabase_flutter/supabase_flutter.dart';

import '../domain/review.dart';
import '../domain/review_repository.dart';

class SupabaseReviewRepository implements ReviewRepository {
  const SupabaseReviewRepository(this._client);

  final SupabaseClient _client;

  @override
  Future<Review?> getByEnquiry(String enquiryId) async {
    final rows = await _client
        .from('reviews')
        .select()
        .eq('enquiry_id', enquiryId)
        .limit(1);
    if (rows.isEmpty) return null;
    return Review.fromJson(rows.first);
  }

  @override
  Future<Review> createReview({
    required String enquiryId,
    required int rating,
    required String? body,
  }) async {
    final row = await _client
        .from('reviews')
        .insert({'enquiry_id': enquiryId, 'rating': rating, 'body': body})
        .select()
        .single();
    return Review.fromJson(row);
  }
}
