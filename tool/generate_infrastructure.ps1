$root = Join-Path $PSScriptRoot ".."
$lib = Join-Path $root "lib"
$configPath = Join-Path $PSScriptRoot "screens_config.json"
$screens = Get-Content $configPath -Raw | ConvertFrom-Json

function Write-File($path, $content) {
    $dir = Split-Path $path -Parent
    if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
    [System.IO.File]::WriteAllText($path, $content.TrimStart() + "`n", [System.Text.UTF8Encoding]::new($false))
}

# --- Services ---
Write-File (Join-Path $lib "services/analytics/analytics_events.dart") @'
/// Centralized analytics event name constants.
class AnalyticsEvents {
  AnalyticsEvents._();

  static const String appLaunched = 'app_launched';
  static const String splashCompleted = 'splash_completed';
  static const String loginClicked = 'login_clicked';
  static const String guestLoginClicked = 'guest_login_clicked';
  static const String loginSuccess = 'login_success';
  static const String loginFailed = 'login_failed';
  static const String lessonCompleted = 'lesson_completed';
  static const String challengeSubmitted = 'challenge_submitted';
  static const String purchaseCompleted = 'purchase_completed';
}
'@

Write-File (Join-Path $lib "services/analytics/analytics_service.dart") @'
import 'package:rhythmquest/services/analytics/analytics_events.dart';

/// Analytics tracking service contract.
abstract class AnalyticsService {
  Future<void> logEvent(String name, {Map<String, Object?>? parameters});
  Future<void> setUserId(String? userId);
  Future<void> setUserProperty(String name, String value);
}

/// Default analytics implementation placeholder.
class AnalyticsServiceImpl implements AnalyticsService {
  @override
  Future<void> logEvent(String name, {Map<String, Object?>? parameters}) async {
    // TODO: Integrate Firebase Analytics / Mixpanel / etc.
  }

  @override
  Future<void> setUserId(String? userId) async {}

  @override
  Future<void> setUserProperty(String name, String value) async {}
}
'@

Write-File (Join-Path $lib "services/notifications/notification_service.dart") @'
/// Push and local notification service contract.
abstract class NotificationService {
  Future<void> initialize();
  Future<void> requestPermission();
  Future<String?> getDeviceToken();
  Future<void> scheduleLocalNotification({
    required int id,
    required String title,
    required String body,
  });
}

/// Notification service placeholder implementation.
class NotificationServiceImpl implements NotificationService {
  @override
  Future<void> initialize() async {
    // TODO: Initialize FCM / local notifications plugin.
  }

  @override
  Future<void> requestPermission() async {}

  @override
  Future<String?> getDeviceToken() async => null;

  @override
  Future<void> scheduleLocalNotification({
    required int id,
    required String title,
    required String body,
  }) async {}
}
'@

Write-File (Join-Path $lib "services/audio/audio_service.dart") @'
/// Audio playback and recording service for lessons and challenges.
abstract class AudioService {
  Future<void> initialize();
  Future<void> playAsset(String assetPath);
  Future<void> playUrl(String url);
  Future<void> stop();
  Future<void> startRecording();
  Future<String?> stopRecording();
  Future<double> analyzePitch();
  void dispose();
}

/// Audio service placeholder implementation.
class AudioServiceImpl implements AudioService {
  @override
  Future<void> initialize() async {}

  @override
  Future<void> playAsset(String assetPath) async {}

  @override
  Future<void> playUrl(String url) async {}

  @override
  Future<void> stop() async {}

  @override
  Future<void> startRecording() async {}

  @override
  Future<String?> stopRecording() async => null;

  @override
  Future<double> analyzePitch() async => 0.0;

  @override
  void dispose() {}
}
'@

Write-File (Join-Path $lib "services/audio/audio_player_manager.dart") @'
import 'package:rhythmquest/services/audio/audio_service.dart';

/// Manages audio session lifecycle across features.
class AudioPlayerManager {
  AudioPlayerManager(this._audioService);

  final AudioService _audioService;

  bool _isSessionActive = false;

  Future<void> beginSession() async {
    if (!_isSessionActive) {
      await _audioService.initialize();
      _isSessionActive = true;
    }
  }

