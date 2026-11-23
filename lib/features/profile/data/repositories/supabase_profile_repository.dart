import '../../domain/entities/profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/supabase_profile_data_source.dart';

class SupabaseProfileRepository implements ProfileRepository {
  const SupabaseProfileRepository(this._dataSource);

  final SupabaseProfileDataSource _dataSource;

  @override
  Future<Profile?> getProfile(String userId) async {
    final row = await _dataSource.getProfile(userId);
    return row == null ? null : Profile.fromJson(row);
  }

  @override
  Future<Profile> updateProfile({
    required String userId,
    String? fullName,
    String? phone,
  }) async {
    final row = await _dataSource.updateProfile(
      userId: userId,
      fullName: fullName,
      phone: phone,
    );
    return Profile.fromJson(row);
  }
}
