import 'package:dartz/dartz.dart';
import 'package:choppacity_ai_tools/core/error/failures.dart';
import 'package:choppacity_ai_tools/features/auth/domain/entities/auth_token.dart';

abstract interface class AuthRepository {
  Future<Either<Failure, AuthToken>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, Unit>> logout();

  Future<bool> isLoggedIn();
}
