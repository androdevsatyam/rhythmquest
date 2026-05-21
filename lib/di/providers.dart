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
