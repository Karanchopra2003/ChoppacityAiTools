import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:choppacity_ai_tools/features/food_classifier/domain/entities/food_prediction.dart';

part 'food_prediction_model.freezed.dart';
part 'food_prediction_model.g.dart';

@freezed
abstract class FoodPredictionModel with _$FoodPredictionModel {
  const FoodPredictionModel._();

  const factory FoodPredictionModel({
    required String filename,
    required List<FoodClassProbabilityModel> predictions,
  }) = _FoodPredictionModel;

  factory FoodPredictionModel.fromJson(Map<String, dynamic> json) => _$FoodPredictionModelFromJson(json);

  FoodPrediction toEntity() => FoodPrediction(
        filename: filename,
        predictions: predictions.map((e) => e.toEntity()).toList(),
      );
}

@freezed
 abstract class FoodClassProbabilityModel with _$FoodClassProbabilityModel {
  const FoodClassProbabilityModel._();

  const factory FoodClassProbabilityModel({
    required String food,
    required double confidence,
  }) = _FoodClassProbabilityModel;

  factory FoodClassProbabilityModel.fromJson(Map<String, dynamic> json) => _$FoodClassProbabilityModelFromJson(json);

  FoodClassProbability toEntity() => FoodClassProbability(
        food: food,
        confidence: confidence,
      );
}
