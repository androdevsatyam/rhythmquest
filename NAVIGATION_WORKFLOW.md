# RhythmQuest — Application Workflow & Navigation

Complete navigation flow, route hierarchy, guards, deep links, and nested shell setup.

**Code references:**

| Topic | File |
|-------|------|
| Paths | `lib/core/router/route_paths.dart` |
| Names | `lib/core/router/route_names.dart` |
| Guards | `lib/core/router/route_guard.dart` |
| Route docs | `lib/core/router/route_metadata.dart` |
| Deep links | `lib/core/router/deep_link_config.dart` |
| Router | `lib/core/router/app_router.dart` |
| Shell UI | `lib/core/router/app_shell_scaffold.dart` |
| Session | `lib/core/auth/auth_session_provider.dart` |

---

## 1. Primary user flow

```mermaid
flowchart TD
    A[Splash] --> B{First launch?}
    B -->|Yes| C[Onboarding Welcome]
    B -->|Returning| Z{Session?}
    C --> D[Feature Tour]
    D --> E[Permissions]
    E --> F[Instrument Selection]
    F --> G[Skill Test]
    G --> H[Authentication]
    Z -->|None| H
    Z -->|Guest / User / Premium| I[Dashboard / App Shell]
    H --> I
    I --> J[Lessons]
    I --> K[Challenges]
    I --> L[Progress Tracking]
    I --> M[Achievements]
    I --> N[Premium]
    I --> O[Profile]
    O --> P[Settings]
```

### Linear funnel (first-time user)

```
Splash
  ↓
Onboarding (Welcome → Tour → Permissions)
  ↓
Instrument Selection
  ↓
Skill Test
  ↓
Authentication (Login / Register / Guest)
  ↓
Dashboard (App Shell — Home tab)
  ↓
┌─────────────┬──────────────┬─────────────┬──────────────┬─────────┬─────────┐
│ Lessons     │ Challenges   │ Progress    │ Achievements │ Premium │ Profile │
└─────────────┴──────────────┴─────────────┴──────────────┴─────────┴─────────┘
                                                      ↓
                                                 Settings
```

---

## 2. Route hierarchy (tree)

```mermaid
flowchart TB
    subgraph public [Public / Bootstrap]
        R0["/  splash"]
        R1["/onboarding/*"]
        R2["/auth/*"]
    end

    subgraph shell [App Shell - StatefulShellRoute]
        S0["/app/home"]
        S1["/app/lessons/:id/practice"]
        S2["/app/challenges/:id/play"]
        S3["/app/progress"]
        S4["/app/achievements"]
        S5["/app/profile"]
    end

    subgraph overlay [Root Navigator Overlay]
        P["/premium/*"]
        SET["/app/settings/*"]
    end

    R0 --> R1
    R1 --> R2
    R2 --> S0
    S0 --- shell
    S5 --> SET
    S0 --> P
```

### Full path table

| Phase | Path | Route name | Guard |
|-------|------|------------|-------|
| Splash | `/` | `splash` | public |
| Onboarding | `/onboarding/welcome` | `onboardingWelcome` | public |
| | `/onboarding/tour` | `onboardingTour` | public |
| | `/onboarding/permissions` | `onboardingPermissions` | public |
| | `/onboarding/instrument-selection` | `onboardingInstrumentSelection` | public |
| | `/onboarding/skill-test` | `onboardingSkillTest` | public |
| Auth | `/auth/login` | `authLogin` | public |
| | `/auth/register` | `authRegister` | public |
| | `/auth/forgot-password` | `authForgotPassword` | public |
| | `/auth/reset-password` | `authResetPassword` | public + token |
| | `/auth/verify-email` | `authVerifyEmail` | authenticated |
| **Shell** | `/app/home` | `appHome` | appShell |
| | `/app/home/explore` | `appExplore` | appShell |
| | `/app/home/activity` | `appActivityFeed` | appShell |
| Lessons | `/app/lessons` | `appLessons` | appShell |
| | `/app/lessons/:lessonId` | `appLessonDetail` | guestAllowed |
| | `/app/lessons/:lessonId/practice` | `appLessonPractice` | guestAllowed |
| | `/app/lessons/:lessonId/complete` | `appLessonComplete` | guestAllowed |
| Challenges | `/app/challenges` | `appChallenges` | appShell |
| | `/app/challenges/daily` | `appDailyChallenge` | guestAllowed |
| | `/app/challenges/:challengeId` | `appChallengeDetail` | guestAllowed |
| | `/app/challenges/:challengeId/play` | `appChallengePlay` | guestAllowed |
| | `/app/challenges/:challengeId/result` | `appChallengeResult` | guestAllowed |
| Progress | `/app/progress` | `appProgress` | appShell |
| | `/app/progress/levels/:levelId` | `appLevelDetail` | appShell |
| | `/app/progress/skills` | `appSkillTree` | appShell |
| | `/app/progress/streak` | `appStreak` | appShell |
| Achievements | `/app/achievements` | `appAchievements` | appShell |
| | `/app/achievements/:achievementId` | `appAchievementDetail` | appShell |
| | `/app/achievements/badges` | `appBadges` | appShell |
| Profile | `/app/profile` | `appProfile` | appShell |
| | `/app/profile/edit` | `appEditProfile` | appShell |
| Settings | `/app/settings` | `appSettings` | authenticated |
| | `/app/settings/account` | `appAccountSettings` | authenticated |
| | `/app/settings/notifications` | `appNotificationSettings` | authenticated |
| | `/app/settings/audio` | `appAudioSettings` | authenticated |
| | `/app/settings/privacy` | `appPrivacySettings` | authenticated |
| | `/app/settings/about` | `appAbout` | authenticated |
| Premium | `/premium/plans` | `premiumPlans` | premiumUpsell |
| | `/premium/checkout` | `premiumCheckout` | authenticated |
| | `/premium/manage` | `premiumManage` | premium |

