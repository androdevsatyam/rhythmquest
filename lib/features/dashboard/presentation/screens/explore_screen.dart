import 'package:flutter/material.dart';

/// Screen Purpose:
/// Discover new lessons, genres, and challenge categories.
///
/// Workflow:
/// Previous screen:
/// Dashboard
///
/// Next screen:
/// Lesson Detail | Challenge Detail
///
/// Actions available:
/// Filter, Search, Open item
///
/// Expected API calls:
/// GET /lessons, GET /challenges?category=
///
/// Analytics events:
/// explore_viewed, explore_item_opened, explore_search
class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  static const String routePath = '/dashboard/explore';
  static const String routeName = 'explore';

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SizedBox.shrink(),
    );
  }
}
