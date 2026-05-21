import 'package:flutter/material.dart';

/// Screen Purpose:
/// Set a new password using reset token from deep link.
///
/// Workflow:
/// Previous screen:
/// Email deep link
///
/// Next screen:
/// Login
///
/// Actions available:
/// Reset password
///
/// Expected API calls:
/// POST /auth/reset-password
///
/// Analytics events:
/// reset_password_submitted, reset_password_success
class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  static const String routePath = '/auth/reset_password';
  static const String routeName = 'reset_password';

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SizedBox.shrink(),
    );
  }
}
