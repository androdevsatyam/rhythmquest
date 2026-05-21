import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Controller state for profile feature.
class ProfileState {
  const ProfileState();

  // TODO: Add state fields.
}

/// Riverpod controller placeholder for profile feature.
class ProfileNotifier extends StateNotifier<ProfileState> {
  ProfileNotifier() : super(const ProfileState());

  // TODO: Implement business logic methods.
}

/// Provider for profile feature presentation layer.
final profileProvider = StateNotifierProvider<ProfileNotifier, ProfileState>(
  (ref) => ProfileNotifier(),
);
