import 'package:rhythmquest/core/router/route_paths.dart';

/// Deep link and universal link configuration for RhythmQuest.
///
/// ## Schemes
/// - Custom app: `rhythmquest://`
/// - Universal links: `https://rhythmquest.app/` (configure on server + OS)
///
/// ## Android
/// Add to `AndroidManifest.xml` intent-filters (see NAVIGATION_WORKFLOW.md).
///
/// ## iOS
/// Add associated domains + URL types in `Info.plist`.
class DeepLinkConfig {
  DeepLinkConfig._();

  static const String customScheme = 'rhythmquest';
  static const String universalHost = 'rhythmquest.app';
  static const String universalBase = 'https://rhythmquest.app';

  /// Maps incoming URI paths to app route paths.
  ///
  /// Keys are path segments after host (no leading slash required in key).
  static const Map<String, String> pathAliases = {
    '': RoutePaths.splash,
    'splash': RoutePaths.splash,
    'onboarding/welcome': RoutePaths.onboardingWelcome,
    'onboarding/tour': RoutePaths.onboardingTour,
    'onboarding/permissions': RoutePaths.onboardingPermissions,
    'onboarding/instrument-selection':
        RoutePaths.onboardingInstrumentSelection,
    'onboarding/skill-test': RoutePaths.onboardingSkillTest,
    'auth/login': RoutePaths.authLogin,
    'auth/register': RoutePaths.authRegister,
    'auth/forgot-password': RoutePaths.authForgotPassword,
    'auth/reset-password': RoutePaths.authResetPassword,
    'auth/verify-email': RoutePaths.authVerifyEmail,
    'app/home': RoutePaths.appHome,
    'lessons': RoutePaths.appLessons,
    'challenges': RoutePaths.appChallenges,
    'progress': RoutePaths.appProgress,
    'achievements': RoutePaths.appAchievements,
    'profile': RoutePaths.appProfile,
    'settings': RoutePaths.appSettings,
    'premium/plans': RoutePaths.premiumPlans,
    'premium/checkout': RoutePaths.premiumCheckout,
    'premium/manage': RoutePaths.premiumManage,
  };

  /// Resolves a deep link URI to an in-app [RoutePaths] location.
  ///
  /// Supports:
  /// - `rhythmquest://auth/login`
  /// - `https://rhythmquest.app/lessons/abc123`
  static String? resolveUri(Uri uri) {
    String rawPath;
    if (uri.scheme == customScheme) {
      // rhythmquest://auth/login → host=auth, path=/login
      if (uri.host.isNotEmpty) {
        final p = uri.path.replaceFirst('/', '');
        rawPath = p.isEmpty ? uri.host : '${uri.host}/$p';
      } else {
        rawPath = uri.path.replaceFirst('/', '');
      }
    } else if (uri.host == universalHost ||
        uri.host == 'www.$universalHost') {
      rawPath = uri.path.replaceFirst('/', '');
    } else {
      return null;
    }

    if (rawPath.isEmpty) return RoutePaths.splash;

    // Direct alias hit
    if (pathAliases.containsKey(rawPath)) {
      return pathAliases[rawPath];
    }

    // Parametric patterns
    final segments = rawPath.split('/');
    if (segments.length >= 2 && segments[0] == 'lessons') {
      final id = segments[1];
      if (segments.length == 2) return RoutePaths.lessonDetail(id);
      if (segments[2] == 'practice') {
        return RoutePaths.lessonPractice(id);
      }
      if (segments[2] == 'complete') {
        return '/app/lessons/$id/complete';
      }
    }

    if (segments.length >= 2 && segments[0] == 'challenges') {
      final id = segments[1];
      if (segments.length == 2) return RoutePaths.challengeDetail(id);
      if (segments[2] == 'play') return '/app/challenges/$id/play';
      if (segments[2] == 'result') return '/app/challenges/$id/result';
    }

    if (segments.length == 2 && segments[0] == 'achievements') {
      return RoutePaths.achievementDetail(segments[1]);
    }

    return null;
  }

  /// Example URIs for QA and marketing.
  static const List<String> examples = [
    'rhythmquest://onboarding/welcome',
    'rhythmquest://auth/login',
    'rhythmquest://app/home',
    'rhythmquest://lessons/lesson-uuid-1',
    'rhythmquest://challenges/daily',
    'rhythmquest://premium/plans',
    'https://rhythmquest.app/auth/reset-password?token=XYZ',
    'https://rhythmquest.app/lessons/lesson-uuid-1/practice',
  ];
}
