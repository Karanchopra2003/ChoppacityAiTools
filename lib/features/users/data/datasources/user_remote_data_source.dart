import 'package:dio/dio.dart';
import 'package:choppacity_ai_tools/core/constants/api_endpoints.dart';
import 'package:choppacity_ai_tools/features/users/data/models/user_list_response_model.dart';
import 'package:retrofit/retrofit.dart';

part 'user_remote_data_source.g.dart';

@RestApi()
abstract class UserRemoteDataSource {
  factory UserRemoteDataSource(Dio dio) = _UserRemoteDataSource;

  @GET(ApiEndpoints.users)
  Future<UserListResponseModel> getUsers(@Query('page') int page);
}
