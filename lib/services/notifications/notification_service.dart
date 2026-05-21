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
