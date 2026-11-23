import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseEnquiryDataSource {
  const SupabaseEnquiryDataSource(this._client);

  final SupabaseClient _client;

  static const _enquiryFields =
      'id, customer_id, business_id, service_id, message, status, created_at, updated_at, businesses(name), services(name)';

  Future<Map<String, dynamic>> createEnquiry({
    required String businessId,
    required String? serviceId,
    required String message,
  }) async {
    final row = await _client
        .from('enquiries')
        .insert({
          'business_id': businessId,
          'service_id': serviceId,
          'message': message,
        })
        .select(_enquiryFields)
        .single();
    return _flatten(row);
  }

  Future<List<Map<String, dynamic>>> getCustomerEnquiries() async {
    final rows = await _client
        .from('enquiries')
        .select(_enquiryFields)
        .order('created_at', ascending: false);
    return rows.map(_flatten).toList(growable: false);
  }

  Future<List<Map<String, dynamic>>> getBusinessEnquiries(
    String businessId,
  ) async {
    final rows = await _client
        .from('enquiries')
        .select(_enquiryFields)
        .eq('business_id', businessId)
        .order('created_at', ascending: false);
    return rows.map(_flatten).toList(growable: false);
  }

  Future<void> updateStatus({
    required String enquiryId,
    required String status,
  }) async {
    await _client.rpc(
      'update_enquiry_status',
      params: {'p_enquiry_id': enquiryId, 'p_status': status},
    );
  }

  Map<String, dynamic> _flatten(Map<String, dynamic> row) {
    final data = Map<String, dynamic>.from(row);
    final business = data.remove('businesses') as Map<String, dynamic>?;
    final service = data.remove('services') as Map<String, dynamic>?;
    return {
      ...data,
      'business_name': business?['name'],
      'service_name': service?['name'],
    };
  }
}
