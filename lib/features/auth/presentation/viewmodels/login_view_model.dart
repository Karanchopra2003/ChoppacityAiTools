import 'package:choppacity_ai_tools/features/auth/domain/usecases/login_usecase.dart';
import 'package:choppacity_ai_tools/features/auth/presentation/providers/auth_providers.dart';
import 'package:choppacity_ai_tools/features/auth/presentation/viewmodels/auth_controller.dart';
import 'package:choppacity_ai_tools/features/auth/presentation/viewmodels/login_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_view_model.g.dart';

@riverpod
class LoginViewModel extends _$LoginViewModel {
  @override
  LoginState build() => const LoginState();

  void emailChanged(String value) =>
      state = state.copyWith(email: value, status: LoginStatus.initial);

  void passwordChanged(String value) =>
      state = state.copyWith(password: value, status: LoginStatus.initial);

  void toggleObscurePassword() =>
      state = state.copyWith(obscurePassword: !state.obscurePassword);

  Future<void> submit() async {
    if (state.isSubmitting) return;
    state = state.copyWith(status: LoginStatus.submitting, failure: null);

    final result = await ref.read(loginUseCaseProvider).call(
          LoginParams(email: state.email.trim(), password: state.password),
        );

    state = result.fold(
      (failure) => state.copyWith(
        status: LoginStatus.failure,
        failure: failure,
      ),
      (_) => state.copyWith(status: LoginStatus.success),
    );

    if (state.status == LoginStatus.success) {
      ref.read(authControllerProvider.notifier).markAuthenticated();
    }
  }
}
