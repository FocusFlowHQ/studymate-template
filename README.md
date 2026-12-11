# StudyMate - Student Academic Companion Flutter Template

A comprehensive, production-ready Flutter template for a student academic companion app. Built with modern Flutter practices, Riverpod state management, Hive local storage, and ready for CodeCanyon marketplace substitution.

**Published by FocusFlowHQ** - Professional Flutter Templates

## ✨ Features

### 📚 Academic Tracking
- **SGPA Calculator** - Per-semester grade point average calculation with customizable grading systems
- **CGPA Tracker** - Cumulative GPA across all semesters with semester breakdown
- **Result Import** - PDF text extraction and parsing for university result sheets (extensible parser system)
- **Multi-semester Support** - Configurable up to 10 semesters

### 📅 Exam Management
- **Exam Scheduler** - Add, edit, delete exams with date/time/notes
- **Smart Countdown** - Automatic days remaining calculation (Today/Tomorrow/X days)
- **Local Notifications** - Exam reminders 24 hours before (using flutter_local_notifications)
- **Color-coded Urgency** - Visual indicators for upcoming exams

### 📝 Notes Vault
- **PDF Storage** - Secure local PDF storage (copied to app private directory)
- **Categories** - Customizable categories (Lecture Notes, PYQ, Assignments, etc.)
- **Semester Filtering** - Organize by semester
- **Search** - Full-text search across title, subject, category
- **PDF Viewer** - In-app PDF viewing with secure screen protection

### ⏱ Study Timer (Pomodoro)
- **Customizable Sessions** - Configurable focus/break durations
- **Circular Progress** - Visual timer with progress ring
- **Session Tracking** - Completed sessions, streaks, daily/weekly stats
- **Study Analytics** - Detailed statistics screen

### 🎨 UI/UX
- **Material 3 Design** - Modern, clean interface
- **Light/Dark/System Themes** - Full theme support with persistence
- **Responsive Layout** - Works on phones and tablets
- **Smooth Animations** - Polished micro-interactions

### 💰 Monetization Ready
- **AdMob Integration** - Banner ads + Rewarded ads (test IDs included)
- **Premium System** - Freemium model with feature gates
- **In-App Purchase Ready** - Structure for subscription/lifetime purchases
- **Feature Flags** - Easy enable/disable of monetization features

### ⚙️ Technical Features
- **Riverpod State Management** - Modern, type-safe state management
- **Hive Local Database** - Fast, lightweight NoSQL storage with type adapters
- **Freezed Models** - Immutable data classes with code generation
- **Force Update System** - Remote config for mandatory updates
- **Code Generation** - Hive adapters + Freezed models via build_runner

---

## 🚀 Quick Start

### Prerequisites
- Flutter SDK 3.16+
- Dart 3.2+
- Android Studio / VS Code
- Git

### Installation

```bash
# Clone/navigate to the template
cd student_academic_template

# Install dependencies
flutter pub get

# Generate code (Hive adapters, Freezed models)
dart run build_runner build --delete-conflicting-outputs

# Run the app
flutter run
```

### Configuration

1. **App Identity** - Edit `lib/core/constants/app_config.dart`:
   - Change `appName`, `packageName`, `bundleId`
   - Update `supportEmail`, `privacyPolicyUrl`, `termsOfServiceUrl`

2. **AdMob Setup** - Replace test ad unit IDs in `app_config.dart`:
   ```dart
   static const String admobAppIdAndroid = 'ca-app-pub-YOUR_ID~YOUR_ID';
   static const String bannerAdUnitIdAndroid = 'ca-app-pub-YOUR_ID/YOUR_ID';
   static const String rewardedAdUnitIdAndroid = 'ca-app-pub-YOUR_ID/YOUR_ID';
   ```

3. **Force Update** - Host a JSON config at your `configUrl`:
   ```json
   {
     "latestVersionCode": 5,
     "minimumVersionCode": 3,
     "message": "Please update to continue using the app.",
     "apkUrl": "https://yourdomain.com/app-release.apk"
   }
   ```

4. **App Icons/Splash** - Replace assets in `assets/icon/` and configure `flutter_native_splash.yaml`

5. **Build** - Run `flutter pub get` and `dart run build_runner build --delete-conflicting-outputs`

---

## 📁 Project Structure

