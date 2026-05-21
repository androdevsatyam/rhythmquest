import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Controller state for auth feature.
class AuthState {
  const AuthState();

  // TODO: Add state fields.
}

/// Riverpod controller placeholder for auth feature.
class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState());

  // TODO: Implement business logic methods.
}

/// Provider for auth feature presentation layer.
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => AuthNotifier(),
);
