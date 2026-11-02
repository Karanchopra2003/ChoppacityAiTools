import 'package:freezed_annotation/freezed_annotation.dart';

part 'food_prediction.freezed.dart';

@freezed
abstract class FoodPrediction with _$FoodPrediction {
  const factory FoodPrediction({
    required String filename,
    required List<FoodClassProbability> predictions,
  }) = _FoodPrediction;
}

@freezed
abstract class FoodClassProbability with _$FoodClassProbability {
  const factory FoodClassProbability({
    required String food,
    required double confidence,
  }) = _FoodClassProbability;
}
