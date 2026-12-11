import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ForceUpdateInfo {
  final bool updateRequired;
  final int minimumVersionCode;
  final int latestVersionCode;
  final String message;
  final String apkUrl;

  const ForceUpdateInfo({
    required this.updateRequired,
    required this.minimumVersionCode,
    required this.latestVersionCode,
    required this.message,
    required this.apkUrl,
  });

  bool get shouldForceUpdate => updateRequired;
}

class ForceUpdateService {
  // ============================================
  // CONFIGURE THIS FOR YOUR DEPLOYMENT
  // ============================================
  // Host a JSON file at this URL with the following structure:
  // {
  //   "latestVersionCode": 5,
  //   "minimumVersionCode": 3,
  //   "message": "Please update to continue using the app.",
  //   "apkUrl": "https://yourdomain.com/app-release.apk"
  // }
  //
  // For GitHub Pages: https://yourusername.github.io/yourrepo/app_config.json
  // For your own domain: https://yourdomain.com/app_config.json
  static const String _configUrl = 'https://yourdomain.com/app_config.json';

  static const String _cachedMinimumVersionKey = 'cached_minimum_version_code';
  static const String _cachedLatestVersionKey = 'cached_latest_version_code';
  static const String _cachedMessageKey = 'cached_update_message';
  static const String _cachedApkUrlKey = 'cached_update_apk_url';

  static Future<ForceUpdateInfo?> checkForUpdate() async {
    final packageInfo = await PackageInfo.fromPlatform();
    final currentBuild = int.tryParse(packageInfo.buildNumber) ?? 0;

    try {
      final uri = Uri.parse('$_configUrl?t=${DateTime.now().millisecondsSinceEpoch}');
      final response = await http.get(uri).timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;

        final latestVersionCode = _readInt(data['latestVersionCode']);
        final minimumVersionCode = _readInt(data['minimumVersionCode']);
        final message = data['message']?.toString() ?? 'Please update the app to continue.';
        final apkUrl = data['apkUrl']?.toString() ?? '';

        final prefs = await SharedPreferences.getInstance();
        await prefs.setInt(_cachedMinimumVersionKey, minimumVersionCode);
        await prefs.setInt(_cachedLatestVersionKey, latestVersionCode);
        await prefs.setString(_cachedMessageKey, message);
        await prefs.setString(_cachedApkUrlKey, apkUrl);

        return ForceUpdateInfo(
          updateRequired: currentBuild < minimumVersionCode,
          minimumVersionCode: minimumVersionCode,
          latestVersionCode: latestVersionCode,
          message: message,
          apkUrl: apkUrl,
        );
      }
    } catch (_) {
      // Network failure - fall back to cached config
    }

    return _checkCachedConfiguration(currentBuild);
  }

  static Future<ForceUpdateInfo?> _checkCachedConfiguration(int currentBuild) async {
    final prefs = await SharedPreferences.getInstance();
    final minimumVersionCode = prefs.getInt(_cachedMinimumVersionKey);

    if (minimumVersionCode == null) {
      return null; // No cached config, allow access
    }

    final latestVersionCode = prefs.getInt(_cachedLatestVersionKey) ?? minimumVersionCode;
    final message = prefs.getString(_cachedMessageKey) ?? 'Please update the app to continue.';
    final apkUrl = prefs.getString(_cachedApkUrlKey) ?? '';

    return ForceUpdateInfo(
      updateRequired: currentBuild < minimumVersionCode,
      minimumVersionCode: minimumVersionCode,
      latestVersionCode: latestVersionCode,
      message: message,
      apkUrl: apkUrl,
    );
  }

  static int _readInt(dynamic value) {
    if (value is int) return value;
    if (value is String) return int.tryParse(value) ?? 0;
    if (value is double) return value.toInt();
    return 0;
  }
}