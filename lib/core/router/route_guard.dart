import 'package:go_router/go_router.dart';
import 'package:rhythmquest/core/auth/auth_session.dart';
import 'package:rhythmquest/core/router/route_access.dart';
import 'package:rhythmquest/core/router/route_metadata.dart';
import 'package:rhythmquest/core/router/route_paths.dart';

/// Central redirect logic for guest, authenticated, and premium users.
class RouteGuard {
  RouteGuard._();

  /// Resolve access level for a matched location (longest prefix wins).
  static RouteAccessLevel accessFor(String location) {
    final path = Uri.parse(location).path;

    if (path == RoutePaths.splash) return RouteAccessLevel.public;

    if (RoutePaths.isOnboardingPath(path)) {
      return RouteAccessLevel.public;
    }

    if (RoutePaths.isAuthPath(path)) {
      if (path == RoutePaths.authVerifyEmail) {
        return RouteAccessLevel.authenticated;
      }
      return RouteAccessLevel.public;
    }

    if (path == RoutePaths.premiumManage) return RouteAccessLevel.premium;
    if (path == RoutePaths.premiumCheckout) {
      return RouteAccessLevel.authenticated;
    }
    if (RoutePaths.isPremiumPath(path)) {
      return RouteAccessLevel.premiumUpsell;
    }

    if (path == RoutePaths.appSettings ||
        path.startsWith('${RoutePaths.appSettings}/')) {
      if (path == RoutePaths.appAccountSettings) {
        return RouteAccessLevel.authenticated;
      }
      return RouteAccessLevel.authenticated;
    }

    if (path.contains('/practice') || path.contains('/play')) {
      return RouteAccessLevel.guestAllowed;
    }

    if (RoutePaths.isAppPath(path)) return RouteAccessLevel.appShell;

    return RouteAccessLevel.public;
  }

  /// Global GoRouter redirect. Return a path to redirect, or `null` to stay.
  static String? redirect(AuthSession session, GoRouterState state) {
    final location = state.matchedLocation;
    final access = accessFor(location);

    // Still bootstrapping — keep splash until role resolved.
    if (session.role == UserAccessRole.unknown &&
        location != RoutePaths.splash) {
      return RoutePaths.splash;
    }

    // Onboarding funnel enforcement (before app shell).
    if (!session.isOnboardingComplete && RoutePaths.isAppPath(location)) {
      return _nextOnboardingStep(session);
    }

    if (!session.hasSelectedInstrument &&
        _onboardingPastPermissions(location)) {
      return RoutePaths.onboardingInstrumentSelection;
    }

    if (!session.hasCompletedSkillTest &&
        location == RoutePaths.authLogin &&
        !session.isOnboardingComplete) {
      return RoutePaths.onboardingSkillTest;
    }

    // Auth routes: signed-in users skip login/register.
    if (RoutePaths.isAuthPath(location) && session.isLoggedIn) {
      return RoutePaths.appHome;
    }

    // App shell requires guest or better.
    if (access == RouteAccessLevel.appShell && !session.canEnterApp) {
      if (!session.isOnboardingComplete) {
        return RoutePaths.onboardingWelcome;
      }
      return RoutePaths.authLogin;
    }

    // Authenticated-only surfaces.
    if (access == RouteAccessLevel.authenticated && !session.isLoggedIn) {
      return RoutePaths.authLogin;
    }

    // Premium manage — subscribers only.
    if (access == RouteAccessLevel.premium && !session.isPremium) {
      return RoutePaths.premiumPlans;
    }

    // Premium checkout — must be logged in (not guest).
    if (location == RoutePaths.premiumCheckout &&
        session.role == UserAccessRole.guest) {
      return RoutePaths.authRegister;
    }

    // Premium upsell: allow viewing plans; checkout guarded separately.
    if (access == RouteAccessLevel.premiumUpsell &&
        session.isPremium &&
        location == RoutePaths.premiumPlans) {
      return RoutePaths.premiumManage;
    }

    // Guest restrictions on account settings.
    if (location == RoutePaths.appAccountSettings &&
        session.role == UserAccessRole.guest) {
      return RoutePaths.authRegister;
    }

    return null;
  }

  static String _nextOnboardingStep(AuthSession session) {
    if (!session.hasSelectedInstrument) {
      return RoutePaths.onboardingInstrumentSelection;
    }
    if (!session.hasCompletedSkillTest) {
      return RoutePaths.onboardingSkillTest;
    }
    return RoutePaths.onboardingWelcome;
  }

  static bool _onboardingPastPermissions(String location) {
    return location == RoutePaths.authLogin ||
        location == RoutePaths.authRegister ||
        RoutePaths.isAppPath(location);
  }

  /// Lookup documentation for tooling / debug menus.
  static RouteMeta? metaFor(String location) {
    final path = Uri.parse(location).path;
    for (final m in RouteCatalog.all) {
      if (m.path == path) return m;
    }
    return null;
  }
}
