import 'package:flutter/material.dart';
import 'package:rhythmquest/core/router/route_names.dart';
import 'package:rhythmquest/core/router/route_paths.dart';

/// Screen Purpose:
/// Run a short baseline audio skill test to set initial difficulty and XP curve.
///
/// Workflow:
/// Previous screen:
/// Instrument Selection
///
/// Next screen:
/// Authentication (Login / Register)
///
/// Actions available:
/// Start test, Record sample, Skip (assign default tier), Submit
///
/// Expected API calls:
/// POST /users/onboarding/skill-test | local scoring until auth
///
/// Analytics events:
/// skill_test_started, skill_test_completed, skill_test_skipped
///
/// Route exists because:
/// - Gamified progression needs a starting skill tier before dashboard recommendations.
/// How users reach it:
/// - After instrument selection in onboarding funnel.
/// When protected:
/// - Public during onboarding; requires instrument selected first (guard redirect).
class SkillTestScreen extends StatelessWidget {
  const SkillTestScreen({super.key});

  static const String routePath = RoutePaths.onboardingSkillTest;
  static const String routeName = RouteNames.onboardingSkillTest;

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SizedBox.shrink(),
    );
  }
}
