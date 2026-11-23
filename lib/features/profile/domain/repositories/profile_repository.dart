import '../entities/profile.dart';

abstract interface class ProfileRepository {
  Future<Profile?> getProfile(String userId);

  Future<Profile> updateProfile({
    required String userId,
    String? fullName,
    String? phone,
  });
}
