import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:choppacity_ai_tools/core/config/app_config.dart';
import 'package:choppacity_ai_tools/core/network/dio_client.dart';
import 'package:choppacity_ai_tools/core/network/interceptors/auth_interceptor.dart';
import 'package:choppacity_ai_tools/core/network/network_info.dart';
import 'package:choppacity_ai_tools/core/storage/preferences_service.dart';
import 'package:choppacity_ai_tools/core/storage/secure_storage_service.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'core_providers.g.dart';

@Riverpod(keepAlive: true)
FlutterSecureStorage flutterSecureStorage(Ref ref) =>
    const FlutterSecureStorage();

@Riverpod(keepAlive: true)
SecureStorageService secureStorageService(Ref ref) =>
    SecureStorageService(ref.watch(flutterSecureStorageProvider));

@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(Ref ref) =>
    throw UnimplementedError('sharedPreferencesProvider must be overridden');

@Riverpod(keepAlive: true)
PreferencesService preferencesService(Ref ref) =>
    PreferencesService(ref.watch(sharedPreferencesProvider));

@Riverpod(keepAlive: true)
AuthInterceptor authInterceptor(Ref ref) =>
    AuthInterceptor(ref.watch(secureStorageServiceProvider));

@Riverpod(keepAlive: true)
Dio dio(Ref ref) => DioClient.create(
      baseUrl: AppConfig.instance.baseUrl,
      authInterceptor: ref.watch(authInterceptorProvider),
    );

@Riverpod(keepAlive: true)
Connectivity connectivity(Ref ref) => Connectivity();

@Riverpod(keepAlive: true)
NetworkInfo networkInfo(Ref ref) =>
    NetworkInfoImpl(ref.watch(connectivityProvider));

@Riverpod(keepAlive: true)
Dio chatbotDio(Ref ref) {
  return Dio(
    BaseOptions(
      baseUrl: 'http://192.168.0.29:8000',
      // baseUrl: 'http://192.168.0.104:8000',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 60),
      sendTimeout: const Duration(seconds: 15),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );
}