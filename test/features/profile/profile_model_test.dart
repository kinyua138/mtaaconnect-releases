import 'package:flutter_test/flutter_test.dart';
import 'package:mtaaconnect/features/profile/domain/entities/profile.dart';

void main() {
  test('Profile JSON serialization preserves database field names', () {
    final profile = Profile.fromJson({
      'id': 'user-123',
      'full_name': 'Amina Otieno',
      'phone': '+254700000000',
      'avatar_url': null,
      'created_at': '2026-11-23T10:00:00.000Z',
      'updated_at': '2026-11-23T10:30:00.000Z',
    });

    final json = profile.toJson();
    expect(profile.id, 'user-123');
    expect(profile.fullName, 'Amina Otieno');
    expect(profile.phone, '+254700000000');
    expect(json['full_name'], 'Amina Otieno');
    expect(json['avatar_url'], isNull);
  });
}
