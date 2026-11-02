import 'package:choppacity_ai_tools/features/auth/domain/entities/auth_token.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_response_model.freezed.dart';
part 'auth_response_model.g.dart';

@freezed
abstract class AuthResponseModel with _$AuthResponseModel {
  const AuthResponseModel._();

  const factory AuthResponseModel({
    required String token,
    @JsonKey(name: 'refresh_token') String? refreshToken,
  }) = _AuthResponseModel;

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseModelFromJson(json);

  AuthToken toEntity() =>
      AuthToken(accessToken: token, refreshToken: refreshToken);
}
