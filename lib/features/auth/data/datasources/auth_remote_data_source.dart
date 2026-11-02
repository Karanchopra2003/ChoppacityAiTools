import 'package:dio/dio.dart';
import 'package:choppacity_ai_tools/core/constants/api_endpoints.dart';
import 'package:choppacity_ai_tools/features/auth/data/models/auth_response_model.dart';
import 'package:choppacity_ai_tools/features/auth/data/models/login_request_model.dart';
import 'package:retrofit/retrofit.dart';

part 'auth_remote_data_source.g.dart';

@RestApi()
abstract class AuthRemoteDataSource {
  factory AuthRemoteDataSource(Dio dio) = _AuthRemoteDataSource;

  @POST(ApiEndpoints.login)
  Future<AuthResponseModel> login(@Body() LoginRequestModel body);
}
