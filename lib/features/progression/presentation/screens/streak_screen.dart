import 'package:flutter/material.dart';

/// Screen Purpose:
/// Display daily practice streak, milestones, and streak freeze options.
///
/// Workflow:
/// Previous screen:
/// Dashboard | Progression Map
///
/// Next screen:
/// Dashboard | Premium Plans
///
/// Actions available:
/// Use streak freeze (premium), Start practice
///
/// Expected API calls:
/// GET /progression/streak
///
/// Analytics events:
/// streak_viewed, streak_freeze_used
class StreakScreen extends StatelessWidget {
  const StreakScreen({super.key});

  static const String routePath = '/progression/streak';
  static const String routeName = 'streak';

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SizedBox.shrink(),
    );
  }
}
