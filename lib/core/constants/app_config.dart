/// App Configuration - Customize these for your template deployment
class AppConfig {
  // ============================================
  // BRANDING (Change these for your template)
  // ============================================
  static const String appName = 'StudyMate';
  static const String packageName = 'com.focusflowhq.studymate';
  static const String bundleId = 'com.focusflowhq.studymate';

  // ============================================
  // FEATURE FLAGS (Enable/disable features)
  // ============================================
  static const bool enableAds = true;
  static const bool enableRewardedAds = true;
  static const bool enablePremium = true;
  static const bool enableForceUpdate = true;
  static const bool enableNotifications = true;
  static const bool enableResultImport = true;
  static const bool enableCloudSync = false; // Coming soon
  static const bool enableAnalytics = true;

  // ============================================
  // LIMITS (Free tier limits)
  // ============================================
  static const int maxFreeNotes = 50;
  static const int maxFreeExams = 30;
  static const int maxFreeCategories = 10;
  static const int maxFreePdfImportsPerMonth = 15;
  static const int maxSubjectsPerSemester = 25;

  // ============================================
  // AD CONFIGURATION
  // ============================================
  // Replace with your actual AdMob IDs when deploying
  // Get these from https://apps.admob.com/
  static const String admobAppIdAndroid = 'ca-app-pub-3940256099942544~3347511713';
  static const String admobAppIdIos = 'ca-app-pub-3940256099942544~3347511713';

  static const String bannerAdUnitIdAndroid = 'ca-app-pub-3940256099942544/6300978091';
  static const String bannerAdUnitIdIos = 'ca-app-pub-3940256099942544/6300978091';

  static const String rewardedAdUnitIdAndroid = 'ca-app-pub-3940256099942544/5224354917';
  static const String rewardedAdUnitIdIos = 'ca-app-pub-3940256099942544/5224354917';

  // ============================================
  // NOTIFICATION SETTINGS
  // ============================================
  static const int examReminderHoursBefore = 24; // Notify 24 hours before exam
  static const int studyReminderHour = 19; // 7 PM daily study reminder

  // ============================================
  // GRADE SYSTEM CONFIGURATION
  // ============================================
  // Customize grade points for different grading systems
  // Default: 10-point scale (Indian universities)
  static const Map<String, double> gradePoints = {
    'O': 10.0, // Outstanding
    'A+': 9.0,
    'A': 8.0,
    'B+': 7.0,
    'B': 6.0,
    'C': 5.0,
    'D': 4.0,
    'E': 3.0,
    'F': 0.0, // Fail
  };

  // Alternative: 4.0 scale (US universities) - uncomment to use
  // static const Map<String, double> gradePoints = {
  //   'A+': 4.0, 'A': 4.0, 'A-': 3.7,
  //   'B+': 3.3, 'B': 3.0, 'B-': 2.7,
  //   'C+': 2.3, 'C': 2.0, 'C-': 1.7,
  //   'D+': 1.3, 'D': 1.0, 'F': 0.0,
  // };

  // Alternative: 4.0 scale (US universities)
  // static const Map<String, double> gradePoints = {
  //   'A+': 4.0, 'A': 4.0, 'A-': 3.7,
  //   'B+': 3.3, 'B': 3.0, 'B-': 2.7,
  //   'C+': 2.3, 'C': 2.0, 'C-': 1.7,
  //   'D+': 1.3, 'D': 1.0, 'F': 0.0,
  // };

  static const List<String> gradeOrder = [
    'O', 'A+', 'A', 'B+', 'B', 'C', 'D', 'E', 'F'
  ];

  // ============================================
  // SEMESTER CONFIGURATION
  // ============================================
  static const int minSemesters = 1;
  static const int maxSemesters = 10; // Support up to 10 semesters

  // ============================================
  // DEFAULT SETTINGS
  // ============================================
  static const int defaultFocusMinutes = 25;
  static const int defaultBreakMinutes = 5;
  static const int defaultDailyGoalMinutes = 120;

  // ============================================
  // PREMIUM PRICING (Configure for your market)
  // ============================================
  static const Map<String, Map<String, dynamic>> premiumPlans = {
    'monthly': {
      'id': 'premium_monthly',
      'name': 'Monthly Pro',
      'price': '\$4.99',
      'period': 'month',
      'features': [
        'No Ads',
        'Unlimited Notes',
        'Unlimited Exams',
        'Unlimited Categories',
        'Unlimited PDF Imports',
        'Advanced Analytics',
        'Export/Import Data',
        'Priority Support',
      ],
    },
    'yearly': {
      'id': 'premium_yearly',
      'name': 'Yearly Pro',
      'price': '\$49.99',
      'period': 'year',
      'discount': 'Save 50%',
      'features': [
        'No Ads',
        'Unlimited Notes',
        'Unlimited Exams',
        'Unlimited Categories',
        'Unlimited PDF Imports',
        'Advanced Analytics',
        'Export/Import Data',
        'Priority Support',
        'Cloud Sync (Coming Soon)',
      ],
    },
    'lifetime': {
      'id': 'premium_lifetime',
      'name': 'Lifetime Pro',
      'price': '\$99.99',
      'period': 'lifetime',
      'discount': 'Best Value',
      'features': [
        'No Ads - Forever',
        'Unlimited Everything',
        'Advanced Analytics',
        'Export/Import Data',
        'Priority Support',
        'Cloud Sync (Coming Soon)',
        'All Future Features',
      ],
    },
  };

  // ============================================
  // RESULT PARSER CONFIGURATION
  // ============================================
  // Add custom regex patterns for different university formats
  static const Map<String, Map<String, String>> resultParsers = {
    'default': {
      'name': 'Standard Format',
      'subjectPattern': r'^([A-Z]+(?:-[A-Z]+)*\d{3}[A-Z]*)\s+(.+?)\s+([OEA-DFI])\s+(\d+(?:\.\d+)?)\s+(\d+(?:\.\d+)?)\s+(\d+(?:\.\d+)?)$',
      'semesterPattern': r'\((\d+)(?:st|nd|rd|th)\)\s*SEMESTER',
      'sgpaPattern': r'SGPA.*?SEMESTER\s*:\s*(\d+(?:\.\d+)?)',
      'resultPattern': r'RESULT.*?SEMESTER\s*:\s*([A-Z]+)',
    },
    // Add more university-specific parsers here
    // 'university_name': {
    //   'name': 'University Name',
    //   'subjectPattern': '...',
    //   'semesterPattern': '...',
    //   'sgpaPattern': '...',
    //   'resultPattern': '...',
    // },
  };

  // ============================================
  // SUPPORT & LEGAL
  // ============================================
  static const String supportEmail = 'nogalgami@gmail.com';
  static const String privacyPolicyUrl = 'https://focusflowhq.github.io/studymate-legal/privacy';
  static const String termsOfServiceUrl = 'https://focusflowhq.github.io/studymate-legal/terms';
  static const String websiteUrl = 'https://focusflowhq.github.io/studymate-legal';
  static const String githubUrl = 'https://github.com/FocusFlowHQ/studymate-legal';

  // ============================================
  // APP STORE / PLAY STORE
  // ============================================
  // Placeholder - update after publishing to Play Store
  static const String playStoreUrl = 'https://play.google.com/store/apps/details?id=com.focusflowhq.studymate';
  static const String appStoreUrl = 'https://apps.apple.com/app/idXXXXXXXXXX';
}