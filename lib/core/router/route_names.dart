/// GoRouter route **names** (camelCase). Use with `context.goNamed()`.
///
/// ## Naming convention
/// - Format: `{area}{Feature}{Screen}` in lowerCamelCase.
/// - Prefix by flow: `onboarding*`, `auth*`, `app*`, `premium*`.
/// - Parametric routes share base name + navigate with `pathParameters`.
class RouteNames {
  RouteNames._();

  // Bootstrap
  static const String splash = 'splash';

  // Onboarding
  static const String onboardingWelcome = 'onboardingWelcome';
  static const String onboardingTour = 'onboardingTour';
  static const String onboardingPermissions = 'onboardingPermissions';
  static const String onboardingInstrumentSelection =
      'onboardingInstrumentSelection';
  static const String onboardingSkillTest = 'onboardingSkillTest';

  // Auth
  static const String authLogin = 'authLogin';
  static const String authRegister = 'authRegister';
  static const String authForgotPassword = 'authForgotPassword';
  static const String authResetPassword = 'authResetPassword';
  static const String authVerifyEmail = 'authVerifyEmail';

  // App shell branches
  static const String appHome = 'appHome';
  static const String appExplore = 'appExplore';
  static const String appActivityFeed = 'appActivityFeed';

  static const String appLessons = 'appLessons';
  static const String appLessonDetail = 'appLessonDetail';
  static const String appLessonPractice = 'appLessonPractice';
  static const String appLessonComplete = 'appLessonComplete';

  static const String appChallenges = 'appChallenges';
  static const String appDailyChallenge = 'appDailyChallenge';
  static const String appChallengeDetail = 'appChallengeDetail';
  static const String appChallengePlay = 'appChallengePlay';
  static const String appChallengeResult = 'appChallengeResult';

  static const String appProgress = 'appProgress';
  static const String appLevelDetail = 'appLevelDetail';
  static const String appSkillTree = 'appSkillTree';
  static const String appStreak = 'appStreak';

  static const String appAchievements = 'appAchievements';
  static const String appAchievementDetail = 'appAchievementDetail';
  static const String appBadges = 'appBadges';

  static const String appProfile = 'appProfile';
  static const String appEditProfile = 'appEditProfile';

  static const String appSettings = 'appSettings';
  static const String appAccountSettings = 'appAccountSettings';
  static const String appNotificationSettings = 'appNotificationSettings';
  static const String appAudioSettings = 'appAudioSettings';
  static const String appPrivacySettings = 'appPrivacySettings';
  static const String appAbout = 'appAbout';

  // Premium (outside shell)
  static const String premiumPlans = 'premiumPlans';
  static const String premiumCheckout = 'premiumCheckout';
  static const String premiumManage = 'premiumManage';
}
