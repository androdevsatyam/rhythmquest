# RhythmQuest

A gamified music learning platform with audio-based challenges and progression systems.

**Package:** `com.androdevsatyam.rhythmquest`  
**Location:** `D:\WorkSpace\flutterproject\rhythmquest`

## Stack

- Flutter (stable)
- Riverpod — state management
- GoRouter — navigation
- GetIt — dependency injection
- Clean Architecture — feature-first modules

## Quick start

```bash
cd D:\WorkSpace\flutterproject\rhythmquest
flutter pub get
flutter run
```

## Documentation

See [ARCHITECTURE.md](ARCHITECTURE.md) for folder structure, navigation flow, and implementation notes.

## Project layout

```
lib/
├── core/          # constants, network, theme, errors, router
├── di/            # GetIt + Riverpod service bridges
├── features/      # 11 feature modules (39 screens)
├── services/      # analytics, audio, notifications, subscriptions
└── shared/        # shared widgets and models
```
