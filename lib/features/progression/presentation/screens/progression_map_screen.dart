import 'package:flutter/material.dart';

/// Screen Purpose:
/// Visual skill map showing unlocked levels and learning path.
///
/// Workflow:
/// Previous screen:
/// Dashboard
///
/// Next screen:
/// Level Detail | Skill Tree | Streak
///
/// Actions available:
/// Open level node, View streak
///
/// Expected API calls:
/// GET /progression
///
/// Analytics events:
/// progression_map_viewed
class ProgressionMapScreen extends StatelessWidget {
  const ProgressionMapScreen({super.key});

  static const String routePath = '/progression/progression_map';
  static const String routeName = 'progression_map';

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SizedBox.shrink(),
    );
  }
}
