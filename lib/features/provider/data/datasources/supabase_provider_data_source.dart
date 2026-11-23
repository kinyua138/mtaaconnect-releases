import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseProviderDataSource {
  const SupabaseProviderDataSource(this._client);

  final SupabaseClient _client;

  static const _businessFields =
      'id, name, category_id, description, county, neighbourhood, address, phone, whatsapp_number, profile_photo_url, is_published, verification_status, created_at, categories(name)';

  Future<List<Map<String, dynamic>>> getOwnedBusinesses(String ownerId) async =>
      await _client
          .from('businesses')
          .select(_businessFields)
          .eq('owner_id', ownerId)
          .order('created_at', ascending: false);

  Future<Map<String, dynamic>?> getOwnedBusiness(
    String ownerId,
    String businessId,
  ) => _client
      .from('businesses')
      .select(_businessFields)
      .eq('owner_id', ownerId)
      .eq('id', businessId)
      .maybeSingle();

  Future<Map<String, dynamic>> createBusiness({
    required String ownerId,
    required String categoryId,
    required String name,
    required String? description,
    required String? county,
    required String? neighbourhood,
    required String? address,
    required String? phone,
    required String? whatsappNumber,
  }) async => _client
      .from('businesses')
      .insert({
        'owner_id': ownerId,
        'category_id': categoryId,
        'name': name,
        'description': description,
        'county': county,
        'neighbourhood': neighbourhood,
        'address': address,
        'phone': phone,
        'whatsapp_number': whatsappNumber,
      })
      .select(_businessFields)
      .single();

  Future<Map<String, dynamic>> updateBusiness({
    required String ownerId,
    required String businessId,
    required String categoryId,
    required String name,
    required String? description,
    required String? county,
    required String? neighbourhood,
    required String? address,
    required String? phone,
    required String? whatsappNumber,
  }) async => _client
      .from('businesses')
      .update({
        'category_id': categoryId,
        'name': name,
        'description': description,
        'county': county,
        'neighbourhood': neighbourhood,
        'address': address,
        'phone': phone,
        'whatsapp_number': whatsappNumber,
      })
      .eq('owner_id', ownerId)
      .eq('id', businessId)
      .select(_businessFields)
      .single();

  Future<List<Map<String, dynamic>>> getServices(
    String businessId,
  ) async => await _client
      .from('services')
      .select(
        'id, name, description, price_amount, price_currency, price_unit, is_active',
      )
      .eq('business_id', businessId)
      .order('name');

  Future<Map<String, dynamic>> createService({
    required String businessId,
    required String name,
    required String? description,
    required double? priceAmount,
    required String? priceUnit,
  }) async => _client
      .from('services')
      .insert({
        'business_id': businessId,
        'name': name,
        'description': description,
        'price_amount': priceAmount,
        'price_unit': priceUnit,
      })
      .select(
        'id, name, description, price_amount, price_currency, price_unit, is_active',
      )
      .single();

  Future<Map<String, dynamic>> updateService({
    required String businessId,
    required String serviceId,
    required String name,
    required String? description,
    required double? priceAmount,
    required String? priceUnit,
    required bool isActive,
  }) async => _client
      .from('services')
      .update({
        'name': name,
        'description': description,
        'price_amount': priceAmount,
        'price_unit': priceUnit,
        'is_active': isActive,
      })
      .eq('business_id', businessId)
      .eq('id', serviceId)
      .select(
        'id, name, description, price_amount, price_currency, price_unit, is_active',
      )
      .single();

  Future<void> deleteService({
    required String businessId,
    required String serviceId,
  }) async {
    await _client
        .from('services')
        .delete()
        .eq('business_id', businessId)
        .eq('id', serviceId);
  }
}
