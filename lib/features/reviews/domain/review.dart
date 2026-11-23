class Review {
  const Review({
    required this.id,
    required this.enquiryId,
    required this.businessId,
    required this.customerId,
    required this.rating,
    required this.body,
    required this.createdAt,
  });

  final String id;
  final String enquiryId;
  final String businessId;
  final String customerId;
  final int rating;
  final String? body;
  final DateTime createdAt;

  factory Review.fromJson(Map<String, dynamic> json) => Review(
    id: json['id'] as String,
    enquiryId: json['enquiry_id'] as String,
    businessId: json['business_id'] as String,
    customerId: json['customer_id'] as String,
    rating: json['rating'] as int,
    body: json['body'] as String?,
    createdAt: DateTime.parse(json['created_at'] as String),
  );
}
