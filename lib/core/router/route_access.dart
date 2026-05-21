/// Minimum access level required to open a route.
enum RouteAccessLevel {
  /// No login required (splash, onboarding steps, auth forms).
  public,

  /// User must finish onboarding pipeline (instrument + skill test).
  onboardingComplete,

  /// Guest or fully authenticated (main app shell).
  appShell,

  /// Registered user only (guests redirected to register/login).
  authenticated,

  /// Guest allowed but some actions blocked (see [RouteGuard]).
  guestAllowed,

  /// Requires paid premium entitlement.
  premium,

  /// Authenticated users only; guests see upsell/login.
  premiumUpsell,
}
