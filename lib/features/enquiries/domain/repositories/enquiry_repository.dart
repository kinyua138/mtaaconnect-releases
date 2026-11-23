import '../entities/enquiry.dart';

abstract interface class EnquiryRepository {
  Future<Enquiry> createEnquiry({
    required String businessId,
    String? serviceId,
    required String message,
  });

  Future<List<Enquiry>> getCustomerEnquiries();
  Future<List<Enquiry>> getBusinessEnquiries(String businessId);
  Future<void> updateStatus({
    required String enquiryId,
    required String status,
  });
}
