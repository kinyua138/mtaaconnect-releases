abstract class FavoritesRepository {
  Future<List<String>> getFavoriteBusinessIds();
  Future<void> addFavorite(String businessId);
  Future<void> removeFavorite(String businessId);
}
