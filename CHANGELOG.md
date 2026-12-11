# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

**Published by FocusFlowHQ** - Professional Flutter Templates

## [1.0.0] - 2024-12-10

### Added
- **Initial Release** - Complete student academic companion template by FocusFlowHQ
- **SGPA Calculator** - Per-semester grade calculation with configurable grading systems (10-point, 4.0, custom)
- **CGPA Tracker** - Cumulative GPA across semesters with visual breakdown
- **Exam Tracker** - Add/edit/delete exams with date, notes, and smart countdown (Today/Tomorrow/X days)
- **Local Notifications** - Exam reminders 24 hours before using flutter_local_notifications
- **Notes Vault** - Secure PDF storage with private app directory, categories, semester filtering, and search
- **PDF Viewer** - In-app PDF viewing with secure screen protection (prevents screenshots)
- **Pomodoro Timer** - Customizable focus/break sessions with circular progress indicator
- **Study Analytics** - Session tracking, streaks, daily/weekly stats, average session time
- **Result PDF Import** - Text extraction via syncfusion_flutter_pdf with extensible parser registry
- **University Parser System** - Abstract parser base class with default implementation, ready for custom universities
- **Freemium Model** - Feature gates for free tier limits (notes, exams, categories, PDF imports)
- **AdMob Integration** - Banner ads (dashboard) + Rewarded ads (unlock premium features)
- **Premium System** - Subscription-ready with monthly/yearly/lifetime plans
- **Force Update** - Remote config system for mandatory app updates
- **Theme System** - Light/Dark/System with Material 3, persisted via Hive
- **Code Generation** - Freezed models + Hive adapters via build_runner

### Technical Details
- **State Management**: Riverpod 2.6 (StateNotifierProvider, StateProvider, FutureProvider)
- **Local Database**: Hive 2.2 with type-safe adapters
- **Models**: Freezed 2.5 immutable classes with JSON serialization
- **Architecture**: Feature-first organization with clean separation
- **Dependencies**: 18 production dependencies, all latest stable versions

### Configuration
- Centralized config in `lib/core/constants/app_config.dart`
- All user-facing strings in `lib/core/constants/app_strings.dart`
- Color palette in `lib/core/constants/app_colors.dart`
- Feature flags, limits, pricing, parsers all configurable without code changes

### CodeCanyon Ready
- Comprehensive README.md with installation & customization guide
- Detailed DOCUMENTATION.md for buyers
- flutter_native_splash.yaml for splash screens
- analysis_options.yaml with strict linting
- Proper .gitignore for Flutter projects

---

## [Unreleased]

### Planned
- Cloud sync (Firebase) for premium users
- Widget support (exam countdown, timer)
- Export/import data (JSON/CSV)
- More university result parsers
- Apple Watch / Wear OS companion
- Widgetbook/Storybook for component documentation