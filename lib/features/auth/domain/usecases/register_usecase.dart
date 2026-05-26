import '../entities/auth_user_entity.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  Future<AuthUserEntity> call({
    required String email,
    required String password,
  }) {
    return repository.register(
      email: email,
      password: password,
    );
  }
}
