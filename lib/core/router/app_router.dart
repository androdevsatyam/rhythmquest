import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rhythmquest/core/auth/auth_session_provider.dart';
import 'package:rhythmquest/core/router/app_shell_scaffold.dart';
import 'package:rhythmquest/core/router/deep_link_config.dart';
import 'package:rhythmquest/core/router/route_guard.dart';
import 'package:rhythmquest/core/router/route_names.dart';
import 'package:rhythmquest/core/router/route_paths.dart';
import 'package:rhythmquest/features/achievements/presentation/screens/achievement_detail_screen.dart';
import 'package:rhythmquest/features/achievements/presentation/screens/achievements_list_screen.dart';
import 'package:rhythmquest/features/achievements/presentation/screens/badges_screen.dart';
import 'package:rhythmquest/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:rhythmquest/features/auth/presentation/screens/login_screen.dart';
import 'package:rhythmquest/features/auth/presentation/screens/register_screen.dart';
import 'package:rhythmquest/features/auth/presentation/screens/reset_password_screen.dart';
import 'package:rhythmquest/features/auth/presentation/screens/verify_email_screen.dart';
import 'package:rhythmquest/features/challenge/presentation/screens/challenge_detail_screen.dart';
import 'package:rhythmquest/features/challenge/presentation/screens/challenge_hub_screen.dart';
import 'package:rhythmquest/features/challenge/presentation/screens/challenge_play_screen.dart';
import 'package:rhythmquest/features/challenge/presentation/screens/challenge_result_screen.dart';
import 'package:rhythmquest/features/challenge/presentation/screens/daily_challenge_screen.dart';
import 'package:rhythmquest/features/dashboard/presentation/screens/activity_feed_screen.dart';
import 'package:rhythmquest/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:rhythmquest/features/dashboard/presentation/screens/explore_screen.dart';
import 'package:rhythmquest/features/lesson/presentation/screens/lesson_catalog_screen.dart';
import 'package:rhythmquest/features/lesson/presentation/screens/lesson_complete_screen.dart';
import 'package:rhythmquest/features/lesson/presentation/screens/lesson_detail_screen.dart';
import 'package:rhythmquest/features/lesson/presentation/screens/lesson_practice_screen.dart';
import 'package:rhythmquest/features/onboarding/presentation/screens/feature_tour_screen.dart';
import 'package:rhythmquest/features/onboarding/presentation/screens/instrument_selection_screen.dart';
import 'package:rhythmquest/features/onboarding/presentation/screens/permissions_screen.dart';
import 'package:rhythmquest/features/onboarding/presentation/screens/skill_test_screen.dart';
import 'package:rhythmquest/features/onboarding/presentation/screens/welcome_screen.dart';
import 'package:rhythmquest/features/premium/presentation/screens/manage_subscription_screen.dart';
import 'package:rhythmquest/features/premium/presentation/screens/premium_plans_screen.dart';
import 'package:rhythmquest/features/premium/presentation/screens/subscription_checkout_screen.dart';
import 'package:rhythmquest/features/profile/presentation/screens/edit_profile_screen.dart';
import 'package:rhythmquest/features/profile/presentation/screens/profile_screen.dart';
import 'package:rhythmquest/features/progression/presentation/screens/level_detail_screen.dart';
import 'package:rhythmquest/features/progression/presentation/screens/progression_map_screen.dart';
import 'package:rhythmquest/features/progression/presentation/screens/skill_tree_screen.dart';
import 'package:rhythmquest/features/progression/presentation/screens/streak_screen.dart';
import 'package:rhythmquest/features/settings/presentation/screens/about_screen.dart';
import 'package:rhythmquest/features/settings/presentation/screens/account_settings_screen.dart';
import 'package:rhythmquest/features/settings/presentation/screens/audio_settings_screen.dart';
import 'package:rhythmquest/features/settings/presentation/screens/notification_settings_screen.dart';
import 'package:rhythmquest/features/settings/presentation/screens/privacy_settings_screen.dart';
import 'package:rhythmquest/features/settings/presentation/screens/settings_screen.dart';
import 'package:rhythmquest/features/splash/presentation/screens/splash_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

