import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:choppacity_ai_tools/core/error/failures.dart';
import 'package:choppacity_ai_tools/features/food_classifier/domain/entities/food_prediction.dart';
import 'package:choppacity_ai_tools/features/food_classifier/domain/repositories/food_repository.dart';
import 'package:choppacity_ai_tools/features/food_classifier/data/datasources/food_remote_datasource.dart';

class FoodRepositoryImpl implements FoodRepository {
  final FoodRemoteDataSource remoteDataSource;

  FoodRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, FoodPrediction>> predictFood(File imageFile) async {
    try {
      final responseModel = await remoteDataSource.predictFood(imageFile);
      return Right(responseModel.toEntity());
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout || e.type == DioExceptionType.receiveTimeout) {
        return const Left(TimeoutFailure());
      } else if (e.type == DioExceptionType.connectionError) {
        return const Left(NetworkFailure());
      }
      return const Left(ServerFailure());
    } catch (e) {
      return const Left(UnknownFailure());
    }
  }
}
