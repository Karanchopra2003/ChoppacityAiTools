import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:choppacity_ai_tools/core/error/failures.dart';
import 'package:choppacity_ai_tools/features/food_classifier/domain/entities/food_prediction.dart';

abstract class FoodRepository {
  Future<Either<Failure, FoodPrediction>> predictFood(File imageFile);
}
