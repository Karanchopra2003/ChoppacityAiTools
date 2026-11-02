import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:choppacity_ai_tools/core/constants/app_constants.dart';
import 'package:choppacity_ai_tools/core/network/interceptors/auth_interceptor.dart';
import 'package:choppacity_ai_tools/core/network/interceptors/logging_interceptor.dart';

class DioClient {
  const DioClient._();

  static Dio create({
    required String baseUrl,
    required AuthInterceptor authInterceptor,
  }) {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: AppConstants.connectTimeout,
        receiveTimeout: AppConstants.receiveTimeout,
        sendTimeout: AppConstants.sendTimeout,
        headers: {
          HttpHeaders.contentTypeHeader: ContentType.json.value,
          HttpHeaders.acceptHeader: ContentType.json.value,
        },
      ),
    );

    dio.interceptors.add(authInterceptor);
    if (!kReleaseMode) {
      dio.interceptors.add(LoggingInterceptor());
    }

    return dio;
  }
}
