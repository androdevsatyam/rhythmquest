import 'package:flutter/material.dart';

/// Screen Purpose:
/// Show achievement criteria, progress, rarity, and unlock date.
///
/// Workflow:
/// Previous screen:
/// Achievements List | Activity Feed
///
/// Next screen:
/// Achievements List | Related Challenge
///
/// Actions available:
/// Share achievement
///
/// Expected API calls:
/// GET /achievements/{id}
///
/// Analytics events:
/// achievement_detail_viewed, achievement_shared
class AchievementDetailScreen extends StatelessWidget {
  const AchievementDetailScreen({super.key});

  static const String routePath = '/achievements/achievement_detail';
  static const String routeName = 'achievement_detail';

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SizedBox.shrink(),
    );
  }
}
