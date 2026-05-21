import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Controller state for dashboard feature.
class DashboardState {
  const DashboardState();

  // TODO: Add state fields.
}

/// Riverpod controller placeholder for dashboard feature.
class DashboardNotifier extends StateNotifier<DashboardState> {
  DashboardNotifier() : super(const DashboardState());

  // TODO: Implement business logic methods.
}

/// Provider for dashboard feature presentation layer.
final dashboardProvider = StateNotifierProvider<DashboardNotifier, DashboardState>(
  (ref) => DashboardNotifier(),
);
