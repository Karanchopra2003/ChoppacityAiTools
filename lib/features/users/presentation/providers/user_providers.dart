import 'package:choppacity_ai_tools/core/providers/core_providers.dart';
import 'package:choppacity_ai_tools/features/users/data/datasources/user_remote_data_source.dart';
import 'package:choppacity_ai_tools/features/users/data/repositories/user_repository_impl.dart';
import 'package:choppacity_ai_tools/features/users/domain/repositories/user_repository.dart';
import 'package:choppacity_ai_tools/features/users/domain/usecases/get_users_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_providers.g.dart';

@riverpod
UserRemoteDataSource userRemoteDataSource(Ref ref) =>
    UserRemoteDataSource(ref.watch(dioProvider));

@riverpod
UserRepository userRepository(Ref ref) => UserRepositoryImpl(
      ref.watch(userRemoteDataSourceProvider),
      ref.watch(networkInfoProvider),
    );

@riverpod
GetUsersUseCase getUsersUseCase(Ref ref) =>
    GetUsersUseCase(ref.watch(userRepositoryProvider));
