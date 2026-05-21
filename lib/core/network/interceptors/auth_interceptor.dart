import 'package:dio/dio.dart';

/// Attaches bearer token to outgoing requests.
class AuthInterceptor extends Interceptor {
  // TODO: Inject token provider via GetIt.

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // TODO: Read access token and set Authorization header.
    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // TODO: Handle 401 and trigger token refresh.
    super.onError(err, handler);
  }
}