```
lib/
├── main.dart                          # App entry point
├── core/
│   ├── constants/
│   │   ├── app_colors.dart           # Color palette
│   │   ├── app_strings.dart          # All user-facing strings
│   │   ├── app_config.dart           # Feature flags, limits, pricing, parsers
│   │   └── app_theme.dart            # Material 3 themes
│   ├── theme/
│   │   ├── app_theme.dart            # Light/dark theme definitions
│   │   └── theme_provider.dart       # Theme state management
│   ├── premium/
│   │   └── premium_provider.dart     # Premium/freemium state
│   ├── services/
│   │   ├── notification_service.dart # Local notifications
│   │   ├── rewarded_ad_service.dart  # AdMob rewarded ads
│   │   ├── banner_ad_service.dart    # AdMob banner ads
│   │   ├── force_update_service.dart # Remote force update check
│   │   └── pdf_import_limit_service.dart # Free tier PDF limits
│   ├── widgets/
│   │   └── banner_ad_widget.dart     # Reusable banner ad widget
│   └── screen/
│       └── update_required_screen.dart
├── features/
│   ├── dashboard/                    # Home screen with quick actions
│   ├── exams/                        # Exam tracking feature
│   │   ├── model/                    # Exam models (Freezed + Hive)
│   │   ├── provider/                 # Riverpod providers
│   │   ├── screen/                   # Exams list screen
│   │   └── widgets/                  # Exam cards, bottom sheets
│   ├── sgpa/                         # SGPA calculator
│   │   ├── model/                    # Subject models
│   │   ├── provider/                 # SGPA state management
│   │   ├── screen/                   # SGPA calculator screen
│   │   └── widgets/                  # Subject cards, grade chips
│   ├── cgpa/                         # CGPA tracker
│   │   ├── provider/                 # CGPA computation
│   │   ├── screen/                   # CGPA overview screen
│   │   └── widgets/                  # Semester tiles
│   ├── notes/                        # Notes/PDF vault
│   │   ├── model/                    # Note models
│   │   ├── provider/                 # Notes & categories state
│   │   ├── screen/                   # Notes list + PDF viewer
│   │   └── widgets/                  # Note cards, add bottom sheet
│   ├── timer/                        # Pomodoro timer
│   │   ├── model/                    # Study stats models
│   │   ├── provider/                 # Timer & stats state
│   │   └── screen/                   # Timer + analytics screens
│   ├── result_import/                # PDF result parsing
│   │   └── service/
│   │       ├── pdf_text_service.dart # PDF text extraction
│   │       └── result_parser.dart    # Extensible parser registry
│   └── profile/                      # Settings & premium
│       └── screen/
│           ├── profile_screen.dart
│           └── upgrade_screen.dart
├── navigation/
│   └── bottom_nav_screen.dart        # Main navigation
```

---

## 🎯 Customization Guide

### Changing the Brand
1. **Colors** - Edit `lib/core/constants/app_colors.dart`
2. **Strings** - Edit `lib/core/constants/app_strings.dart`
3. **App Name** - Update `appName` in `app_config.dart` and `pubspec.yaml`

### Grading System
Modify `AppConfig.gradePoints` in `app_config.dart`:
```dart
// 10-point scale (Indian universities) - DEFAULT
static const Map<String, double> gradePoints = {
  'O': 10.0, 'A+': 9.0, 'A': 8.0, 'B+': 7.0,
  'B': 6.0, 'C': 5.0, 'D': 4.0, 'E': 3.0, 'F': 0.0,
};

// 4.0 scale (US universities) - Alternative
// static const Map<String, double> gradePoints = {
//   'A+': 4.0, 'A': 4.0, 'A-': 3.7, 'B+': 3.3, 'B': 3.0, 'B-': 2.7,
//   'C+': 2.3, 'C': 2.0, 'C-': 1.7, 'D+': 1.3, 'D': 1.0, 'F': 0.0,
// };
```

### Adding University Result Parsers
Extend `ResultParser` in `lib/features/result_import/service/result_parser.dart`:
```dart
class MyUniversityParser extends ResultParser {
  const MyUniversityParser() : super(name: 'My University', id: 'my_university');

  @override
  ParsedResult parse(String text) {
    // Your custom parsing logic
  }

  @override
  bool canParse(String text) {
    // Detect if this parser should handle the text
    return text.contains('MY_UNIVERSITY_KEYWORD');
  }
}

// Register in ResultParserRegistry._parsers
```

