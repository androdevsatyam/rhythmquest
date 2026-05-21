import 'package:rhythmquest/core/router/route_access.dart';
import 'package:rhythmquest/core/router/route_names.dart';
import 'package:rhythmquest/core/router/route_paths.dart';

/// Documentation record for a single navigable destination.
class RouteMeta {
  const RouteMeta({
    required this.path,
    required this.name,
    required this.access,
    required this.purpose,
    required this.howToReach,
    required this.protection,
  });

  final String path;
  final String name;
  final RouteAccessLevel access;
  final String purpose;
  final String howToReach;
  final String protection;
}

/// Why each route exists, how users reach it, and when it is protected.
///
/// Consumed by developers; may power in-app help or QA checklists later.
class RouteCatalog {
  RouteCatalog._();

  static const List<RouteMeta> all = [
    // --- Bootstrap ---
    RouteMeta(
      path: RoutePaths.splash,
      name: RouteNames.splash,
      access: RouteAccessLevel.public,
      purpose: 'Cold start: load config, restore tokens, decide next funnel step.',
      howToReach: 'App launch, deep link root `rhythmquest://` or `/`.',
      protection:
          'Public. Never cache sensitive data on this route. Redirects away automatically.',
    ),

    // --- Onboarding ---
    RouteMeta(
      path: RoutePaths.onboardingWelcome,
      name: RouteNames.onboardingWelcome,
      access: RouteAccessLevel.public,
      purpose: 'Introduce RhythmQuest value before account creation.',
      howToReach: 'First launch after splash when `isOnboardingComplete` is false.',
      protection: 'Public. Skip sends user to instrument selection or auth.',
    ),
    RouteMeta(
      path: RoutePaths.onboardingTour,
      name: RouteNames.onboardingTour,
      access: RouteAccessLevel.public,
      purpose: 'Explain lessons, challenges, and progression loops.',
      howToReach: 'Continue from Welcome.',
      protection: 'Public.',
    ),
    RouteMeta(
      path: RoutePaths.onboardingPermissions,
      name: RouteNames.onboardingPermissions,
      access: RouteAccessLevel.public,
      purpose: 'Request mic/notifications required for audio challenges.',
      howToReach: 'After feature tour.',
      protection: 'Public. Deny mic still allows continuing with limited features.',
    ),
    RouteMeta(
      path: RoutePaths.onboardingInstrumentSelection,
      name: RouteNames.onboardingInstrumentSelection,
      access: RouteAccessLevel.public,
      purpose: 'Capture primary instrument to personalize lessons and skill test.',
      howToReach: 'After permissions; required before skill test.',
      protection:
          'Public during onboarding. Re-entry blocked once `hasSelectedInstrument` unless from profile settings (future).',
    ),
    RouteMeta(
      path: RoutePaths.onboardingSkillTest,
      name: RouteNames.onboardingSkillTest,
      access: RouteAccessLevel.public,
      purpose: 'Baseline pitch/rhythm assessment to set initial difficulty.',
      howToReach: 'After instrument selection.',
      protection:
          'Public during onboarding. Results stored locally then synced after auth.',
    ),

    // --- Auth ---
    RouteMeta(
      path: RoutePaths.authLogin,
      name: RouteNames.authLogin,
      access: RouteAccessLevel.public,
      purpose: 'Email/password sign-in for returning users.',
      howToReach: 'After skill test, from splash, or session expiry.',
      protection:
          'Public form. Authenticated/premium users redirected to `/app/home`. Guest login sets `guest` role.',
    ),
    RouteMeta(
      path: RoutePaths.authRegister,
      name: RouteNames.authRegister,
      access: RouteAccessLevel.public,
      purpose: 'Create account and persist onboarding + skill test results.',
      howToReach: 'CTA from login or onboarding end.',
      protection: 'Public. Logged-in users redirected to app shell.',
    ),
    RouteMeta(
      path: RoutePaths.authForgotPassword,
      name: RouteNames.authForgotPassword,
      access: RouteAccessLevel.public,
      purpose: 'Trigger password reset email.',
      howToReach: 'Link from login.',
      protection: 'Public.',
    ),
    RouteMeta(
      path: RoutePaths.authResetPassword,
      name: RouteNames.authResetPassword,
      access: RouteAccessLevel.public,
      purpose: 'Set new password from email deep link token.',
      howToReach: 'Deep link `rhythmquest://auth/reset-password?token=`.',
      protection: 'Public but requires valid token query param.',
    ),
    RouteMeta(
      path: RoutePaths.authVerifyEmail,
      name: RouteNames.authVerifyEmail,
      access: RouteAccessLevel.authenticated,
      purpose: 'Confirm email before full feature access.',
      howToReach: 'After register.',
      protection: 'Authenticated only. Guests must register first.',
    ),

    // --- App shell: Dashboard ---
    RouteMeta(
      path: RoutePaths.appHome,
      name: RouteNames.appHome,
      access: RouteAccessLevel.appShell,
      purpose: 'Primary hub: streak, daily challenge, recommended lessons.',
      howToReach: 'Default after login/guest; bottom tab Home.',
      protection:
          'Guest, authenticated, premium. Unauthenticated → login. Incomplete onboarding → resume funnel.',
    ),

    // --- Lessons ---
    RouteMeta(
      path: RoutePaths.appLessons,
      name: RouteNames.appLessons,
      access: RouteAccessLevel.appShell,
      purpose: 'Browse lesson library filtered by instrument/skill.',
      howToReach: 'Bottom tab Lessons or dashboard CTA.',
      protection: 'Guests see limited catalog; premium lessons show upsell.',
    ),
    RouteMeta(
      path: RoutePaths.appLessonDetail,
      name: RouteNames.appLessonDetail,
      access: RouteAccessLevel.guestAllowed,
      purpose: 'Lesson overview and start CTA.',
      howToReach: 'Tap lesson card in catalog.',
      protection: 'Guest can view; premium-only lessons redirect to `/premium/plans`.',
    ),
    RouteMeta(
      path: RoutePaths.appLessonPractice,
      name: RouteNames.appLessonPractice,
      access: RouteAccessLevel.guestAllowed,
      purpose: 'Audio practice session with scoring.',
      howToReach: 'Start from lesson detail.',
      protection:
          'Mic permission required. Guests: daily practice cap (guard in controller).',
    ),

    // --- Challenges ---
    RouteMeta(
      path: RoutePaths.appChallenges,
      name: RouteNames.appChallenges,
      access: RouteAccessLevel.appShell,
      purpose: 'List competitive/timed audio challenges.',
      howToReach: 'Bottom tab Challenges.',
      protection: 'Guest can play free tier; premium challenges need subscription.',
    ),
    RouteMeta(
      path: RoutePaths.appDailyChallenge,
      name: RouteNames.appDailyChallenge,
      access: RouteAccessLevel.guestAllowed,
      purpose: 'Single daily challenge with bonus XP.',
      howToReach: 'Dashboard banner or challenges hub.',
      protection: 'One play per day per account/guest device id.',
    ),

    // --- Progress ---
    RouteMeta(
      path: RoutePaths.appProgress,
      name: RouteNames.appProgress,
      access: RouteAccessLevel.appShell,
      purpose: 'Skill map, levels, and streak summary.',
      howToReach: 'Bottom tab Progress.',
      protection: 'Guest progress local-only until register.',
    ),

    // --- Achievements ---
    RouteMeta(
      path: RoutePaths.appAchievements,
      name: RouteNames.appAchievements,
      access: RouteAccessLevel.appShell,
      purpose: 'Trophies, badges, and milestone progress.',
      howToReach: 'Bottom tab Achievements or profile shortcut.',
      protection: 'Guest sees locked social-share achievements.',
    ),

    // --- Profile & settings ---
    RouteMeta(
      path: RoutePaths.appProfile,
      name: RouteNames.appProfile,
      access: RouteAccessLevel.appShell,
      purpose: 'User stats, instrument, premium badge.',
      howToReach: 'Bottom tab Profile.',
      protection: 'Guest profile prompts upgrade to register.',
    ),
    RouteMeta(
      path: RoutePaths.appSettings,
      name: RouteNames.appSettings,
      access: RouteAccessLevel.authenticated,
      purpose: 'Settings hub.',
      howToReach: 'Gear icon on profile.',
      protection: 'Guests redirected to login for account-linked settings.',
    ),

    // --- Premium ---
    RouteMeta(
      path: RoutePaths.premiumPlans,
      name: RouteNames.premiumPlans,
      access: RouteAccessLevel.premiumUpsell,
      purpose: 'Compare tiers and start purchase.',
      howToReach: 'Upsell banners, locked content, profile upgrade.',
      protection:
          'Guests may view plans but checkout requires login. Premium users redirect to manage.',
    ),
    RouteMeta(
      path: RoutePaths.premiumCheckout,
      name: RouteNames.premiumCheckout,
      access: RouteAccessLevel.authenticated,
      purpose: 'Complete IAP subscription.',
      howToReach: 'Select plan on premium plans.',
      protection: 'Authenticated only. Already premium → `/premium/manage`.',
    ),
    RouteMeta(
      path: RoutePaths.premiumManage,
      name: RouteNames.premiumManage,
      access: RouteAccessLevel.premium,
      purpose: 'View renewal, cancel, restore purchases.',
      howToReach: 'Profile subscription row (premium only).',
      protection: 'Premium role only; others → `/premium/plans`.',
    ),
  ];
}
