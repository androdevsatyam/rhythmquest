import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Controller state for lesson feature.
class LessonState {
  const LessonState();

  // TODO: Add state fields.
}

/// Riverpod controller placeholder for lesson feature.
class LessonNotifier extends StateNotifier<LessonState> {
  LessonNotifier() : super(const LessonState());

  // TODO: Implement business logic methods.
}

/// Provider for lesson feature presentation layer.
final lessonProvider = StateNotifierProvider<LessonNotifier, LessonState>(
  (ref) => LessonNotifier(),
);
