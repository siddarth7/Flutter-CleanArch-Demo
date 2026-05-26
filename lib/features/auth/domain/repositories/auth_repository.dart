import '../entities/auth_user_entity.dart';

abstract class AuthRepository {
  Future<AuthUserEntity> register({
    required String email,
    required String password,
  });

  Future<AuthUserEntity> login({
    required String email,
    required String password,
  });

  Future<void> logout();

  AuthUserEntity? getCurrentUser();

  Future<bool> hasSavedLoginSession();
}
