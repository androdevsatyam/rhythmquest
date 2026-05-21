import 'package:dio/dio.dart';
import 'package:rhythmquest/core/constants/api_constants.dart';

/// HTTP client wrapper around Dio.
class ApiClient {
  ApiClient({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: ApiConstants.baseUrl,
                connectTimeout: ApiConstants.connectTimeout,
                receiveTimeout: ApiConstants.receiveTimeout,
                headers: {'Content-Type': ApiConstants.contentType},
              ),
            );

  final Dio _dio;

  Dio get client => _dio;

  // TODO: Add interceptors for auth, logging, and retry logic.
}
