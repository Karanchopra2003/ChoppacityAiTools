// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_prediction_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FoodPredictionModel _$FoodPredictionModelFromJson(Map<String, dynamic> json) =>
    _FoodPredictionModel(
      filename: json['filename'] as String,
      predictions: (json['predictions'] as List<dynamic>)
          .map(
            (e) =>
                FoodClassProbabilityModel.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );

Map<String, dynamic> _$FoodPredictionModelToJson(
  _FoodPredictionModel instance,
) => <String, dynamic>{
  'filename': instance.filename,
  'predictions': instance.predictions,
};

_FoodClassProbabilityModel _$FoodClassProbabilityModelFromJson(
  Map<String, dynamic> json,
) => _FoodClassProbabilityModel(
  food: json['food'] as String,
  confidence: (json['confidence'] as num).toDouble(),
);

Map<String, dynamic> _$FoodClassProbabilityModelToJson(
  _FoodClassProbabilityModel instance,
) => <String, dynamic>{
  'food': instance.food,
  'confidence': instance.confidence,
};
