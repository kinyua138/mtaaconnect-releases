import '../../../discovery/domain/entities/business_service.dart';
import '../entities/provider_business.dart';

abstract interface class ProviderRepository {
  Future<List<ProviderBusiness>> getOwnedBusinesses(String ownerId);
  Future<ProviderBusiness?> getOwnedBusiness(String ownerId, String businessId);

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
  });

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
  });

  Future<List<BusinessService>> getServices(String businessId);

  Future<BusinessService> createService({
    required String businessId,
    required String name,
    String? description,
    double? priceAmount,
    String? priceUnit,
  });

  Future<BusinessService> updateService({
    required String businessId,
    required String serviceId,
    required String name,
    String? description,
    double? priceAmount,
    String? priceUnit,
    required bool isActive,
  });

  Future<void> deleteService({
    required String businessId,
    required String serviceId,
  });
}
