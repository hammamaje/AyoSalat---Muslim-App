# Development Guide

## 🛠️ Setup Development Environment

### Prerequisites
- Flutter SDK 3.11.1+
- Dart SDK 3.11.1+
- Android Studio / Xcode (for mobile development)
- VS Code with Flutter extension (recommended)

### First-Time Setup

1. **Clone & Install**
```bash
git clone https://github.com/hammamaja/ayosalat.git
cd ayosalat
flutter pub get
```

2. **Run Static Analysis**
```bash
flutter analyze
```

3. **Run Tests**
```bash
flutter test
```

4. **Run the App**
```bash
# For Windows desktop
flutter run -d windows

# For web
flutter run -d chrome

# For Android emulator
flutter run -d emulator-5554

# For iOS simulator
flutter run -d iPhone
```

---

## 📂 Project Structure

```
lib/
├── app/                        # App entry & routing
│   ├── app.dart               # Root app widget
│   └── router.dart            # GoRouter configuration
│
├── core/                       # Shared core modules
│   ├── constants/             # Colors, strings, config
│   │   └── app_colors.dart
│   ├── themes/                # Theme definitions
│   │   └── app_theme.dart
│   ├── utils/                 # Helpers & formatters
│   │   └── countdown_formatter.dart
│   ├── extensions/            # Dart extensions
│   │   └── datetime_extensions.dart
│   └── providers/             # Global providers
│       └── theme_mode_provider.dart
│
├── data/                       # Data layer
│   ├── datasources/           # Static/local data sources
│   │   └── dua_data_source.dart
│   ├── models/                # Data models
│   │   ├── prayer_time.dart
│   │   ├── location_point.dart
│   │   ├── user_settings.dart
│   │   ├── dua.dart
│   │   └── dzikir.dart
│   ├── repositories/          # Repository interfaces
│   │   ├── prayer_repository.dart
│   │   ├── location_repository.dart
│   │   ├── settings_repository.dart
│   │   ├── dua_repository.dart
│   │   └── dzikir_repository.dart
│   └── services/              # Business logic services
│       └── notification_service.dart
│
├── features/                   # Feature modules
│   ├── home/
│   │   └── presentation/
│   │       └── home_screen.dart
│   ├── schedule/
│   │   └── presentation/
│   │       └── schedule_screen.dart
│   ├── qibla/
│   │   └── presentation/
│   │       └── qibla_screen.dart
│   ├── dua/
│   │   └── presentation/
│   │       ├── dua_screen.dart
│   │       ├── dua_screen_impl.dart
│   │       ├── dua_detail_screen.dart
│   │       └── widgets/
│   │           └── dua_widgets.dart
│   ├── dzikir/
│   │   └── presentation/
│   │       └── dzikir_screen.dart
│   └── settings/
│       └── presentation/
│           └── settings_screen.dart
│
├── shared/                     # Shared UI components
│   └── widgets/               # Reusable widgets
│
└── main.dart                   # App entry point
```

---

## 🚦 Current Development Focus (March 2026)

- Phase 3 stabilization (Dua + Dzikir) is active.
- Priorities this week:
	1. Fix remaining analyzer issues (`flutter analyze` must return 0 errors)
	2. Validate route wiring and navigation flow
	3. Add widget tests for Dua and Dzikir screens
	4. Run Android physical device smoke tests

Reference the roadmap for latest status and milestones: [ROADMAP.md](ROADMAP.md).

---

## 🧪 Testing Strategy

### Unit Tests
Test business logic, models, services:
```bash
flutter test test/unit/
```

### Widget Tests
Test UI components:
```bash
flutter test test/widget/
```

### Integration Tests
Test user flows:
```bash
flutter test integration_test/
```

---

## 🎨 Design System

### Colors
- **Primary (Light):** `#1A6B4A` (Islamic Green)
- **Primary (Dark):** `#3DBE8A`
- **Secondary (Light):** `#C9A84C` (Gold)
- **Secondary (Dark):** `#F5C842`
- **Ramadan:** `#6B3FA0` (Purple)

### Typography
- **Body:** System default
- **Arabic:** Scheherazade New (planned)
- **Display:** Poppins (planned)

### Spacing
- xs: 4dp
- sm: 8dp
- md: 16dp
- lg: 24dp
- xl: 32dp

### Border Radius
- Default cards: 20dp
- Buttons: 12dp
- Chips: 16dp

---

## 🔧 Common Tasks

### Add a New Feature Screen

1. Create feature folder: `lib/features/my_feature/`
2. Add presentation layer: `presentation/my_feature_screen.dart`
3. Add route in `lib/app/router.dart`
4. Add navigation item if needed

### Add a New Model

1. Create model: `lib/data/models/my_model.dart`
2. Add serialization methods (if needed)
3. Add to repository interface
4. Write unit tests

### Add a New Provider

1. Create provider: `lib/core/providers/my_provider.dart`
2. Define provider type (StateProvider, FutureProvider, etc.)
3. Use in widget with `ref.watch(myProvider)`

---

## 🐛 Debugging

### Enable Flutter DevTools
```bash
flutter pub global activate devtools
flutter pub global run devtools
```

### Check Logs
```bash
flutter logs
```

### Performance Profiling
```bash
flutter run --profile
```

---

## 📦 Build Release

### Android APK
```bash
flutter build apk --release
```

### Android App Bundle
```bash
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

### Windows
```bash
flutter build windows --release
```

---

## 🚀 Deployment Checklist

- [ ] Update version in `pubspec.yaml`
- [ ] Update `CHANGELOG.md`
- [ ] Run `flutter analyze` (0 issues)
- [ ] Run `flutter test` (all pass)
- [ ] Test on physical devices (Android/iOS)
- [ ] Update app store screenshots
- [ ] Update store descriptions
- [ ] Build release APK/IPA
- [ ] Sign with release keystore
- [ ] Upload to stores

---

## 💡 Best Practices

1. **Always use const constructors** when possible
2. **Follow clean architecture** principles
3. **Write tests** for critical logic
4. **Use meaningful commit messages** (Conventional Commits)
5. **Keep widgets small** (< 300 lines)
6. **Extract reusable widgets** to `shared/widgets/`
7. **Handle errors gracefully**
8. **Optimize images** before adding to assets

---

## 📚 Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Riverpod Documentation](https://riverpod.dev/)
- [go_router Documentation](https://pub.dev/packages/go_router)
- [Material Design 3](https://m3.material.io/)
- [Adhan Calculation Methods](https://aladhan.com/calculation-methods)

---

**Happy Coding! 🚀**
