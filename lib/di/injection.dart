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
