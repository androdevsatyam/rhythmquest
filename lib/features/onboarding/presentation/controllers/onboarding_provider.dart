import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Controller state for onboarding feature.
class OnboardingState {
  const OnboardingState();

  // TODO: Add state fields.
}

/// Riverpod controller placeholder for onboarding feature.
class OnboardingNotifier extends StateNotifier<OnboardingState> {
  OnboardingNotifier() : super(const OnboardingState());

  // TODO: Implement business logic methods.
}

/// Provider for onboarding feature presentation layer.
final onboardingProvider = StateNotifierProvider<OnboardingNotifier, OnboardingState>(
  (ref) => OnboardingNotifier(),
);
