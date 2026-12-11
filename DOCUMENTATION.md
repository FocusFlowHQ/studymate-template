# StudyMate - Documentation for CodeCanyon Buyers

**Published by FocusFlowHQ** - Professional Flutter Templates

## Table of Contents
1. [Overview](#overview)
2. [Requirements](#requirements)
3. [Installation](#installation)
4. [Configuration](#configuration)
5. [Architecture](#architecture)
6. [Customization Guide](#customization-guide)
7. [Building & Release](#building--release)
8. [Monetization Setup](#monetization-setup)
9. [Troubleshooting](#troubleshooting)
10. [Support](#support)

---

## Overview

StudyMate is a complete, production-ready Flutter template for a student academic companion application. It includes all the features students need to manage their academic life:

- **SGPA/CGPA Calculator** with customizable grading systems
- **Exam Tracker** with smart countdowns and local notifications
- **Notes Vault** for PDF storage with categories and search
- **Pomodoro Study Timer** with analytics and streak tracking
- **Result PDF Import** with extensible university parser system
- **Freemium Monetization** ready with AdMob and in-app purchases

### Tech Stack
- **Flutter 3.16+** / **Dart 3.2+**
- **Riverpod 2.6+** for state management
- **Hive 2.2+** for local database (NoSQL)
- **Freezed 2.5+** for immutable models
- **Material 3** design system
- **AdMob** for advertisements

---

## Requirements

### Development Environment
- Flutter SDK 3.16 or higher
- Dart SDK 3.2 or higher
- Android Studio (for Android development)
- Xcode 15+ (for iOS development, macOS only)
- Git

### Target Platforms
- **Android**: API 24+ (Android 7.0 Nougat)
- **iOS**: 13.0+
- **Web**: Not configured (can be enabled)

---

## Installation

### 1. Extract the Template
```bash
unzip studymate-template.zip
cd studymate-template
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Generate Code
This template uses code generation for Hive adapters and Freezed models:
```bash
dart run build_runner build --delete-conflicting-outputs
```

### 4. Run the App
```bash
# Debug mode
flutter run

# Release mode (for testing)
flutter run --release
```

---

## Configuration

All configuration is centralized in `lib/core/constants/app_config.dart`. This is the **single file you need to edit** for most customizations.

### 1. App Identity
```dart
static const String appName = 'YourAppName';
static const String packageName = 'com.focusflow.studymate';
static const String bundleId = 'com.focusflow.studymate';
```

### 2. Feature Flags
Enable/disable entire features:
```dart
static const bool enableAds = true;
static const bool enableRewardedAds = true;
static const bool enablePremium = true;
static const bool enableForceUpdate = true;
static const bool enableNotifications = true;
static const bool enableResultImport = true;
```

### 3. Free Tier Limits
Adjust limits for free users:
```dart
static const int maxFreeNotes = 20;
static const int maxFreeExams = 10;
static const int maxFreeCategories = 3;
static const int maxFreePdfImportsPerMonth = 5;
static const int maxSubjectsPerSemester = 15;
```

### 4. AdMob Configuration
**IMPORTANT**: Replace test IDs with your actual AdMob IDs before release.

```dart
// Get these from https://apps.admob.com/
static const String admobAppIdAndroid = 'ca-app-pub-XXXXXXXXXXXXXXXX~XXXXXXXXXX';
static const String admobAppIdIos = 'ca-app-pub-XXXXXXXXXXXXXXXX~XXXXXXXXXX';

static const String bannerAdUnitIdAndroid = 'ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX';
static const String bannerAdUnitIdIos = 'ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX';

static const String rewardedAdUnitIdAndroid = 'ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX';
static const String rewardedAdUnitIdIos = 'ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX';
```

### 5. Force Update System
Host a JSON file at your configured URL:
```dart
static const String _configUrl = 'https://yourdomain.com/app_config.json';
```

JSON structure:
```json
{
  "latestVersionCode": 5,
  "minimumVersionCode": 3,
  "message": "Please update to continue using the app.",
  "apkUrl": "https://yourdomain.com/app-release.apk"
}
```

### 6. Grading System
Default is 10-point scale (Indian universities). For US 4.0 scale:
```dart
static const Map<String, double> gradePoints = {
  'A+': 4.0, 'A': 4.0, 'A-': 3.7,
  'B+': 3.3, 'B': 3.0, 'B-': 2.7,
  'C+': 2.3, 'C': 2.0, 'C-': 1.7,
  'D+': 1.3, 'D': 1.0, 'F': 0.0,
};
```

### 7. Premium Plans
Customize pricing and features:
```dart
static const Map<String, Map<String, dynamic>> premiumPlans = {
  'monthly': {
    'id': 'premium_monthly',
    'name': 'Monthly Pro',
    'price': '$2.99',
    'period': 'month',
    'features': ['No Ads', 'Unlimited Notes', ...],
  },
  'yearly': { ... },
  'lifetime': { ... },
};
```

### 8. Legal & Support
```dart
static const String supportEmail = 'support@yourdomain.com';
static const String privacyPolicyUrl = 'https://yourdomain.com/privacy';
static const String termsOfServiceUrl = 'https://yourdomain.com/terms';
static const String websiteUrl = 'https://yourdomain.com';
```

---

## Architecture

### State Management (Riverpod)
- **StateNotifierProvider** for complex state (exams, notes, SGPA, timer)
- **StateProvider** for simple values (current semester)
- **FutureProvider** for async computations (CGPA)
- All providers in `lib/features/*/provider/`

### Local Storage (Hive)
- **Boxes**: `semester_box`, `exam_box`, `notes_box`, `settings_box`
- **Type Adapters**: Generated via `build_runner` (Freezed + Hive)
- **Models**: Immutable Freezed classes with JSON serialization

### Feature Structure
Each feature follows:
```
features/{feature_name}/
├── model/          # Freezed models + Hive adapters
├── provider/       # Riverpod providers
├── screen/         # UI screens
└── widgets/        # Reusable widgets
```

### Core Services
```
core/
├── constants/      # App-wide configuration
├── theme/          # Material 3 themes
├── premium/        # Freemium state
├── services/       # Notifications, Ads, Force Update, PDF limits
├── widgets/        # Shared widgets (BannerAd)
└── screen/         # Special screens (UpdateRequired)
```

---

## Customization Guide

### 1. Changing Colors
Edit `lib/core/constants/app_colors.dart`:
```dart
static const primary = Color(0xFFYOUR_COLOR);
static const primaryLight = Color(0xFFYOUR_LIGHT);
static const primaryDark = Color(0xFFYOUR_DARK);
```

### 2. Changing Strings
Edit `lib/core/constants/app_strings.dart` for all user-facing text. Supports easy localization later.

### 3. Adding University Result Parsers
Create a new parser in `lib/features/result_import/service/result_parser.dart`:

```dart
class MyUniversityParser extends ResultParser {
  const MyUniversityParser() : super(name: 'My University', id: 'my_university');

  @override
  ParsedResult parse(String text) {
    // Extract subjects, SGPA, semester from text
    final subjects = <SubjectModel>[];
    // ... your parsing logic
    return ParsedResult(semester: 1, sgpa: 8.5, result: 'PASS', subjects: subjects);
  }

  @override
  bool canParse(String text) {
    return text.contains('UNIQUE_IDENTIFIER'); // e.g., university name in PDF
  }
}
```

Then register in `ResultParserRegistry._parsers`:
```dart
static final List<ResultParser> _parsers = [
  const DefaultResultParser(),
  const MyUniversityParser(),  // Add here
];
```

### 4. Modifying Free Tier Limits
Change values in `AppConfig`:
```dart
static const int maxFreeNotes = 50;  // Increase/decrease
static const int maxFreeExams = 20;
```

### 5. Adding Custom Categories
Default categories in `AppStrings.defaultCategories`:
```dart
static const defaultCategories = [
  'Lecture Notes',
  'Lab Reports',
  'Assignments',
  'Reference Material',
  'Exam Prep',
  'Projects',
  // Add your categories
];
```

### 6. Theme Customization
Edit `lib/core/theme/app_theme.dart` for advanced theming:
- Color schemes
- Component themes (buttons, cards, inputs)
- Dark/light specific overrides

### 7. App Icon & Splash Screen
1. Replace `assets/icon/app_icon.png` (1024x1024 recommended)
2. Configure `flutter_native_splash.yaml`
3. Run: `dart run flutter_native_splash:create`

---

## Building & Release

### Android

#### Debug APK
```bash
flutter build apk --debug
```

#### Release APK
```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

#### App Bundle (for Play Store)
```bash
flutter build appbundle --release
# Output: build/app/outputs/bundle/release/app-release.aab
```

#### Signing Configuration
Create `android/key.properties`:
```properties
storePassword=YOUR_STORE_PASSWORD
keyPassword=YOUR_KEY_PASSWORD
keyAlias=YOUR_KEY_ALIAS
storeFile=../keystore.jks
```

Update `android/app/build.gradle.kts`:
```kotlin
signingConfigs {
    create("release") {
        keyAlias = props["keyAlias"]?.toString() ?: ""
        keyPassword = props["keyPassword"]?.toString() ?: ""
        storeFile = file(props["storeFile"]?.toString() ?: "")
        storePassword = props["storePassword"]?.toString() ?: ""
    }
}
buildTypes {
    release {
        signingConfig = signingConfigs.getByName("release")
        // ...
    }
}
```

### iOS (macOS only)

```bash
# Open in Xcode
open ios/Runner.xcworkspace

# Or build from command line
flutter build ios --release
```

In Xcode:
1. Select **Runner** target
2. **Signing & Capabilities** → Select Team
3. **Product** → **Archive** → **Distribute App**

### Version Management
Update in `pubspec.yaml`:
```yaml
version: 1.0.0+1
# version: major.minor.patch+build_number
```

---

## Monetization Setup

### 1. AdMob Setup
1. Create account at https://apps.admob.com/
2. Add your app (Android/iOS)
3. Create ad units:
   - **Banner**: For dashboard/home screen
   - **Rewarded**: For unlocking premium features (extra PDF imports, categories)
3. Replace test IDs in `app_config.dart` with production IDs
4. **Test thoroughly** with test IDs before switching to production

### 2. In-App Purchases (Premium)
The template includes the structure for premium. To implement actual purchases:

#### Android (Google Play Billing)
1. Add dependency: `in_app_purchase: ^3.1.0`
2. Create subscriptions in Play Console
3. Implement `PurchaseService` using `InAppPurchase` API
4. Connect to `PremiumNotifier.setPremium()`

#### iOS (StoreKit 2)
1. Add dependency: `in_app_purchase: ^3.1.0` (same package)
2. Create subscriptions in App Store Connect
3. Implement using StoreKit 2 APIs
4. Connect to `PremiumNotifier.setPremium()`

### 3. Premium Feature Gates
Features check `ref.watch(premiumProvider).isActive`:
```dart
// In providers/UI
final isPremium = ref.watch(premiumProvider).isActive;

if (!isPremium && currentCount >= maxFreeLimit) {
  // Show upgrade prompt
  return;
}
// Allow action
```

---

## Troubleshooting

### Common Issues

#### 1. Build Runner Fails
```bash
# Clean and rebuild
flutter clean
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

#### 2. Hive Adapter Not Found
Ensure models have `@HiveType` and run build_runner:
```dart
@freezed
@HiveType(typeId: 0, adapterName: 'ModelAdapter')
class Model with _$Model { ... }
```

#### 3. Notifications Not Working (Android)
- Check `android/app/src/main/AndroidManifest.xml` has:
```xml
<uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>
<uses-permission android:name="android.permission.SCHEDULE_EXACT_ALARM"/>
```
- For Android 13+, request runtime permission in `NotificationService.init()`

#### 4. Ads Not Showing
- Verify AdMob App ID in `AndroidManifest.xml` / `Info.plist`
- Test with test IDs first
- Check device is added as test device in AdMob console
- Ensure `google_mobile_ads` initialized before loading ads

#### 5. PDF Import Fails
- Ensure `syncfusion_flutter_pdf` license (free for < $1M revenue)
- Check file picker permissions in manifest
- Large PDFs may need background isolate

#### 6. Force Update Not Working
- Verify JSON endpoint returns valid JSON
- Check network permission in manifest
- Test with cached config (disconnect network)

### Debugging Tips
```bash
# Verbose logging
flutter run -v

# Analyze code
flutter analyze

# Run tests
flutter test

# Check dependencies
flutter pub outdated
```

---

## Support

### Included Documentation
- `README.md` - Quick start & overview
- `DOCUMENTATION.md` - This file
- `CHANGELOG.md` - Version history
- `LICENSE.md` - License terms

### Code Comments
All public APIs and complex logic are documented with DartDoc comments.

### Customization Help
For CodeCanyon buyers needing customization assistance:
- Review `app_config.dart` first (90% of customizations)
- Check feature-specific providers for logic changes
- UI modifications in `features/*/screen/` and `widgets/`

### Support Contact
- **Email:** support@focusflow.dev
- **GitHub:** https://github.com/FocusFlowHQ/studymate-template
- **Website:** https://focusflow.github.io/studymate-legal

### Updates
Template updates will be provided via CodeCanyon. Check changelog for breaking changes.

---

## Checklist Before Submission

- [ ] Update `app_config.dart` with your branding
- [ ] Replace AdMob test IDs with production IDs
- [ ] Configure force update JSON endpoint
- [ ] Add privacy policy & terms of service URLs
- [ ] Generate app icons & splash screens
- [ ] Test on physical Android device
- [ ] Test on physical iOS device (if available)
- [ ] Build release APK/AAB
- [ ] Build release iOS archive
- [ ] Take screenshots for store listing
- [ ] Record demo video
- [ ] Prepare CodeCanyon ZIP with all required files
- [ ] Write compelling item description

---

*StudyMate Flutter Template v1.0.0*
*Published by FocusFlowHQ for CodeCanyon Marketplace*