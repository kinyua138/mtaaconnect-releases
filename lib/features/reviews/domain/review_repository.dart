import 'review.dart';

abstract class ReviewRepository {
  Future<Review?> getByEnquiry(String enquiryId);
  Future<Review> createReview({
    required String enquiryId,
    required int rating,
    required String? body,
  });
}
