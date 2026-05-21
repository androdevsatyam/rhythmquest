/// API-related constants (base URLs, timeouts, headers).
class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://api.rhythmquest.app/v1';
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const String contentType = 'application/json';
}
