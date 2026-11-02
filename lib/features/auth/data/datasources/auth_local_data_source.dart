import 'package:choppacity_ai_tools/core/storage/secure_storage_service.dart';

class AuthLocalDataSource {
  AuthLocalDataSource(this._secureStorage);

  final SecureStorageService _secureStorage;

  Future<void> cacheTokens({
    required String accessToken,
    String? refreshToken,
  }) {
    return _secureStorage.saveTokens(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
  }

  Future<void> clear() => _secureStorage.clearTokens();

  Future<bool> hasToken() async {
    final token = await _secureStorage.getAccessToken();
    return token != null && token.isNotEmpty;
  }
}
