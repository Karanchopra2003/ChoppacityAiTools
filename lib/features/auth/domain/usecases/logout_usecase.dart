import 'package:dartz/dartz.dart';
import 'package:choppacity_ai_tools/core/error/failures.dart';
import 'package:choppacity_ai_tools/core/usecase/usecase.dart';
import 'package:choppacity_ai_tools/features/auth/domain/repositories/auth_repository.dart';

class LogoutUseCase implements UseCase<Unit, NoParams> {
  const LogoutUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(NoParams params) => _repository.logout();
}
