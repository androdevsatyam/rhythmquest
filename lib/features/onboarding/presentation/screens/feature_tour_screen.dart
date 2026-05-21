import 'package:flutter/material.dart';

/// Screen Purpose:
/// Highlight core features: lessons, challenges, progression, and achievements.
///
/// Workflow:
/// Previous screen:
/// Welcome
///
/// Next screen:
/// Permissions
///
/// Actions available:
/// Next slide, Skip
///
/// Expected API calls:
/// None
///
/// Analytics events:
/// onboarding_tour_viewed, onboarding_tour_completed
class FeatureTourScreen extends StatelessWidget {
  const FeatureTourScreen({super.key});

  static const String routePath = '/onboarding/feature_tour';
  static const String routeName = 'feature_tour';

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SizedBox.shrink(),
    );
  }
}
