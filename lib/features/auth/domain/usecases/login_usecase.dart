import 'package:dartz/dartz.dart';
import 'package:choppacity_ai_tools/core/error/failures.dart';
import 'package:choppacity_ai_tools/core/usecase/usecase.dart';
import 'package:choppacity_ai_tools/features/auth/domain/entities/auth_token.dart';
import 'package:choppacity_ai_tools/features/auth/domain/repositories/auth_repository.dart';

class LoginUseCase implements UseCase<AuthToken, LoginParams> {
  const LoginUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<Either<Failure, AuthToken>> call(LoginParams params) {
    return _repository.login(
      email: params.email,
      password: params.password,
    );
  }
}

class LoginParams {
  const LoginParams({required this.email, required this.password});

  final String email;
  final String password;
}
