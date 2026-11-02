import 'package:dartz/dartz.dart';
import 'package:choppacity_ai_tools/core/error/failures.dart';
import 'package:choppacity_ai_tools/core/network/api_error_mapper.dart';
import 'package:choppacity_ai_tools/core/network/network_info.dart';
import 'package:choppacity_ai_tools/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:choppacity_ai_tools/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:choppacity_ai_tools/features/auth/data/models/login_request_model.dart';
import 'package:choppacity_ai_tools/features/auth/domain/entities/auth_token.dart';
import 'package:choppacity_ai_tools/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required AuthRemoteDataSource remote,
    required AuthLocalDataSource local,
    required NetworkInfo networkInfo,
  })  : _remote = remote,
        _local = local,
        _networkInfo = networkInfo;

  final AuthRemoteDataSource _remote;
  final AuthLocalDataSource _local;
  final NetworkInfo _networkInfo;

  @override
  Future<Either<Failure, AuthToken>> login({
    required String email,
    required String password,
  }) {
    return guardApiCall(() async {
      final response = await _remote.login(
        LoginRequestModel(email: email, password: password),
      );
      final token = response.toEntity();
      await _local.cacheTokens(
        accessToken: token.accessToken,
        refreshToken: token.refreshToken,
      );
      return token;
    }, networkInfo: _networkInfo);
  }

  @override
  Future<Either<Failure, Unit>> logout() async {
    try {
      await _local.clear();
      return const Right(unit);
    } catch (_) {
      return const Left(CacheFailure('Failed to clear session'));
    }
  }

  @override
  Future<bool> isLoggedIn() => _local.hasToken();
}
