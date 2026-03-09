# Changelog

All notable changes to AyoSalat will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Clean architecture project structure
- Bottom navigation with 5 tabs (Home, Schedule, Qibla, Dua, Settings)
- Material Design 3 theming system
- Light/Dark/Ramadan theme presets
- State management with Riverpod
- Routing with go_router
- Core data models (PrayerTime, LocationPoint, UserSettings)
- Repository interfaces (Prayer, Location, Settings)
- Service stubs (NotificationService)
- Placeholder screens for all features
- DateTime extensions for Hijri conversion
- Countdown formatter utility
- Comprehensive README with feature overview
- ROADMAP with 5-phase development plan
- DEVELOPMENT guide for contributors
- Widget test scaffold

### Technical
- Flutter SDK 3.11.1+
- Dependencies: flutter_riverpod, go_router, geolocator, geocoding, hijri, hive, shared_preferences, flutter_local_notifications, dio
- Zero static analysis issues
- CI-ready codebase

## [1.0.0] - TBD

### Planned MVP Features
- Prayer times calculation based on GPS location
- Realtime countdown to next prayer
- Prayer notifications with adzan sounds
- Qibla compass
- Settings for calculation method and madhab
- Notification toggles per prayer time

---

**Legend:**
- `Added` - New features
- `Changed` - Changes in existing functionality
- `Deprecated` - Soon-to-be removed features
- `Removed` - Now removed features
- `Fixed` - Bug fixes
- `Security` - Vulnerability fixes
