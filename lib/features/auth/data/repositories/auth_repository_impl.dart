import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/auth_user_entity.dart';
import '../../domain/exceptions/auth_exception.dart';
import '../../domain/repositories/auth_repository.dart';
import '../local/auth_local_storage.dart';
import '../models/auth_user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuth firebaseAuth;
  final AuthLocalStorage localStorage;

  AuthRepositoryImpl({
    FirebaseAuth? firebaseAuth,
    AuthLocalStorage? localStorage,
  })  : firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
        localStorage = localStorage ?? AuthLocalStorage();

  @override
  Future<AuthUserEntity> register({
    required String email,
    required String password,
  }) async {
    try {
      final credential =
          await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;

      if (user == null) {
        throw const AuthException(
          'Registration failed.',
        );
      }

      await localStorage.saveLoginSession();

      return AuthUserModel.fromFirebaseUser(user);
    } on FirebaseAuthException catch (e) {
      throw AuthException.fromFirebase(e);
    } on AuthException {
      rethrow;
    } catch (e) {
      throw AuthException(e.toString());
    }
  }

  @override
  Future<AuthUserEntity> login({
    required String email,
    required String password,
  }) async {
    try {
      final credential =
          await firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;

      if (user == null) {
        throw const AuthException(
          'Login failed.',
        );
      }

      await localStorage.saveLoginSession();

      return AuthUserModel.fromFirebaseUser(user);
    } on FirebaseAuthException catch (e) {
      throw AuthException.fromFirebase(e);
    } on AuthException {
      rethrow;
    } catch (e) {
      throw AuthException(e.toString());
    }
  }

  @override
  Future<void> logout() async {
    try {
      await firebaseAuth.signOut();
      await localStorage.clearLoginSession();
    } on FirebaseAuthException catch (e) {
      throw AuthException.fromFirebase(e);
    } catch (e) {
      throw AuthException(e.toString());
    }
  }

  @override
  AuthUserEntity? getCurrentUser() {
    final user = firebaseAuth.currentUser;

    if (user == null) return null;

    return AuthUserModel.fromFirebaseUser(user);
  }

  @override
  Future<bool> hasSavedLoginSession() async {
    final hasLocalSession = await localStorage.isLoggedIn();
    final hasFirebaseUser = firebaseAuth.currentUser != null;

    return hasLocalSession && hasFirebaseUser;
  }
}
