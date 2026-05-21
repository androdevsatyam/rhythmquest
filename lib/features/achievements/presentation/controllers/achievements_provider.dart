import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Controller state for achievements feature.
class AchievementsState {
  const AchievementsState();

  // TODO: Add state fields.
}

/// Riverpod controller placeholder for achievements feature.
class AchievementsNotifier extends StateNotifier<AchievementsState> {
  AchievementsNotifier() : super(const AchievementsState());

  // TODO: Implement business logic methods.
}

/// Provider for achievements feature presentation layer.
final achievementsProvider = StateNotifierProvider<AchievementsNotifier, AchievementsState>(
  (ref) => AchievementsNotifier(),
);
