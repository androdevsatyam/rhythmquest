import 'package:flutter/material.dart';

/// Screen Purpose:
/// Display app version, licenses, terms of service, and support links.
///
/// Workflow:
/// Previous screen:
/// Settings
///
/// Next screen:
/// Settings
///
/// Actions available:
/// Open terms, Open privacy policy, Contact support
///
/// Expected API calls:
/// None
///
/// Analytics events:
/// about_viewed, support_link_clicked
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const String routePath = '/settings/about';
  static const String routeName = 'about';

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SizedBox.shrink(),
    );
  }
}