### Free Tier Limits
Adjust in `app_config.dart`:
```dart
static const int maxFreeNotes = 20;
static const int maxFreeExams = 10;
static const int maxFreeCategories = 3;
static const int maxFreePdfImportsPerMonth = 5;
static const int maxSubjectsPerSemester = 15;
```

### Premium Plans
Customize pricing in `AppConfig.premiumPlans`:
```dart
static const Map<String, Map<String, dynamic>> premiumPlans = {
  'monthly': {
    'id': 'premium_monthly',
    'name': 'Monthly Pro',
    'price': '$2.99',
    'period': 'month',
    'features': ['No Ads', 'Unlimited Notes', ...],
  },
  // ...
};
```

---

## 🏪 CodeCanyon Submission Checklist

### Required Files to Prepare

1. **Main ZIP** - Contains:
   - Full source code (this template)
   - Documentation (this README + DOCUMENTATION.md)
   - Screenshots (1920x1080 minimum)
   - Demo APK (release build)
   - App icon (512x512)
   - Feature graphic (1024x500)

2. **Documentation** - Create `DOCUMENTATION.md` covering:
   - Installation guide
   - Configuration guide
   - Architecture overview
   - Customization guide
   - Build & release instructions
   - Troubleshooting
   - Changelog

3. **Screenshots** (at least 5):
   - Home/Dashboard
   - SGPA Calculator
   - Exam Tracker
   - Notes Vault
   - Study Timer
   - Profile/Settings
   - Dark mode variant

4. **Demo Video** (optional but recommended)
   - 30-60 seconds showing key features

### CodeCanyon Metadata

**Title**: StudyMate - Student Academic Companion Flutter Template

**Tags**: flutter, student, academic, sgpa, cgpa, exam, timer, notes, pdf, education, riverpod, hive, admob

**Description Template**:
> StudyMate is a comprehensive Flutter template for a student academic companion app. Built with modern Flutter 3.x, Riverpod state management, and Hive local storage. Features include SGPA/CGPA calculation, exam scheduling with notifications, PDF notes vault with secure storage, Pomodoro study timer with analytics, and a complete freemium monetization system with AdMob integration.
>
> **Key Features:**
> - SGPA & CGPA Calculator with customizable grading systems
> - Exam Tracker with smart countdowns & local notifications
> - Notes Vault: PDF storage, categories, search, secure viewer
> - Pomodoro Timer with session tracking & streak analytics
> - Result PDF Import with extensible parser system
> - Light/Dark/System themes with Material 3 design
> - Freemium model: Ads + Premium subscriptions ready
> - Force update system via remote config
> - Clean architecture, fully documented, CodeCanyon ready

### Pre-Submission Testing

```bash
# 1. Analyze code
flutter analyze

# 2. Run tests
flutter test

# 3. Build release APK
flutter build apk --release

# 4. Build iOS (on macOS)
flutter build ios --release

# 5. Test on physical devices
# - Android 7.0+ (API 24+)
# - iOS 13.0+
# - Test both light/dark themes
# - Test offline functionality
# - Test notifications
# - Test PDF import/viewing
```

---

## 🛠 Tech Stack

| Category | Technology |
|----------|------------|
| Framework | Flutter 3.16+ |
| Language | Dart 3.2+ |
| State Management | Riverpod 2.6+ |
| Local Database | Hive 2.2+ (with Hive Flutter) |
| Code Generation | Freezed 2.5+, Hive Generator 2.0+ |
| PDF Handling | syncfusion_flutter_pdf, flutter_pdfview |
| Notifications | flutter_local_notifications 22+ |
| Ads | google_mobile_ads 9+ |
| File Handling | file_picker, path_provider, path |
| Utilities | intl, url_launcher, package_info_plus, shared_preferences, timezone |

---

## 📝 License

This template is provided for CodeCanyon marketplace submission. See `LICENSE.md` for terms.

---

## 🤝 Support

For template customization help or CodeCanyon submission assistance, contact:
- Email: support@focusflow.dev
- GitHub: https://github.com/FocusFlowHQ/studymate-template

---

## 📋 Changelog

### v1.0.0 (2024-12-10)
- Initial release
- All core features implemented
- CodeCanyon-ready structure
- Comprehensive documentation