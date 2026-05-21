import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rhythmquest/core/auth/auth_session.dart';

/// Holds current session for route guards and splash routing.
///
/// TODO: Hydrate from secure storage + API on app start.
final authSessionProvider =
    StateProvider<AuthSession>((ref) => const AuthSession());

/// Convenience: update role only.
void setUserRole(WidgetRef ref, UserAccessRole role) {
  ref.read(authSessionProvider.notifier).update(
        (s) => s.copyWith(role: role),
      );
}