---

## 3. Route naming conventions

| Element | Convention | Example |
|---------|------------|---------|
| **URI path** | kebab-case, nested by domain | `/onboarding/instrument-selection` |
| **Route name** | lowerCamelCase, prefixed by area | `onboardingInstrumentSelection` |
| **Path params** | camelCase param keys | `:lessonId`, `:challengeId` |
| **Deep link** | Same segments as HTTPS universal link | `https://rhythmquest.app/lessons/{id}` |
| **Custom scheme** | `rhythmquest://` + path | `rhythmquest://auth/login` |

### Area prefixes

| Prefix | Meaning |
|--------|---------|
| `/` | Bootstrap only |
| `/onboarding/` | First-run funnel |
| `/auth/` | Credentials & verification |
| `/app/` | Logged-in or guest main experience |
| `/premium/` | Subscription surfaces (outside tabs) |

### Navigation API

```dart
// Prefer named routes
context.goNamed(RouteNames.appHome);
context.pushNamed(
  RouteNames.appLessonDetail,
  pathParameters: {'lessonId': id},
);

// Path helpers
context.go(RoutePaths.lessonDetail(lessonId));
```

---

## 4. Nested navigation setup

### StatefulShellRoute (6 branches)

| Index | Tab | Root path | Nested stacks |
|-------|-----|-----------|---------------|
| 0 | Home | `/app/home` | explore, activity |
| 1 | Lessons | `/app/lessons` | `:lessonId` → practice / complete |
| 2 | Challenges | `/app/challenges` | daily, `:challengeId` → play / result |
| 3 | Progress | `/app/progress` | levels, skills, streak |
| 4 | Achievements | `/app/achievements` | badges, `:achievementId` |
| 5 | Profile | `/app/profile` | edit |

### Root navigator overlays

These routes use `parentNavigatorKey: _rootNavigatorKey` so they cover the bottom bar:

- Lesson practice & complete
- Challenge play & result
- Profile edit
- All `/premium/*`
- All `/app/settings/*`

Implementation: `lib/core/router/app_router.dart` + `lib/core/router/app_shell_scaffold.dart`.

```mermaid
flowchart LR
    subgraph tabs [Bottom Navigation Shell]
        T0[Home]
        T1[Lessons]
        T2[Challenges]
        T3[Progress]
        T4[Achievements]
        T5[Profile]
    end
    subgraph root [Root Navigator]
        O1[Practice / Play]
        O2[Premium Checkout]
        O3[Settings]
    end
    T1 -.->|push| O1
    T5 -.->|push| O3
```

---

## 5. Deep linking support

### Schemes

| Type | Example |
|------|---------|
| Custom | `rhythmquest://auth/login` |
| Universal | `https://rhythmquest.app/lessons/abc/practice` |

### Resolver

```dart
import 'package:rhythmquest/core/router/app_router.dart';
import 'package:rhythmquest/core/router/deep_link_config.dart';

final uri = Uri.parse('rhythmquest://lessons/my-lesson-id');
navigateFromDeepLink(router, uri);
```

### Platform setup (TODO)

**Android** (`android/app/src/main/AndroidManifest.xml`):

