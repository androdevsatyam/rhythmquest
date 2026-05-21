import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Controller state for challenge feature.
class ChallengeState {
  const ChallengeState();

  // TODO: Add state fields.
}

/// Riverpod controller placeholder for challenge feature.
class ChallengeNotifier extends StateNotifier<ChallengeState> {
  ChallengeNotifier() : super(const ChallengeState());

  // TODO: Implement business logic methods.
}

/// Provider for challenge feature presentation layer.
final challengeProvider = StateNotifierProvider<ChallengeNotifier, ChallengeState>(
  (ref) => ChallengeNotifier(),
);
