import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:choppacity_ai_tools/core/error/failures.dart';
import 'package:choppacity_ai_tools/core/network/network_info.dart';

Future<Either<Failure, T>> guardApiCall<T>(
  Future<T> Function() call, {
  NetworkInfo? networkInfo,
}) async {
  try {
    if (networkInfo != null && !await networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }
    return Right(await call());
  } on DioException catch (e) {
    return Left(e.toFailure());
  } catch (e) {
    return Left(UnknownFailure(e.toString()));
  }
}

extension DioExceptionMapper on DioException {
  Failure toFailure() {
    switch (type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const TimeoutFailure();
      case DioExceptionType.connectionError:
        return const NetworkFailure();
      case DioExceptionType.badResponse:
        final statusCode = response?.statusCode;
        if (statusCode == 401 || statusCode == 403) {
          return const UnauthorizedFailure();
        }
        return ServerFailure(_messageFromResponse() ?? 'Server error ($statusCode)');
      case DioExceptionType.cancel:
        return const UnknownFailure('Request was cancelled');
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
        return const UnknownFailure();
    }
  }

  String? _messageFromResponse() {
    final data = response?.data;
    if (data is Map<String, dynamic>) {
      final value = data['message'] ?? data['error'];
      if (value is String && value.isNotEmpty) return value;
    }
    return null;
  }
}
