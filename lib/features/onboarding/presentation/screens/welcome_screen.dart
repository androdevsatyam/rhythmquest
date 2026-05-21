import 'package:flutter/material.dart';

/// Screen Purpose:
/// Introduce RhythmQuest value proposition to first-time users.
///
/// Workflow:
/// Previous screen:
/// Splash
///
/// Next screen:
/// Feature Tour
///
/// Actions available:
/// Continue, Skip
///
/// Expected API calls:
/// None
///
/// Analytics events:
/// onboarding_welcome_viewed, onboarding_skip_clicked
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  static const String routePath = '/onboarding/welcome';
  static const String routeName = 'welcome';

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SizedBox.shrink(),
    );
  }
}
