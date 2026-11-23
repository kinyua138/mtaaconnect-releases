import '../../../discovery/domain/entities/business_service.dart';
import '../../domain/entities/provider_business.dart';
import '../../domain/repositories/provider_repository.dart';
import '../datasources/supabase_provider_data_source.dart';

class SupabaseProviderRepository implements ProviderRepository {
  const SupabaseProviderRepository(this._dataSource);

  final SupabaseProviderDataSource _dataSource;

  @override
  Future<List<ProviderBusiness>> getOwnedBusinesses(String ownerId) async {
    final rows = await _dataSource.getOwnedBusinesses(ownerId);
    return rows.map(_mapBusiness).toList(growable: false);
  }

  @override
  Future<ProviderBusiness?> getOwnedBusiness(
    String ownerId,
    String businessId,
  ) async {
    final row = await _dataSource.getOwnedBusiness(ownerId, businessId);
    return row == null ? null : _mapBusiness(row);
  }

  @override
  Future<ProviderBusiness> createBusiness({
    required String ownerId,
    required String categoryId,
    required String name,
    String? description,
    String? county,
    String? neighbourhood,
    String? address,
    String? phone,
    String? whatsappNumber,
  }) async => _mapBusiness(
    await _dataSource.createBusiness(
      ownerId: ownerId,
      categoryId: categoryId,
      name: name,
      description: description,
      county: county,
      neighbourhood: neighbourhood,
      address: address,
      phone: phone,
      whatsappNumber: whatsappNumber,
    ),
  );

  @override
  Future<ProviderBusiness> updateBusiness({
    required String ownerId,
    required String businessId,
    required String categoryId,
    required String name,
    String? description,
    String? county,
    String? neighbourhood,
    String? address,
    String? phone,
    String? whatsappNumber,
  }) async => _mapBusiness(
    await _dataSource.updateBusiness(
      ownerId: ownerId,
      businessId: businessId,
      categoryId: categoryId,
      name: name,
      description: description,
      county: county,
      neighbourhood: neighbourhood,
      address: address,
      phone: phone,
      whatsappNumber: whatsappNumber,
    ),
  );

  @override
  Future<List<BusinessService>> getServices(String businessId) async {
    final rows = await _dataSource.getServices(businessId);
    return rows.map(BusinessService.fromJson).toList(growable: false);
  }

  @override
  Future<BusinessService> createService({
    required String businessId,
    required String name,
    String? description,
    double? priceAmount,
    String? priceUnit,
  }) async => BusinessService.fromJson(
    await _dataSource.createService(
      businessId: businessId,
      name: name,
      description: description,
      priceAmount: priceAmount,
      priceUnit: priceUnit,
    ),
  );

  @override
  Future<BusinessService> updateService({
    required String businessId,
    required String serviceId,
    required String name,
    String? description,
    double? priceAmount,
    String? priceUnit,
    required bool isActive,
  }) async => BusinessService.fromJson(
    await _dataSource.updateService(
      businessId: businessId,
      serviceId: serviceId,
      name: name,
      description: description,
      priceAmount: priceAmount,
      priceUnit: priceUnit,
      isActive: isActive,
    ),
  );

  @override
  Future<void> deleteService({
    required String businessId,
    required String serviceId,
  }) => _dataSource.deleteService(businessId: businessId, serviceId: serviceId);

  ProviderBusiness _mapBusiness(Map<String, dynamic> row) {
    final category = row.remove('categories') as Map<String, dynamic>?;
    return ProviderBusiness.fromJson({
      ...row,
      'category_name': category?['name'] ?? 'Uncategorized',
    });
  }
}