/// Application GoRouter with nested shell, guards, and deep link resolution.
final appRouterProvider = Provider<GoRouter>((ref) {
  final session = ref.watch(authSessionProvider);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: RoutePaths.splash,
    debugLogDiagnostics: true,
    redirect: (context, state) => RouteGuard.redirect(session, state),
    routes: [
      // -----------------------------------------------------------------------
      // Bootstrap
      // -----------------------------------------------------------------------
      GoRoute(
        path: RoutePaths.splash,
        name: RouteNames.splash,
        builder: (context, state) => const SplashScreen(),
      ),

      // -----------------------------------------------------------------------
      // Onboarding funnel (public)
      // -----------------------------------------------------------------------
      GoRoute(
        path: RoutePaths.onboardingWelcome,
        name: RouteNames.onboardingWelcome,
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: RoutePaths.onboardingTour,
        name: RouteNames.onboardingTour,
        builder: (context, state) => const FeatureTourScreen(),
      ),
      GoRoute(
        path: RoutePaths.onboardingPermissions,
        name: RouteNames.onboardingPermissions,
        builder: (context, state) => const PermissionsScreen(),
      ),
      GoRoute(
        path: RoutePaths.onboardingInstrumentSelection,
        name: RouteNames.onboardingInstrumentSelection,
        builder: (context, state) => const InstrumentSelectionScreen(),
      ),
      GoRoute(
        path: RoutePaths.onboardingSkillTest,
        name: RouteNames.onboardingSkillTest,
        builder: (context, state) => const SkillTestScreen(),
      ),

      // -----------------------------------------------------------------------
      // Authentication (public forms; guard redirects if already signed in)
      // -----------------------------------------------------------------------
      GoRoute(
        path: RoutePaths.authLogin,
        name: RouteNames.authLogin,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RoutePaths.authRegister,
        name: RouteNames.authRegister,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: RoutePaths.authForgotPassword,
        name: RouteNames.authForgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: RoutePaths.authResetPassword,
        name: RouteNames.authResetPassword,
        builder: (context, state) => const ResetPasswordScreen(),
      ),
      GoRoute(
        path: RoutePaths.authVerifyEmail,
        name: RouteNames.authVerifyEmail,
        builder: (context, state) => const VerifyEmailScreen(),
      ),

      // -----------------------------------------------------------------------
      // Premium (root navigator — outside bottom tabs)
      // -----------------------------------------------------------------------
      GoRoute(
        path: RoutePaths.premiumPlans,
        name: RouteNames.premiumPlans,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const PremiumPlansScreen(),
      ),
      GoRoute(
        path: RoutePaths.premiumCheckout,
        name: RouteNames.premiumCheckout,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const SubscriptionCheckoutScreen(),
      ),
      GoRoute(
        path: RoutePaths.premiumManage,
        name: RouteNames.premiumManage,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const ManageSubscriptionScreen(),
      ),

      // -----------------------------------------------------------------------
      // Settings (full-screen over shell)
      // -----------------------------------------------------------------------
      GoRoute(
        path: RoutePaths.appSettings,
        name: RouteNames.appSettings,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const SettingsScreen(),
        routes: [
          GoRoute(
            path: 'account',
            name: RouteNames.appAccountSettings,
            builder: (context, state) => const AccountSettingsScreen(),
          ),
          GoRoute(
            path: 'notifications',
            name: RouteNames.appNotificationSettings,
            builder: (context, state) => const NotificationSettingsScreen(),
          ),
          GoRoute(
            path: 'audio',
            name: RouteNames.appAudioSettings,
            builder: (context, state) => const AudioSettingsScreen(),
          ),
          GoRoute(
            path: 'privacy',
            name: RouteNames.appPrivacySettings,
            builder: (context, state) => const PrivacySettingsScreen(),
          ),
          GoRoute(
            path: 'about',
            name: RouteNames.appAbout,
            builder: (context, state) => const AboutScreen(),
          ),
        ],
      ),

      // -----------------------------------------------------------------------
      // Main app — nested bottom navigation (6 branches)
      // -----------------------------------------------------------------------
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShellScaffold(navigationShell: navigationShell);
        },
        branches: [
          // Branch 0: Dashboard / Home
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.appHome,
                name: RouteNames.appHome,
                builder: (context, state) => const DashboardScreen(),
                routes: [
                  GoRoute(
                    path: 'explore',
                    name: RouteNames.appExplore,
                    builder: (context, state) => const ExploreScreen(),
                  ),
                  GoRoute(
                    path: 'activity',
                    name: RouteNames.appActivityFeed,
                    builder: (context, state) => const ActivityFeedScreen(),
                  ),
                ],
              ),
            ],
          ),

          // Branch 1: Lessons
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.appLessons,
                name: RouteNames.appLessons,
                builder: (context, state) => const LessonCatalogScreen(),
                routes: [
                  GoRoute(
                    path: ':lessonId',
                    name: RouteNames.appLessonDetail,
                    builder: (context, state) => const LessonDetailScreen(),
                    routes: [
                      GoRoute(
                        path: 'practice',
                        name: RouteNames.appLessonPractice,
                        parentNavigatorKey: _rootNavigatorKey,
                        builder: (context, state) =>
                            const LessonPracticeScreen(),
                      ),
                      GoRoute(
                        path: 'complete',
                        name: RouteNames.appLessonComplete,
                        parentNavigatorKey: _rootNavigatorKey,
                        builder: (context, state) =>
                            const LessonCompleteScreen(),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),

          // Branch 2: Challenges
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.appChallenges,
                name: RouteNames.appChallenges,
                builder: (context, state) => const ChallengeHubScreen(),
                routes: [
                  GoRoute(
                    path: 'daily',
                    name: RouteNames.appDailyChallenge,
                    builder: (context, state) => const DailyChallengeScreen(),
                  ),
                  GoRoute(
                    path: ':challengeId',
                    name: RouteNames.appChallengeDetail,
                    builder: (context, state) => const ChallengeDetailScreen(),
                    routes: [
                      GoRoute(
                        path: 'play',
                        name: RouteNames.appChallengePlay,
                        parentNavigatorKey: _rootNavigatorKey,
                        builder: (context, state) =>
                            const ChallengePlayScreen(),
                      ),
                      GoRoute(
                        path: 'result',
                        name: RouteNames.appChallengeResult,
                        parentNavigatorKey: _rootNavigatorKey,
                        builder: (context, state) =>
                            const ChallengeResultScreen(),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),

          // Branch 3: Progress tracking
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.appProgress,
                name: RouteNames.appProgress,
                builder: (context, state) => const ProgressionMapScreen(),
                routes: [
                  GoRoute(
                    path: 'levels/:levelId',
                    name: RouteNames.appLevelDetail,
                    builder: (context, state) => const LevelDetailScreen(),
                  ),
                  GoRoute(
                    path: 'skills',
                    name: RouteNames.appSkillTree,
                    builder: (context, state) => const SkillTreeScreen(),
                  ),
                  GoRoute(
                    path: 'streak',
                    name: RouteNames.appStreak,
                    builder: (context, state) => const StreakScreen(),
                  ),
                ],
              ),
            ],
          ),

          // Branch 4: Achievements
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.appAchievements,
                name: RouteNames.appAchievements,
                builder: (context, state) => const AchievementsListScreen(),
                routes: [
                  GoRoute(
                    path: 'badges',
                    name: RouteNames.appBadges,
                    builder: (context, state) => const BadgesScreen(),
                  ),
                  GoRoute(
                    path: ':achievementId',
                    name: RouteNames.appAchievementDetail,
                    builder: (context, state) =>
                        const AchievementDetailScreen(),
                  ),
                ],
              ),
            ],
          ),

          // Branch 5: Profile
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.appProfile,
                name: RouteNames.appProfile,
                builder: (context, state) => const ProfileScreen(),
                routes: [
                  GoRoute(
                    path: 'edit',
                    name: RouteNames.appEditProfile,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const EditProfileScreen(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(child: Text('Route not found: ${state.uri}')),
    ),
  );
});

/// Resolves marketing / email deep links then navigates via [GoRouter].
void navigateFromDeepLink(GoRouter router, Uri uri) {
  final path = DeepLinkConfig.resolveUri(uri);
  if (path != null) {
    router.go(path);
  }
}
