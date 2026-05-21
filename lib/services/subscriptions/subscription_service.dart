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
