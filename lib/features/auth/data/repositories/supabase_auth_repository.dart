import 'package:supabase_flutter/supabase_flutter.dart' show User;
import '../../domain/entities/auth_user.dart';
import '../../domain/entities/sign_up_result.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/supabase_auth_data_source.dart';

class SupabaseAuthRepository implements AuthRepository {
  const SupabaseAuthRepository(this._dataSource);

  final SupabaseAuthDataSource _dataSource;

  @override
  Stream<AuthUser?> get authStateChanges =>
      _dataSource.authStateChanges.map(_mapUser);

  @override
  AuthUser? get currentUser => _mapUser(_dataSource.currentUser);

  @override
  Future<SignUpResult> signUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final requiresConfirmation = await _dataSource.signUp(
      fullName: fullName,
      email: email,
      password: password,
    );
    return SignUpResult(requiresEmailConfirmation: requiresConfirmation);
  }

  @override
  Future<void> signIn({required String email, required String password}) =>
      _dataSource.signIn(email: email, password: password);

  @override
  Future<void> sendPasswordReset(String email) =>
      _dataSource.sendPasswordReset(email);

  @override
  Future<void> signOut() => _dataSource.signOut();

  AuthUser? _mapUser(User? user) {
    if (user == null) return null;
    final fullName = user.userMetadata?['full_name'];
    return AuthUser(
      id: user.id,
      email: user.email ?? '',
      fullName: fullName is String ? fullName : null,
    );
  }
}
