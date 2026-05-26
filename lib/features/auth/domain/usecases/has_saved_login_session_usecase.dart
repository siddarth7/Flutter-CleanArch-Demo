import '../repositories/auth_repository.dart';

class HasSavedLoginSessionUseCase {
  final AuthRepository repository;

  HasSavedLoginSessionUseCase(this.repository);

  Future<bool> call() {
    return repository.hasSavedLoginSession();
  }
}
