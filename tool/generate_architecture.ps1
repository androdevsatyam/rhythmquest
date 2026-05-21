# RhythmQuest architecture generator
$root = Join-Path $PSScriptRoot ".."
$lib = Join-Path $root "lib"

function Ensure-Dir($path) {
    if (-not (Test-Path $path)) { New-Item -ItemType Directory -Path $path -Force | Out-Null }
}

function Write-File($path, $content) {
    $dir = Split-Path $path -Parent
    Ensure-Dir $dir
    Set-Content -Path $path -Value $content -Encoding UTF8
}

# Core placeholder files
$coreFiles = @{
    "core/constants/app_constants.dart" = @'
/// Global application constants for RhythmQuest.
class AppConstants {
  AppConstants._();

  static const String appName = 'RhythmQuest';
  static const String appVersion = '1.0.0';
  static const Duration splashDuration = Duration(seconds: 2);
  static const Duration animationDuration = Duration(milliseconds: 300);
}
'@
    "core/constants/api_constants.dart" = @'
/// API-related constants (base URLs, timeouts, headers).
class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://api.rhythmquest.app/v1';
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const String contentType = 'application/json';
}
'@
    "core/constants/route_constants.dart" = @'
/// Named route path constants used by GoRouter.
class RouteConstants {
  RouteConstants._();

  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String dashboard = '/dashboard';
}
'@
    "core/constants/storage_keys.dart" = @'
/// SharedPreferences and secure storage key constants.
class StorageKeys {
  StorageKeys._();

  static const String accessToken = 'access_token';
  static const String refreshToken = 'refresh_token';
  static const String isOnboarded = 'is_onboarded';
  static const String isGuest = 'is_guest';
  static const String userId = 'user_id';
  static const String themeMode = 'theme_mode';
}
'@
    "core/errors/exceptions.dart" = @'
/// Base exception types thrown by data layer.
class ServerException implements Exception {
  const ServerException({this.message, this.statusCode});
  final String? message;
  final int? statusCode;
}

class CacheException implements Exception {
  const CacheException({this.message});
  final String? message;
}

class NetworkException implements Exception {
  const NetworkException({this.message});
  final String? message;
}

class AuthException implements Exception {
  const AuthException({this.message});
  final String? message;
}

class AudioException implements Exception {
  const AudioException({this.message});
  final String? message;
}
'@
    "core/errors/failures.dart" = @'
import 'package:equatable/equatable.dart';

/// Domain-layer failure representations.
abstract class Failure extends Equatable {
  const Failure({this.message});
  final String? message;

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure({super.message});
}

class CacheFailure extends Failure {
  const CacheFailure({super.message});
}

class NetworkFailure extends Failure {
  const NetworkFailure({super.message});
}

class AuthFailure extends Failure {
  const AuthFailure({super.message});
}

class ValidationFailure extends Failure {
  const ValidationFailure({super.message});
}

class AudioFailure extends Failure {
  const AudioFailure({super.message});
}
'@
    "core/errors/app_exception.dart" = @'
/// Application-level exception wrapper.
class AppException implements Exception {
  const AppException({required this.message, this.code});
  final String message;
  final String? code;

  @override
  String toString() => 'AppException($code): $message';
}
'@
    "core/network/api_client.dart" = @'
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
'@
    "core/network/api_endpoints.dart" = @'
/// REST API endpoint paths.
class ApiEndpoints {
  ApiEndpoints._();

  // Auth
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String refreshToken = '/auth/refresh';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';
  static const String verifyEmail = '/auth/verify-email';
  static const String guestLogin = '/auth/guest';

  // User
  static const String profile = '/users/me';
  static const String updateProfile = '/users/me';

  // Lessons
  static const String lessons = '/lessons';
  static String lessonDetail(String id) => '/lessons/$id';
  static String lessonProgress(String id) => '/lessons/$id/progress';

  // Challenges
  static const String challenges = '/challenges';
  static const String dailyChallenge = '/challenges/daily';
  static String challengeDetail(String id) => '/challenges/$id';
  static String challengeSubmit(String id) => '/challenges/$id/submit';

  // Progression
  static const String progression = '/progression';
  static const String skillTree = '/progression/skills';
  static const String streak = '/progression/streak';

  // Achievements
  static const String achievements = '/achievements';
  static String achievementDetail(String id) => '/achievements/$id';

  // Premium
  static const String subscriptionPlans = '/subscriptions/plans';
  static const String subscribe = '/subscriptions/subscribe';
  static const String manageSubscription = '/subscriptions/manage';

  // Settings
  static const String settings = '/users/me/settings';
}
'@
    "core/network/network_info.dart" = @'
import 'package:connectivity_plus/connectivity_plus.dart';

