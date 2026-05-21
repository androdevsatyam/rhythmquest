import 'package:rhythmquest/core/router/route_paths.dart';

export 'package:rhythmquest/core/router/route_paths.dart';

/// Legacy alias — prefer [RoutePaths] and [RouteNames] for navigation.
@Deprecated('Use RoutePaths from core/router/route_paths.dart')
class RouteConstants {
  RouteConstants._();

  static const String splash = RoutePaths.splash;
  static const String onboarding = '/onboarding';
  static const String login = RoutePaths.authLogin;
  static const String register = RoutePaths.authRegister;
  static const String dashboard = RoutePaths.appHome;
}
