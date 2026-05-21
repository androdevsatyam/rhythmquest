import 'package:flutter/material.dart';

/// Screen Purpose:
/// Manage email, password, linked accounts, and delete account.
///
/// Workflow:
/// Previous screen:
/// Settings
///
/// Next screen:
/// Login (after delete) | Forgot Password
///
/// Actions available:
/// Change password, Delete account, Link social
///
/// Expected API calls:
/// PUT /users/me, DELETE /users/me
///
/// Analytics events:
/// account_settings_viewed, account_deleted
class AccountSettingsScreen extends StatelessWidget {
  const AccountSettingsScreen({super.key});

  static const String routePath = '/settings/account_settings';
  static const String routeName = 'account_settings';

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SizedBox.shrink(),
    );
  }
}
