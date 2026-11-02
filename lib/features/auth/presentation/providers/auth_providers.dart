import 'package:choppacity_ai_tools/core/providers/core_providers.dart';
import 'package:choppacity_ai_tools/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:choppacity_ai_tools/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:choppacity_ai_tools/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:choppacity_ai_tools/features/auth/domain/repositories/auth_repository.dart';
import 'package:choppacity_ai_tools/features/auth/domain/usecases/login_usecase.dart';
import 'package:choppacity_ai_tools/features/auth/domain/usecases/logout_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_providers.g.dart';

@riverpod
AuthRemoteDataSource authRemoteDataSource(Ref ref) =>
    AuthRemoteDataSource(ref.watch(dioProvider));

@riverpod
AuthLocalDataSource authLocalDataSource(Ref ref) =>
    AuthLocalDataSource(ref.watch(secureStorageServiceProvider));

@riverpod
AuthRepository authRepository(Ref ref) => AuthRepositoryImpl(
      remote: ref.watch(authRemoteDataSourceProvider),
      local: ref.watch(authLocalDataSourceProvider),
      networkInfo: ref.watch(networkInfoProvider),
    );

@riverpod
LoginUseCase loginUseCase(Ref ref) =>
    LoginUseCase(ref.watch(authRepositoryProvider));

@riverpod
LogoutUseCase logoutUseCase(Ref ref) =>
    LogoutUseCase(ref.watch(authRepositoryProvider));