/// Checks device network connectivity status.
class NetworkInfo {
  NetworkInfo(this._connectivity);

  final Connectivity _connectivity;

  Future<bool> get isConnected async {
    final result = await _connectivity.checkConnectivity();
    return !result.contains(ConnectivityResult.none);
  }

  Stream<List<ConnectivityResult>> get onConnectivityChanged =>
      _connectivity.onConnectivityChanged;
}
'@
    "core/network/interceptors/auth_interceptor.dart" = @'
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
'@
    "core/theme/app_colors.dart" = @'
import 'package:flutter/material.dart';

/// Application color palette placeholders.
class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF6C3CE9);
  static const Color secondary = Color(0xFFFF6B6B);
  static const Color background = Color(0xFF0F0F1A);
  static const Color surface = Color(0xFF1A1A2E);
  static const Color onPrimary = Colors.white;
  static const Color onBackground = Colors.white;
  static const Color error = Color(0xFFE53935);
  static const Color success = Color(0xFF43A047);
}
'@
    "core/theme/app_typography.dart" = @'
import 'package:flutter/material.dart';
import 'package:rhythmquest/core/theme/app_colors.dart';

/// Typography style definitions.
class AppTypography {
  AppTypography._();

  static const String fontFamily = 'Roboto';

  static TextTheme get textTheme => const TextTheme(
        displayLarge: TextStyle(
          fontFamily: fontFamily,
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: AppColors.onBackground,
        ),
        titleLarge: TextStyle(
          fontFamily: fontFamily,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.onBackground,
        ),
        bodyMedium: TextStyle(
          fontFamily: fontFamily,
          fontSize: 14,
          color: AppColors.onBackground,
        ),
      );
}
'@
    "core/theme/app_theme.dart" = @'
import 'package:flutter/material.dart';
import 'package:rhythmquest/core/theme/app_colors.dart';
import 'package:rhythmquest/core/theme/app_typography.dart';

/// Application ThemeData configuration.
class AppTheme {
  AppTheme._();

  static ThemeData get darkTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          surface: AppColors.surface,
          error: AppColors.error,
        ),
        scaffoldBackgroundColor: AppColors.background,
        textTheme: AppTypography.textTheme,
      );
}
'@
    "core/extensions/string_extensions.dart" = @'
/// String utility extensions.
extension StringExtensions on String {
  bool get isValidEmail {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(this);
  }

  String get capitalize =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';
}
'@
    "core/extensions/context_extensions.dart" = @'
import 'package:flutter/material.dart';

/// BuildContext convenience extensions.
extension ContextExtensions on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
  ColorScheme get colorScheme => theme.colorScheme;
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  Size get screenSize => mediaQuery.size;
}
'@
    "core/extensions/datetime_extensions.dart" = @'
import 'package:intl/intl.dart';

/// DateTime formatting extensions.
extension DateTimeExtensions on DateTime {
  String toDisplayDate() => DateFormat('MMM d, yyyy').format(this);

  String toRelative() {
    final diff = DateTime.now().difference(this);
    if (diff.inDays > 0) return '${diff.inDays}d ago';
    if (diff.inHours > 0) return '${diff.inHours}h ago';
    return '${diff.inMinutes}m ago';
  }
}
'@
    "core/utils/validators.dart" = @'
/// Input validation helpers.
class Validators {
  Validators._();

  static String? email(String? value) {
    if (value == null || value.isEmpty) return 'Email is required';
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return 'Enter a valid email';
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    if (value.length < 8) return 'Password must be at least 8 characters';
    return null;
  }

  static String? required(String? value, {String field = 'Field'}) {
    if (value == null || value.trim().isEmpty) {
      return '$field is required';
    }
    return null;
  }
}
'@
    "core/utils/logger.dart" = @'
import 'package:flutter/foundation.dart';

/// Simple application logger.
class AppLogger {
  AppLogger._();

  static void d(String message, {String? tag}) {
    if (kDebugMode) {
      debugPrint('[${tag ?? 'RhythmQuest'}] $message');
    }
  }

  static void e(String message, {Object? error, StackTrace? stackTrace}) {
    if (kDebugMode) {
      debugPrint('[ERROR] $message');
      if (error != null) debugPrint('Error: $error');
      if (stackTrace != null) debugPrint('Stack: $stackTrace');
    }
  }
}
'@
    "core/utils/result.dart" = @'
import 'package:fpdart/fpdart.dart';
import 'package:rhythmquest/core/errors/failures.dart';

/// Type alias for Either-based results in the domain layer.
typedef Result<T> = Either<Failure, T>;
'@
}

foreach ($key in $coreFiles.Keys) {
    Write-File (Join-Path $lib $key) $coreFiles[$key]
}

Write-Host "Core files generated."