  Future<void> endSession() async {
    await _audioService.stop();
    _isSessionActive = false;
  }
}
'@

Write-File (Join-Path $lib "services/subscriptions/subscription_service.dart") @'
/// In-app subscription and premium entitlement service.
abstract class SubscriptionService {
  Future<void> initialize();
  Future<List<Map<String, dynamic>>> getAvailablePlans();
  Future<bool> purchase(String productId);
  Future<bool> restorePurchases();
  Future<bool> isPremiumActive();
  Stream<bool> get premiumStatusStream;
}

/// Subscription service placeholder implementation.
class SubscriptionServiceImpl implements SubscriptionService {
  @override
  Future<void> initialize() async {}

  @override
  Future<List<Map<String, dynamic>>> getAvailablePlans() async => [];

  @override
  Future<bool> purchase(String productId) async => false;

  @override
  Future<bool> restorePurchases() async => false;

  @override
  Future<bool> isPremiumActive() async => false;

  @override
  Stream<bool> get premiumStatusStream => Stream.value(false);
}
'@

# --- Shared ---
Write-File (Join-Path $lib "shared/models/api_response.dart") @'
import 'package:equatable/equatable.dart';

/// Generic API response wrapper.
class ApiResponse<T> extends Equatable {
  const ApiResponse({
    required this.success,
    this.data,
    this.message,
    this.statusCode,
  });

  final bool success;
  final T? data;
  final String? message;
  final int? statusCode;

  @override
  List<Object?> get props => [success, data, message, statusCode];
}
'@

Write-File (Join-Path $lib "shared/models/user_model.dart") @'
import 'package:equatable/equatable.dart';

/// Shared user model used across features.
class UserModel extends Equatable {
  const UserModel({
    required this.id,
    required this.email,
    this.displayName,
    this.avatarUrl,
    this.isPremium = false,
    this.isGuest = false,
  });

  final String id;
  final String email;
  final String? displayName;
  final String? avatarUrl;
  final bool isPremium;
  final bool isGuest;

  @override
  List<Object?> get props =>
      [id, email, displayName, avatarUrl, isPremium, isGuest];
}
'@

Write-File (Join-Path $lib "shared/widgets/loading_widget.dart") @'
import 'package:flutter/material.dart';

/// Shared loading indicator placeholder.
class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}
'@

Write-File (Join-Path $lib "shared/widgets/error_display_widget.dart") @'
import 'package:flutter/material.dart';

/// Shared error display placeholder.
class ErrorDisplayWidget extends StatelessWidget {
  const ErrorDisplayWidget({
    super.key,
    required this.message,
    this.onRetry,
  });

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message),
          if (onRetry != null)
            TextButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}
'@

Write-File (Join-Path $lib "shared/widgets/empty_state_widget.dart") @'
import 'package:flutter/material.dart';

/// Shared empty state placeholder.
class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({
    super.key,
    required this.message,
  });

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(child: Text(message));
  }
}
'@

# --- DI ---
Write-File (Join-Path $lib "di/injection.dart") @'
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:rhythmquest/core/network/api_client.dart';
import 'package:rhythmquest/core/network/network_info.dart';
import 'package:rhythmquest/services/analytics/analytics_service.dart';
import 'package:rhythmquest/services/audio/audio_service.dart';
import 'package:rhythmquest/services/audio/audio_player_manager.dart';
import 'package:rhythmquest/services/notifications/notification_service.dart';
import 'package:rhythmquest/services/subscriptions/subscription_service.dart';

final GetIt sl = GetIt.instance;

/// Registers all dependencies with GetIt service locator.
Future<void> configureDependencies() async {
  // Core
  sl.registerLazySingleton<Connectivity>(() => Connectivity());
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfo(sl()));
  sl.registerLazySingleton<ApiClient>(() => ApiClient());
  sl.registerLazySingleton<Dio>(() => sl<ApiClient>().client);

  // Services
  sl.registerLazySingleton<AnalyticsService>(() => AnalyticsServiceImpl());
  sl.registerLazySingleton<NotificationService>(
    () => NotificationServiceImpl(),
  );
  sl.registerLazySingleton<AudioService>(() => AudioServiceImpl());
  sl.registerLazySingleton<AudioPlayerManager>(
    () => AudioPlayerManager(sl()),
  );
  sl.registerLazySingleton<SubscriptionService>(
    () => SubscriptionServiceImpl(),
  );

  // TODO: Register feature repositories, datasources, and use cases.
}
'@

