/// REST API endpoint paths.
class ApiEndpoints {
  ApiEndpoints._();

  // Auth
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String refreshToken = '/auth/refresh';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';
  static const String verifyEmail = '/auth/verify-email';
  static const String guestLogin = '/auth/guest';

  // User
  static const String profile = '/users/me';
  static const String updateProfile = '/users/me';

  // Lessons
  static const String lessons = '/lessons';
  static String lessonDetail(String id) => '/lessons/$id';
  static String lessonProgress(String id) => '/lessons/$id/progress';

  // Challenges
  static const String challenges = '/challenges';
  static const String dailyChallenge = '/challenges/daily';
  static String challengeDetail(String id) => '/challenges/$id';
  static String challengeSubmit(String id) => '/challenges/$id/submit';

  // Progression
  static const String progression = '/progression';
  static const String skillTree = '/progression/skills';
  static const String streak = '/progression/streak';

  // Achievements
  static const String achievements = '/achievements';
  static String achievementDetail(String id) => '/achievements/$id';

  // Premium
  static const String subscriptionPlans = '/subscriptions/plans';
  static const String subscribe = '/subscriptions/subscribe';
  static const String manageSubscription = '/subscriptions/manage';

  // Settings
  static const String settings = '/users/me/settings';
}
