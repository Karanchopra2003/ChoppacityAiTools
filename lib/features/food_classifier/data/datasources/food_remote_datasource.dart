import 'dart:io';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:choppacity_ai_tools/features/food_classifier/data/models/food_prediction_model.dart';

part 'food_remote_datasource.g.dart';

@RestApi()
abstract class FoodRemoteDataSource {
  factory FoodRemoteDataSource(Dio dio, {String baseUrl}) = _FoodRemoteDataSource;

  @POST("/predict")
  @MultiPart()
  Future<FoodPredictionModel> predictFood(@Part(name: "file") File file);

  @GET("/classes")
  Future<List<String>> getFoodClasses();
}
