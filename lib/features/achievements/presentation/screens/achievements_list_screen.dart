import 'package:flutter/material.dart';

/// Screen Purpose:
/// List all earned and locked achievements with progress indicators.
///
/// Workflow:
/// Previous screen:
/// Dashboard | Profile | Challenge Result
///
/// Next screen:
/// Achievement Detail | Badges
///
/// Actions available:
/// Filter, Open achievement
///
/// Expected API calls:
/// GET /achievements
///
/// Analytics events:
/// achievements_list_viewed
class AchievementsListScreen extends StatelessWidget {
  const AchievementsListScreen({super.key});

  static const String routePath = '/achievements/achievements_list';
  static const String routeName = 'achievements_list';

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SizedBox.shrink(),
    );
  }
}
