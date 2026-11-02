import 'dart:io';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:choppacity_ai_tools/features/food_classifier/domain/entities/food_prediction.dart';
import 'package:choppacity_ai_tools/features/food_classifier/presentation/providers/food_provider.dart';

part 'food_view_model.g.dart';

@riverpod
class FoodPredictionNotifier extends _$FoodPredictionNotifier {
  @override
  AsyncValue<FoodPrediction?> build() {
    return const AsyncData(null);
  }

  Future<void> predictFood(File imageFile) async {
    state = const AsyncLoading();
    final repository = ref.read(foodRepositoryProvider);
    final result = await repository.predictFood(imageFile);
    
    result.fold(
      (failure) => state = AsyncError(failure.message, StackTrace.current),
      (prediction) => state = AsyncData(prediction),
    );
  }
}

@Riverpod(keepAlive: true)
Future<List<String>> foodClasses(Ref ref) async {
  final remote = ref.read(foodRemoteDataSourceProvider);
  return remote.getFoodClasses();
}
