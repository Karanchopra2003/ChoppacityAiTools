import 'package:choppacity_ai_tools/core/usecase/usecase.dart';
import 'package:choppacity_ai_tools/features/auth/presentation/providers/auth_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_controller.g.dart';

enum AuthStatus { unknown, authenticated, unauthenticated }

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  @override
  AuthStatus build() {
    _resolveInitialStatus();
    return AuthStatus.unknown;
  }

  Future<void> _resolveInitialStatus() async {
    final isLoggedIn = await ref.read(authRepositoryProvider).isLoggedIn();
    state = isLoggedIn ? AuthStatus.authenticated : AuthStatus.unauthenticated;
  }

  void markAuthenticated() => state = AuthStatus.authenticated;

  Future<void> logout() async {
    await ref.read(logoutUseCaseProvider).call(const NoParams());
    state = AuthStatus.unauthenticated;
  }
}
