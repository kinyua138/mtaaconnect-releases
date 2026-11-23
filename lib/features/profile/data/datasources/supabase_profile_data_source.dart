import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseProfileDataSource {
  const SupabaseProfileDataSource(this._client);

  final SupabaseClient _client;

  Future<Map<String, dynamic>?> getProfile(String userId) =>
      _client.from('profiles').select().eq('id', userId).maybeSingle();

  Future<Map<String, dynamic>> updateProfile({
    required String userId,
    required String? fullName,
    required String? phone,
  }) async => _client
      .from('profiles')
      .update({'full_name': fullName, 'phone': phone})
      .eq('id', userId)
      .select()
      .single();
}
