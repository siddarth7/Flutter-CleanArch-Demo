import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../data/repositories/auth_repository_impl.dart';
import '../domain/repositories/auth_repository.dart';
import '../domain/usecases/get_current_user_usecase.dart';
import '../domain/usecases/has_saved_login_session_usecase.dart';
import '../domain/usecases/login_usecase.dart';
import '../domain/usecases/logout_usecase.dart';
import '../domain/usecases/register_usecase.dart';
import '../presentation/provider/auth_provider.dart';

class AuthInjection {
  static List<SingleChildWidget> get providers {
    return [
      Provider<AuthRepository>(
        create: (_) => AuthRepositoryImpl(),
      ),

      Provider<LoginUseCase>(
        create: (context) => LoginUseCase(
          context.read<AuthRepository>(),
        ),
      ),

      Provider<RegisterUseCase>(
        create: (context) => RegisterUseCase(
          context.read<AuthRepository>(),
        ),
      ),

      Provider<LogoutUseCase>(
        create: (context) => LogoutUseCase(
          context.read<AuthRepository>(),
        ),
      ),

      Provider<GetCurrentUserUseCase>(
        create: (context) => GetCurrentUserUseCase(
          context.read<AuthRepository>(),
        ),
      ),

      Provider<HasSavedLoginSessionUseCase>(
        create: (context) => HasSavedLoginSessionUseCase(
          context.read<AuthRepository>(),
        ),
      ),

      ChangeNotifierProvider<AuthProvider>(
        create: (context) => AuthProvider(
          loginUseCase: context.read<LoginUseCase>(),
          registerUseCase: context.read<RegisterUseCase>(),
          logoutUseCase: context.read<LogoutUseCase>(),
          getCurrentUserUseCase: context.read<GetCurrentUserUseCase>(),
          hasSavedLoginSessionUseCase:
              context.read<HasSavedLoginSessionUseCase>(),
        ),
      ),
    ];
  }
}
