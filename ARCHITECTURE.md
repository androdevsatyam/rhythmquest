# RhythmQuest Architecture

## Overview

RhythmQuest is a gamified music learning platform built with **Flutter**, **Clean Architecture**, and a **feature-first** folder structure.

**Package name:** `com.androdevsatyam.rhythmquest`

## Tech Stack

| Layer | Technology |
|-------|------------|
| Framework | Flutter (stable) |
| State Management | Riverpod |
| Navigation | GoRouter |
| Dependency Injection | GetIt |
| Network | Dio |
| Functional Utils | fpdart, equatable |

## Project Structure

```
lib/
├── app.dart                 # Root MaterialApp.router
├── main.dart                # Entry point + DI init
├── core/                    # Cross-cutting concerns
│   ├── constants/
│   ├── errors/
│   ├── extensions/
│   ├── network/
│   ├── router/              # GoRouter setup
│   ├── theme/
│   └── utils/
├── di/                      # GetIt + Riverpod bridges
├── features/                # Feature modules (Clean Architecture)
│   ├── splash/
│   ├── onboarding/
│   ├── auth/
│   ├── dashboard/
│   ├── lesson/
│   ├── challenge/
│   ├── progression/
│   ├── achievements/
│   ├── profile/
│   ├── premium/
│   └── settings/
├── services/                # Platform services
│   ├── analytics/
│   ├── audio/
│   ├── notifications/
│   └── subscriptions/
└── shared/                  # Shared widgets & models
```

## Feature Module Structure

Each feature follows Clean Architecture layers:

```
features/<feature>/
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
├── data/
│   ├── datasources/
│   ├── models/
│   └── repositories/
└── presentation/
    ├── controllers/   # Riverpod StateNotifier providers
    ├── screens/       # Screen widgets (placeholder)
    └── widgets/
```

## Navigation Flow

See **[NAVIGATION_WORKFLOW.md](NAVIGATION_WORKFLOW.md)** for flow diagrams, route hierarchy, nested shell, deep links, and guarded routes (guest / authenticated / premium).

```
Splash → Onboarding → Instrument Selection → Skill Test → Auth
  → App Shell (Home | Lessons | Challenges | Progress | Achievements | Profile)
  → Premium (overlay) | Settings (overlay)
```

## Screens (39 total)

| Feature | Screens |
|---------|---------|
| splash | Splash |
| onboarding | Welcome, Feature Tour, Permissions |
| auth | Login, Register, Forgot Password, Reset Password, Verify Email |
| dashboard | Dashboard, Explore, Activity Feed |
| lesson | Catalog, Detail, Practice, Complete |
| challenge | Hub, Daily, Detail, Play, Result |
| progression | Map, Level Detail, Skill Tree, Streak |
| achievements | List, Detail, Badges |
| profile | Profile, Edit Profile |
| premium | Plans, Checkout, Manage Subscription |
| settings | Settings, Account, Notifications, Audio, Privacy, About |

## Getting Started

```bash
cd D:\WorkSpace\flutterproject\rhythmquest
flutter pub get
flutter run
```

## Next Steps

1. Implement repository methods and API integrations
2. Wire auth redirect in `lib/core/router/app_router.dart`
3. Register feature dependencies in `lib/di/injection.dart`
4. Add UI implementations per screen
5. Integrate Firebase Analytics, FCM, and IAP SDKs