Write-File (Join-Path $lib "di/service_locator.dart") @'
export 'package:rhythmquest/di/injection.dart';
'@

Write-File (Join-Path $lib "di/providers.dart") @'
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rhythmquest/di/injection.dart';
import 'package:rhythmquest/services/analytics/analytics_service.dart';
import 'package:rhythmquest/services/audio/audio_service.dart';
import 'package:rhythmquest/services/notifications/notification_service.dart';
import 'package:rhythmquest/services/subscriptions/subscription_service.dart';

/// Global Riverpod providers bridging GetIt services.
final analyticsServiceProvider = Provider<AnalyticsService>(
  (ref) => sl<AnalyticsService>(),
);

final notificationServiceProvider = Provider<NotificationService>(
  (ref) => sl<NotificationService>(),
);

final audioServiceProvider = Provider<AudioService>(
  (ref) => sl<AudioService>(),
);

final subscriptionServiceProvider = Provider<SubscriptionService>(
  (ref) => sl<SubscriptionService>(),
);
'@

# --- Router ---
$imports = @()
$routes = @()

foreach ($s in $screens) {
    $importPath = "package:rhythmquest/features/$($s.feature)/presentation/screens/$($s.file).dart"
    $imports += "import '$importPath';"
    $routes += @"
    GoRoute(
      path: $($s.class)::routePath,
      name: $($s.class)::routeName,
      builder: (context, state) => const $($s.class)(),
    ),"@
}

$importsText = ($imports | Select-Object -Unique) -join "`n"
$routesText = $routes -join "`n"

Write-File (Join-Path $lib "core/router/route_paths.dart") @'
/// Type-safe route path definitions for GoRouter.
class RoutePaths {
  RoutePaths._();

  static const String splash = '/';
  static const String onboardingWelcome = '/onboarding/welcome';
  static const String onboardingTour = '/onboarding/feature_tour';
  static const String onboardingPermissions = '/onboarding/permissions';
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String forgotPassword = '/auth/forgot_password';
  static const String resetPassword = '/auth/reset_password';
  static const String verifyEmail = '/auth/verify_email';
  static const String dashboard = '/dashboard/dashboard';
  static const String explore = '/dashboard/explore';
  static const String activityFeed = '/dashboard/activity_feed';
  static const String lessonCatalog = '/lesson/lesson_catalog';
  static const String lessonDetail = '/lesson/lesson_detail';
  static const String lessonPractice = '/lesson/lesson_practice';
  static const String lessonComplete = '/lesson/lesson_complete';
  static const String challengeHub = '/challenge/challenge_hub';
  static const String dailyChallenge = '/challenge/daily_challenge';
  static const String challengeDetail = '/challenge/challenge_detail';
  static const String challengePlay = '/challenge/challenge_play';
  static const String challengeResult = '/challenge/challenge_result';
  static const String progressionMap = '/progression/progression_map';
  static const String levelDetail = '/progression/level_detail';
  static const String skillTree = '/progression/skill_tree';
  static const String streak = '/progression/streak';
  static const String achievementsList = '/achievements/achievements_list';
  static const String achievementDetail = '/achievements/achievement_detail';
  static const String badges = '/achievements/badges';
  static const String profile = '/profile/profile';
  static const String editProfile = '/profile/edit_profile';
  static const String premiumPlans = '/premium/premium_plans';
  static const String subscriptionCheckout = '/premium/subscription_checkout';
  static const String manageSubscription = '/premium/manage_subscription';
  static const String settings = '/settings/settings';
  static const String accountSettings = '/settings/account_settings';
  static const String notificationSettings = '/settings/notification_settings';
  static const String audioSettings = '/settings/audio_settings';
  static const String privacySettings = '/settings/privacy_settings';
  static const String about = '/settings/about';
}
'@

