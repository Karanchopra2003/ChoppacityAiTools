import 'package:choppacity_ai_tools/features/users/domain/entities/app_user.dart';
import 'package:choppacity_ai_tools/features/users/domain/usecases/get_users_usecase.dart';
import 'package:choppacity_ai_tools/features/users/presentation/providers/user_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'users_view_model.g.dart';

@riverpod
class UsersViewModel extends _$UsersViewModel {
  @override
  Future<List<AppUser>> build() => _fetch();

  Future<List<AppUser>> _fetch() async {
    final result =
        await ref.read(getUsersUseCaseProvider).call(const GetUsersParams());
    return result.fold((failure) => throw failure, (users) => users);
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_fetch);
  }
}
