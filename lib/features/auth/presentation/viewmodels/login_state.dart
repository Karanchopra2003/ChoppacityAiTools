import 'package:choppacity_ai_tools/core/error/failures.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_state.freezed.dart';

enum LoginStatus { initial, submitting, success, failure }

@freezed
abstract class LoginState with _$LoginState {
  const LoginState._();

  const factory LoginState({
    @Default('') String email,
    @Default('') String password,
    @Default(true) bool obscurePassword,
    @Default(LoginStatus.initial) LoginStatus status,
    Failure? failure,
  }) = _LoginState;

  bool get isSubmitting => status == LoginStatus.submitting;
}
