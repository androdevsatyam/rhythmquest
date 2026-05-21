/// Canonical URI **paths** (kebab-case segments).
///
/// ## Path convention
/// - `/` — bootstrap only
/// - `/onboarding/*` — first-run funnel (public)
/// - `/auth/*` — credentials (public forms; redirect if already logged in)
/// - `/app/*` — main shell (guest + authenticated + premium)
/// - `/premium/*` — monetization (guarded)
class RoutePaths {
  RoutePaths._();

  // ---------------------------------------------------------------------------
  // Bootstrap
  // ---------------------------------------------------------------------------

  /// App entry; resolves session and forwards into funnel or `/app`.
  static const String splash = '/';

  // ---------------------------------------------------------------------------
  // Onboarding funnel (public until complete)
  // ---------------------------------------------------------------------------

  static const String onboardingWelcome = '/onboarding/welcome';
  static const String onboardingTour = '/onboarding/tour';
  static const String onboardingPermissions = '/onboarding/permissions';
  static const String onboardingInstrumentSelection =
      '/onboarding/instrument-selection';
  static const String onboardingSkillTest = '/onboarding/skill-test';

  /// All onboarding paths in flow order.
  static const List<String> onboardingFlow = [
    onboardingWelcome,
    onboardingTour,
    onboardingPermissions,
    onboardingInstrumentSelection,
    onboardingSkillTest,
  ];

  // ---------------------------------------------------------------------------
  // Authentication (public forms)
  // ---------------------------------------------------------------------------

  static const String authLogin = '/auth/login';
  static const String authRegister = '/auth/register';
  static const String authForgotPassword = '/auth/forgot-password';
  static const String authResetPassword = '/auth/reset-password';
  static const String authVerifyEmail = '/auth/verify-email';

  static const List<String> authPaths = [
    authLogin,
    authRegister,
    authForgotPassword,
    authResetPassword,
    authVerifyEmail,
  ];

  // ---------------------------------------------------------------------------
  // Main app shell (nested navigation root)
  // ---------------------------------------------------------------------------

  static const String appRoot = '/app';
  static const String appHome = '/app/home';
  static const String appExplore = '/app/home/explore';
  static const String appActivityFeed = '/app/home/activity';

  // Lessons branch
  static const String appLessons = '/app/lessons';
  static const String appLessonDetail = '/app/lessons/:lessonId';
  static const String appLessonPractice =
      '/app/lessons/:lessonId/practice';
  static const String appLessonComplete =
      '/app/lessons/:lessonId/complete';

  // Challenges branch
  static const String appChallenges = '/app/challenges';
  static const String appDailyChallenge = '/app/challenges/daily';
  static const String appChallengeDetail = '/app/challenges/:challengeId';
  static const String appChallengePlay =
      '/app/challenges/:challengeId/play';
  static const String appChallengeResult =
      '/app/challenges/:challengeId/result';

  // Progress branch
  static const String appProgress = '/app/progress';
  static const String appLevelDetail = '/app/progress/levels/:levelId';
  static const String appSkillTree = '/app/progress/skills';
  static const String appStreak = '/app/progress/streak';

  // Achievements branch
  static const String appAchievements = '/app/achievements';
  static const String appAchievementDetail =
      '/app/achievements/:achievementId';
  static const String appBadges = '/app/achievements/badges';

  // Profile branch
  static const String appProfile = '/app/profile';
  static const String appEditProfile = '/app/profile/edit';

  // Settings (full-screen over shell; still under /app)
  static const String appSettings = '/app/settings';
  static const String appAccountSettings = '/app/settings/account';
  static const String appNotificationSettings =
      '/app/settings/notifications';
  static const String appAudioSettings = '/app/settings/audio';
  static const String appPrivacySettings = '/app/settings/privacy';
  static const String appAbout = '/app/settings/about';

  static const List<String> appShellPrefixes = [
    appRoot,
    appHome,
    appLessons,
    appChallenges,
    appProgress,
    appAchievements,
    appProfile,
    appSettings,
  ];

  // ---------------------------------------------------------------------------
  // Premium (outside bottom shell)
  // ---------------------------------------------------------------------------

  static const String premiumPlans = '/premium/plans';
  static const String premiumCheckout = '/premium/checkout';
  static const String premiumManage = '/premium/manage';

  static const List<String> premiumPaths = [
    premiumPlans,
    premiumCheckout,
    premiumManage,
  ];

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  static String lessonDetail(String lessonId) =>
      '/app/lessons/$lessonId';

  static String lessonPractice(String lessonId) =>
      '/app/lessons/$lessonId/practice';

  static String challengeDetail(String challengeId) =>
      '/app/challenges/$challengeId';

  static String achievementDetail(String achievementId) =>
      '/app/achievements/$achievementId';

  static bool isOnboardingPath(String location) =>
      location.startsWith('/onboarding');

  static bool isAuthPath(String location) =>
      location.startsWith('/auth');

  static bool isAppPath(String location) =>
      location.startsWith('/app');

  static bool isPremiumPath(String location) =>
      location.startsWith('/premium');
}