Write-File (Join-Path $lib "core/router/app_router.dart") @"
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
$importsText

/// Navigation redirect logic placeholder.
String? authRedirect(BuildContext context, GoRouterState state) {
  // TODO: Read auth state from Riverpod and redirect unauthenticated users.
  return null;
}

/// Application GoRouter configuration.
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: SplashScreen.routePath,
    debugLogDiagnostics: true,
    redirect: authRedirect,
    routes: [
$routesText
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(child: Text('Route not found: \${state.uri}')),
    ),
  );
});
"@

Write-File (Join-Path $lib "app.dart") @'
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rhythmquest/core/router/app_router.dart';
import 'package:rhythmquest/core/theme/app_theme.dart';

/// Root application widget.
class RhythmQuestApp extends ConsumerWidget {
  const RhythmQuestApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'RhythmQuest',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      routerConfig: router,
    );
  }
}
'@

Write-File (Join-Path $lib "main.dart") @'
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rhythmquest/app.dart';
import 'package:rhythmquest/di/injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(
    const ProviderScope(
      child: RhythmQuestApp(),
    ),
  );
}
'@

Write-File (Join-Path $root "ARCHITECTURE.md") @'
# RhythmQuest Architecture

## Overview

RhythmQuest is a gamified music learning platform built with **Flutter**, **Clean Architecture**, and a **feature-first** folder structure.

## Tech Stack

| Layer | Technology |
|-------|------------|
| Framework | Flutter (stable) |
| State Management | Riverpod |
| Navigation | GoRouter |
| Dependency Injection | GetIt |
| Network | Dio |
| Functional Utils | fpdart, equatable |

## Project Structure

```
lib/
├── app.dart                 # Root MaterialApp.router
├── main.dart                # Entry point + DI init
├── core/                    # Cross-cutting concerns
│   ├── constants/
│   ├── errors/
│   ├── extensions/
│   ├── network/
│   ├── router/              # GoRouter setup
│   ├── theme/
│   └── utils/
├── di/                      # GetIt + Riverpod bridges
├── features/                # Feature modules (Clean Architecture)
│   ├── splash/
│   ├── onboarding/
│   ├── auth/
│   ├── dashboard/
│   ├── lesson/
│   ├── challenge/
│   ├── progression/
│   ├── achievements/
│   ├── profile/
│   ├── premium/
│   └── settings/
├── services/                # Platform services
│   ├── analytics/
│   ├── audio/
│   ├── notifications/
│   └── subscriptions/
└── shared/                  # Shared widgets & models
```

## Feature Module Structure

Each feature follows Clean Architecture layers:

```
features/<feature>/
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
├── data/
│   ├── datasources/
│   ├── models/
│   └── repositories/
└── presentation/
    ├── controllers/   # Riverpod StateNotifier providers
    ├── screens/       # Screen widgets (placeholder)
    └── widgets/
```

## Navigation Flow

```
Splash
  ├─► Onboarding (first launch)
  │     └─► Welcome → Feature Tour → Permissions → Auth
  ├─► Auth (unauthenticated)
  │     ├─► Login → Dashboard
  │     ├─► Register → Verify Email → Dashboard
  │     └─► Forgot Password → Reset Password → Login
  └─► Dashboard (authenticated)
        ├─► Lessons → Detail → Practice → Complete
        ├─► Challenges → Detail/Play → Result
        ├─► Progression → Level/Skill Tree/Streak
        ├─► Achievements → Detail/Badges
        ├─► Profile → Edit Profile
        ├─► Premium → Checkout → Manage
        └─► Settings → Account/Notifications/Audio/Privacy/About
```

## Package Name

`com.androdevsatyam.rhythmquest`

## Getting Started

```bash
cd rhythmquest
flutter pub get
flutter run
```

## Next Steps

1. Implement repository methods and API integrations
2. Wire auth redirect in `app_router.dart`
3. Register feature dependencies in `di/injection.dart`
4. Add UI implementations per screen
5. Integrate Firebase Analytics, FCM, and IAP SDKs
'@

Write-Host "Infrastructure generated."
