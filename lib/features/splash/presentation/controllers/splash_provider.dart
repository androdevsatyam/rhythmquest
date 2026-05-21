import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Controller state for splash feature.
class SplashState {
  const SplashState();

  // TODO: Add state fields.
}

/// Riverpod controller placeholder for splash feature.
class SplashNotifier extends StateNotifier<SplashState> {
  SplashNotifier() : super(const SplashState());

  // TODO: Implement business logic methods.
}

/// Provider for splash feature presentation layer.
final splashProvider = StateNotifierProvider<SplashNotifier, SplashState>(
  (ref) => SplashNotifier(),
);
