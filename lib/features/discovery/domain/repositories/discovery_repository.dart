import '../entities/business.dart';
import '../entities/business_category.dart';
import '../entities/business_search.dart';

abstract interface class DiscoveryRepository {
  Future<List<BusinessCategory>> getCategories();
  Future<List<Business>> searchBusinesses(BusinessSearch search);
  Future<Business?> getBusiness(String businessId);
}
