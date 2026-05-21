import 'package:equatable/equatable.dart';

/// User access role used by route guards.
///
/// - [unknown]: Splash has not resolved session yet.
/// - [unauthenticated]: No token; may enter auth/onboarding only.
/// - [guest]: Limited app access without full account.
/// - [authenticated]: Full account, non-premium subscription.
/// - [premium]: Paid entitlements unlocked.
enum UserAccessRole {
  unknown,
  unauthenticated,
  guest,
  authenticated,
  premium,
}

/// Application auth/session snapshot for navigation guards.
class AuthSession extends Equatable {
  const AuthSession({
    this.role = UserAccessRole.unknown,
    this.isOnboardingComplete = false,
    this.hasSelectedInstrument = false,
    this.hasCompletedSkillTest = false,
    this.userId,
  });

  final UserAccessRole role;
  final bool isOnboardingComplete;
  final bool hasSelectedInstrument;
  final bool hasCompletedSkillTest;
  final String? userId;

  bool get isLoggedIn =>
      role == UserAccessRole.authenticated || role == UserAccessRole.premium;

  bool get canEnterApp =>
      role == UserAccessRole.guest ||
      role == UserAccessRole.authenticated ||
      role == UserAccessRole.premium;

  bool get isPremium => role == UserAccessRole.premium;

  AuthSession copyWith({
    UserAccessRole? role,
    bool? isOnboardingComplete,
    bool? hasSelectedInstrument,
    bool? hasCompletedSkillTest,
    String? userId,
  }) {
    return AuthSession(
      role: role ?? this.role,
      isOnboardingComplete:
          isOnboardingComplete ?? this.isOnboardingComplete,
      hasSelectedInstrument:
          hasSelectedInstrument ?? this.hasSelectedInstrument,
      hasCompletedSkillTest:
          hasCompletedSkillTest ?? this.hasCompletedSkillTest,
      userId: userId ?? this.userId,
    );
  }

  @override
  List<Object?> get props => [
        role,
        isOnboardingComplete,
        hasSelectedInstrument,
        hasCompletedSkillTest,
        userId,
      ];
}
