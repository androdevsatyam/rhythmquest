import 'package:flutter/material.dart';
import 'package:rhythmquest/core/router/route_names.dart';
import 'package:rhythmquest/core/router/route_paths.dart';

/// Screen Purpose:
/// Let new users pick their primary instrument so lessons and the skill test are personalized.
///
/// Workflow:
/// Previous screen:
/// Onboarding Permissions
///
/// Next screen:
/// Skill Test
///
/// Actions available:
/// Select instrument, Preview sound, Continue
///
/// Expected API calls:
/// POST /users/onboarding/instrument (after auth) | local cache before auth
///
/// Analytics events:
/// instrument_selection_viewed, instrument_selected
///
/// Route exists because:
/// - Personalization requires instrument context before skill assessment.
/// How users reach it:
/// - Sequential onboarding after permissions.
/// When protected:
/// - Public during first-run; redirect away if `hasSelectedInstrument` is true.
class InstrumentSelectionScreen extends StatelessWidget {
  const InstrumentSelectionScreen({super.key});

  static const String routePath = RoutePaths.onboardingInstrumentSelection;
  static const String routeName = RouteNames.onboardingInstrumentSelection;

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SizedBox.shrink(),
    );
  }
}
