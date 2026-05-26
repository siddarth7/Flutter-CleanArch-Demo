import 'package:flutter/material.dart';

import '../../domain/entities/auth_user_entity.dart';
import '../../domain/usecases/get_current_user_usecase.dart';
import '../../domain/usecases/has_saved_login_session_usecase.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/register_usecase.dart';

class AuthProvider extends ChangeNotifier {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final LogoutUseCase logoutUseCase;
  final GetCurrentUserUseCase getCurrentUserUseCase;
  final HasSavedLoginSessionUseCase hasSavedLoginSessionUseCase;

  AuthProvider({
    required this.loginUseCase,
    required this.registerUseCase,
    required this.logoutUseCase,
    required this.getCurrentUserUseCase,
    required this.hasSavedLoginSessionUseCase,
  }) {
    currentUser = getCurrentUserUseCase();
  }

  AuthUserEntity? currentUser;
  bool isLoading = false;
  String? errorMessage;

  String? get userId => currentUser?.uid;

  Future<bool> hasSavedLoginSession() async {
    final hasSession = await hasSavedLoginSessionUseCase();

    if (hasSession) {
      currentUser = getCurrentUserUseCase();
      notifyListeners();
    }

    return hasSession;
  }

  Future<bool> login(String email, String password) async {
    return _runAuthAction(
      () => loginUseCase(
        email: email,
        password: password,
      ),
    );
  }

  Future<bool> register(String email, String password) async {
    return _runAuthAction(
      () => registerUseCase(
        email: email,
        password: password,
      ),
    );
  }

  Future<bool> _runAuthAction(
    Future<AuthUserEntity> Function() action,
  ) async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      currentUser = await action();

      isLoading = false;
      notifyListeners();

      return true;
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      notifyListeners();

      return false;
    }
  }

  Future<void> logout() async {
    await logoutUseCase();
    currentUser = null;
    notifyListeners();
  }
}
