import 'package:dartz/dartz.dart';
import 'package:choppacity_ai_tools/core/error/failures.dart';
import 'package:choppacity_ai_tools/features/users/domain/entities/app_user.dart';

abstract interface class UserRepository {
  Future<Either<Failure, List<AppUser>>> getUsers({required int page});
}
