import 'package:flutter/material.dart';

/// Screen Purpose:
/// Initiate password reset flow via email.
///
/// Workflow:
/// Previous screen:
/// Login
///
/// Next screen:
/// Login (after email sent)
///
/// Actions available:
/// Send reset link, Back to Login
///
/// Expected API calls:
/// POST /auth/forgot-password
///
/// Analytics events:
/// forgot_password_clicked, reset_email_sent
class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  static const String routePath = '/auth/forgot_password';
  static const String routeName = 'forgot_password';

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SizedBox.shrink(),
    );
  }
}
