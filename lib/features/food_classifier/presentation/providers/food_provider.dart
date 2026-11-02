import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:choppacity_ai_tools/core/providers/core_providers.dart';
import 'package:choppacity_ai_tools/features/food_classifier/data/datasources/food_remote_datasource.dart';
import 'package:choppacity_ai_tools/features/food_classifier/data/repositories/food_repository_impl.dart';
import 'package:choppacity_ai_tools/features/food_classifier/domain/repositories/food_repository.dart';

part 'food_provider.g.dart';

@riverpod
FoodRemoteDataSource foodRemoteDataSource(Ref ref) {
  final dio = ref.watch(dioProvider);
  // Using computer's WiFi IP address so the physical phone can connect
  return FoodRemoteDataSource(dio, baseUrl: "http://192.168.0.29:8000"); 
}

@riverpod
FoodRepository foodRepository(Ref ref) {
  return FoodRepositoryImpl(ref.watch(foodRemoteDataSourceProvider));
}


