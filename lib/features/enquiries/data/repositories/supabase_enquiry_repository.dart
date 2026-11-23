import '../../domain/entities/enquiry.dart';
import '../../domain/repositories/enquiry_repository.dart';
import '../datasources/supabase_enquiry_data_source.dart';

class SupabaseEnquiryRepository implements EnquiryRepository {
  const SupabaseEnquiryRepository(this._dataSource);

  final SupabaseEnquiryDataSource _dataSource;

  @override
  Future<Enquiry> createEnquiry({
    required String businessId,
    String? serviceId,
    required String message,
  }) async => Enquiry.fromJson(
    await _dataSource.createEnquiry(
      businessId: businessId,
      serviceId: serviceId,
      message: message,
    ),
  );

  @override
  Future<List<Enquiry>> getCustomerEnquiries() async =>
      (await _dataSource.getCustomerEnquiries())
          .map(Enquiry.fromJson)
          .toList(growable: false);

  @override
  Future<List<Enquiry>> getBusinessEnquiries(String businessId) async =>
      (await _dataSource.getBusinessEnquiries(
        businessId,
      )).map(Enquiry.fromJson).toList(growable: false);

  @override
  Future<void> updateStatus({
    required String enquiryId,
    required String status,
  }) => _dataSource.updateStatus(enquiryId: enquiryId, status: status);
}
