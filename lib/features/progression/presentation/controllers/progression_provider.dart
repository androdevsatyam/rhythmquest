import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Controller state for progression feature.
class ProgressionState {
  const ProgressionState();

  // TODO: Add state fields.
}

/// Riverpod controller placeholder for progression feature.
class ProgressionNotifier extends StateNotifier<ProgressionState> {
  ProgressionNotifier() : super(const ProgressionState());

  // TODO: Implement business logic methods.
}

/// Provider for progression feature presentation layer.
final progressionProvider = StateNotifierProvider<ProgressionNotifier, ProgressionState>(
  (ref) => ProgressionNotifier(),
);