```xml
<intent-filter>
  <action android:name="android.intent.action.VIEW"/>
  <category android:name="android.intent.category.DEFAULT"/>
  <category android:name="android.intent.category.BROWSABLE"/>
  <data android:scheme="rhythmquest"/>
</intent-filter>
<intent-filter android:autoVerify="true">
  <action android:name="android.intent.action.VIEW"/>
  <category android:name="android.intent.category.DEFAULT"/>
  <category android:name="android.intent.category.BROWSABLE"/>
  <data android:scheme="https" android:host="rhythmquest.app"/>
</intent-filter>
```

**iOS**: Associated Domains `applinks:rhythmquest.app` + URL scheme `rhythmquest`.

### QA examples

See `DeepLinkConfig.examples` in `lib/core/router/deep_link_config.dart`.

---

## 6. Guarded routes

### Roles (`UserAccessRole`)

| Role | Description |
|------|-------------|
| `unknown` | Splash not finished — only `/` allowed |
| `unauthenticated` | No session — onboarding + auth only |
| `guest` | Device guest — limited app shell |
| `authenticated` | Registered — full app, upsell premium |
| `premium` | Subscribed — all routes including manage |

### Access levels (`RouteAccessLevel`)

Mapped in `RouteGuard.accessFor()` — see `lib/core/router/route_guard.dart`.

### Guard matrix

```mermaid
flowchart TD
    subgraph guards [Route Guard Decisions]
        G1{Role unknown?}
        G2{Onboarding complete?}
        G3{Can enter app?}
        G4{Premium required?}
        G5{Authenticated required?}
    end
    G1 -->|yes not splash| Splash
    G2 -->|no + app path| Onboarding
    G3 -->|no| AuthLogin
    G4 -->|yes + not premium| PremiumPlans
    G5 -->|yes + guest| AuthRegister
```

| User type | Onboarding | Auth pages | App shell | Settings | Premium plans | Premium checkout | Premium manage |
|-----------|------------|------------|-----------|----------|---------------|------------------|----------------|
| Unauthenticated | ✅ | ✅ | ❌ → login | ❌ | ❌ | ❌ | ❌ |
| Guest | ✅ once | ✅ (skip if logged in) | ✅ limited | ❌ → register | ✅ view | ❌ → register | ❌ → plans |
| Authenticated | — | redirect → home | ✅ | ✅ | ✅ | ✅ | ❌ → plans |
| Premium | — | redirect → home | ✅ | ✅ | redirect → manage | ✅ | ✅ |

### Updating session (dev / tests)

```dart
ref.read(authSessionProvider.notifier).update(
  (s) => s.copyWith(
    role: UserAccessRole.guest,
    isOnboardingComplete: true,
    hasSelectedInstrument: true,
    hasCompletedSkillTest: true,
  ),
);
```

---

## 7. Why each route exists (summary)

Detailed per-route comments live in:

- `lib/core/router/route_metadata.dart` — `RouteCatalog.all`
- Each screen’s dartdoc block (Purpose / Workflow / protection)

| Route group | Why it exists | How users reach it | When protected |
|-------------|---------------|--------------------|----------------|
| Splash | Session bootstrap | App launch | Always public briefly |
| Onboarding | Educate + permissions + personalization | First launch chain | Public until complete |
| Instrument | Personalize content | After permissions | Block if already selected |
| Skill test | Baseline difficulty | After instrument | Block until instrument set |
| Auth | Identity | After skill test / expiry | Redirect if already logged in |
| Dashboard | Daily hub | Post-auth default tab | Guest+ only |
| Lessons | Core learning | Tab / deeplink | Guest caps on practice |
| Challenges | Gamified drills | Tab / daily CTA | Premium tiers upsell |
| Progress | Long-term mastery | Tab | Guest = local only |
| Achievements | Retention / pride | Tab / notifications | Social features may need auth |
| Premium | Revenue | Upsell entry points | Manage = premium only |
| Profile | Identity & stats | Tab | Guest → register prompts |
| Settings | Compliance & prefs | Profile gear | Authenticated only |

---

## 8. Splash routing decision (implementation guide)

```mermaid
flowchart TD
    S[Splash] --> A{role == unknown?}
    A -->|wait| S
    A -->|resolved| B{onboarding complete?}
    B -->|no| W[/onboarding/welcome]
    B -->|yes| C{canEnterApp?}
    C -->|no| L[/auth/login]
    C -->|yes| H[/app/home]
```

Wire in `SplashScreen` after API init:

```dart
// Pseudocode — implement in splash controller
final session = ref.read(authSessionProvider);
if (!session.isOnboardingComplete) {
  context.go(RoutePaths.onboardingWelcome);
} else if (!session.canEnterApp) {
  context.go(RoutePaths.authLogin);
} else {
  context.go(RoutePaths.appHome);
}
```

---

*Last updated: 2026-05-21*
