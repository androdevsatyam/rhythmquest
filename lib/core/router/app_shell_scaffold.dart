import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rhythmquest/core/router/route_paths.dart';

/// Placeholder shell for nested bottom navigation (6 branches).
///
/// Branch index mapping:
/// 0 Home | 1 Lessons | 2 Challenges | 3 Progress | 4 Achievements | 5 Profile
///
/// No UI styling yet — only wires [StatefulNavigationShell] indices to routes.
class AppShellScaffold extends StatelessWidget {
  const AppShellScaffold({
    super.key,
    required this.navigationShell,
  });

  final StatefulNavigationShell navigationShell;

  void _goBranch(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: _goBranch,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.music_note_outlined),
            selectedIcon: Icon(Icons.music_note),
            label: 'Lessons',
          ),
          NavigationDestination(
            icon: Icon(Icons.emoji_events_outlined),
            selectedIcon: Icon(Icons.emoji_events),
            label: 'Challenges',
          ),
          NavigationDestination(
            icon: Icon(Icons.trending_up_outlined),
            selectedIcon: Icon(Icons.trending_up),
            label: 'Progress',
          ),
          NavigationDestination(
            icon: Icon(Icons.military_tech_outlined),
            selectedIcon: Icon(Icons.military_tech),
            label: 'Achievements',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

/// Maps branch index to default route for deep-link recovery.
class AppShellBranch {
  AppShellBranch._();

  static const List<String> defaultPaths = [
    RoutePaths.appHome,
    RoutePaths.appLessons,
    RoutePaths.appChallenges,
    RoutePaths.appProgress,
    RoutePaths.appAchievements,
    RoutePaths.appProfile,
  ];
}
