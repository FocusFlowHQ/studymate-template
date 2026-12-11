import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../cgpa/provider/cgpa_provider.dart';
import '../../exams/provider/exam_provider.dart';
import '../../notes/provider/category_provider.dart';
import '../../notes/provider/notes_provider.dart';
import '../../sgpa/provider/sgpa_provider.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/premium/premium_provider.dart';
import '../../../core/constants/app_config.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/widgets/banner_ad_widget.dart';
import '../screen/upgrade_screen.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  String _appVersion = '';

  @override
  void initState() {
    super.initState();
    _loadVersion();
  }

  Future<void> _loadVersion() async {
    final packageInfo = await PackageInfo.fromPlatform();
    setState(() {
      _appVersion = 'v${packageInfo.version}+${packageInfo.buildNumber}';
    });
  }

  Future<bool> _confirmAction({
    required String title,
    required String message,
    String buttonText = 'Clear',
  }) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: Text(buttonText)),
        ],
      ),
    );
    return confirm == true;
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _clearSgpaData() async {
    if (!await _confirmAction(title: 'Clear SGPA/CGPA Data?', message: 'This will delete all saved semester SGPA/CGPA data from this device.')) return;
    await Hive.box('semester_box').clear();
    ref.invalidate(sgpaProvider);
    ref.invalidate(cgpaProvider);
    _showMessage('SGPA/CGPA data cleared');
  }

  Future<void> _clearExamData() async {
    if (!await _confirmAction(title: 'Clear Exam Data?', message: 'This will delete all saved exams from this device.')) return;
    await Hive.box('exam_box').clear();
    ref.invalidate(examProvider);
    _showMessage('Exam data cleared');
  }

  Future<void> _clearNotesData() async {
    if (!await _confirmAction(title: 'Clear Notes Data?', message: 'This will delete all saved notes and custom categories from this device.')) return;
    await Hive.box('notes_box').clear();
    ref.invalidate(notesProvider);
    ref.invalidate(categoryProvider);
    _showMessage('Notes cleared successfully');
  }

  Future<void> _clearAllData() async {
    if (!await _confirmAction(title: 'Clear All Data?', message: 'This will delete SGPA data, exams, notes, categories, and settings from this device.', buttonText: 'Clear All')) return;
    await Hive.box('semester_box').clear();
    await Hive.box('exam_box').clear();
    await Hive.box('notes_box').clear();
    ref.invalidate(sgpaProvider);
    ref.invalidate(cgpaProvider);
    ref.invalidate(examProvider);
    ref.invalidate(notesProvider);
    ref.invalidate(categoryProvider);
    _showMessage('All app data cleared');
  }

  void _showPrivacyNote() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Privacy Note'),
        content: const Text(
          'Your SGPA data, exams, and notes are stored locally on your device. PDFs saved in Notes Vault are copied into private app storage and opened inside this app. No data is sent to external servers unless you enable cloud sync (coming soon).',
        ),
      ),
    );
  }

  void _showAboutApp() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('About App'),
        content: Text(
          '${AppStrings.appName} $_appVersion\n\n${AppStrings.appTagline}\n\nHelps students manage SGPA, CGPA, exam schedules, reminders, and study materials in one place.',
        ),
      ),
    );
  }

  void _showThemeDialog() {
    final currentTheme = ref.read(themeProvider);
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.phone_android),
              title: const Text(AppStrings.systemDefault),
              trailing: currentTheme == ThemeMode.system ? const Icon(Icons.check) : null,
              onTap: () {
                ref.read(themeProvider.notifier).setTheme(ThemeMode.system);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.light_mode),
              title: const Text(AppStrings.lightMode),
              trailing: currentTheme == ThemeMode.light ? const Icon(Icons.check) : null,
              onTap: () {
                ref.read(themeProvider.notifier).setTheme(ThemeMode.light);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.dark_mode),
              title: const Text(AppStrings.darkMode),
              trailing: currentTheme == ThemeMode.dark ? const Icon(Icons.check) : null,
              onTap: () {
                ref.read(themeProvider.notifier).setTheme(ThemeMode.dark);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeProvider);
    final isPremium = ref.watch(premiumProvider).isActive;
    final colorScheme = Theme.of(context).colorScheme;
    final primaryColor = colorScheme.primary;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(title: Text(AppStrings.profileTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Profile Header
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [primaryColor, primaryColor.withOpacity(0.8)]),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(blurRadius: 18, offset: const Offset(0, 8), color: primaryColor.withOpacity(0.25)),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white.withOpacity(0.35), width: 2),
                    ),
                    child: CircleAvatar(
                      radius: 32,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.school, size: 34, color: primaryColor),
                    ),
                  ),
                  const SizedBox(width: 18),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(AppStrings.appName, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                            const SizedBox(width: 8),
                            if (isPremium)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                                child: Text('PRO', style: TextStyle(color: primaryColor, fontSize: 10, fontWeight: FontWeight.bold)),
                              ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(AppStrings.appTagline, style: const TextStyle(color: Colors.white70)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            _sectionTitle(AppStrings.settings, colorScheme),

            // Theme
            _settingsTile(
              icon: Icons.dark_mode,
              title: AppStrings.appearance,
              subtitle: themeMode == ThemeMode.light
                  ? AppStrings.lightMode
                  : themeMode == ThemeMode.dark
                      ? AppStrings.darkMode
                      : AppStrings.systemDefault,
              onTap: _showThemeDialog,
              colorScheme: colorScheme,
              primaryColor: primaryColor,
            ),

            // Notifications
            _settingsTile(
              icon: Icons.notifications,
              title: AppStrings.notifications,
              subtitle: AppStrings.examReminders,
              onTap: () => _showMessage('Notification settings coming soon'),
              colorScheme: colorScheme,
              primaryColor: primaryColor,
            ),

            // Premium
            if (!isPremium && AppConfig.enablePremium)
              _settingsTile(
                icon: Icons.workspace_premium,
                title: AppStrings.upgradeTitle,
                subtitle: AppStrings.upgradeSubtitle,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const UpgradeScreen())),
                colorScheme: colorScheme,
                primaryColor: primaryColor,
              ),

            const SizedBox(height: 16),
            _sectionTitle(AppStrings.dataManagement, colorScheme),

            _settingsTile(
              icon: Icons.calculate,
              title: 'Clear SGPA/CGPA Data',
              subtitle: 'Delete saved semester results',
              onTap: _clearSgpaData,
              colorScheme: colorScheme,
              primaryColor: primaryColor,
            ),
            _settingsTile(
              icon: Icons.calendar_month,
              title: 'Clear Exam Data',
              subtitle: 'Delete saved exams',
              onTap: _clearExamData,
              colorScheme: colorScheme,
              primaryColor: primaryColor,
            ),
            _settingsTile(
              icon: Icons.folder,
              title: 'Clear Notes Data',
              subtitle: 'Delete saved notes and categories',
              onTap: _clearNotesData,
              colorScheme: colorScheme,
              primaryColor: primaryColor,
            ),
            _settingsTile(
              icon: Icons.delete_forever,
              title: 'Clear All Data',
              subtitle: 'Reset the app on this device',
              onTap: _clearAllData,
              colorScheme: colorScheme,
              primaryColor: primaryColor,
              danger: true,
            ),

            const SizedBox(height: 16),
            _sectionTitle(AppStrings.about, colorScheme),

            _settingsTile(
              icon: Icons.privacy_tip,
              title: AppStrings.privacyPolicy,
              subtitle: 'How your data is stored',
              onTap: () => _launchUrl(AppConfig.privacyPolicyUrl),
              colorScheme: colorScheme,
              primaryColor: primaryColor,
            ),
            _settingsTile(
              icon: Icons.info_outline,
              title: AppStrings.about,
              subtitle: AppStrings.appTagline,
              onTap: _showAboutApp,
              colorScheme: colorScheme,
              primaryColor: primaryColor,
            ),
            _settingsTile(
              icon: Icons.star,
              title: AppStrings.rateApp,
              subtitle: 'Support us with a review',
              onTap: () => _launchUrl(AppConfig.playStoreUrl),
              colorScheme: colorScheme,
              primaryColor: primaryColor,
            ),
            _settingsTile(
              icon: Icons.share,
              title: AppStrings.shareApp,
              subtitle: 'Share with friends',
              onTap: () => _showMessage('Share functionality coming soon'),
              colorScheme: colorScheme,
              primaryColor: primaryColor,
            ),
            _settingsTile(
              icon: Icons.email,
              title: AppStrings.contactSupport,
              subtitle: 'Email: ${AppConfig.supportEmail}',
              onTap: () => _launchUrl('mailto:${AppConfig.supportEmail}'),
              colorScheme: colorScheme,
              primaryColor: primaryColor,
            ),

            const SizedBox(height: 16),
            if (AppConfig.enableAds) const BannerAdWidget(),
            const SizedBox(height: 20),

            Center(
              child: Text(
                '${AppStrings.appName} $_appVersion',
                style: TextStyle(color: colorScheme.onSurface.withOpacity(0.4), fontSize: 12),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title, ColorScheme colorScheme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 8),
      child: Text(
        title,
        style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: colorScheme.onSurface),
      ),
    );
  }

  Widget _settingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required ColorScheme colorScheme,
    required Color primaryColor,
    bool danger = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(blurRadius: 10, offset: const Offset(0, 5), color: colorScheme.onSurface.withOpacity(0.04)),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
        onTap: onTap,
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: (danger ? Colors.red : primaryColor).withOpacity(0.12),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: danger ? Colors.red : primaryColor),
        ),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: danger ? Colors.red : colorScheme.onSurface)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(subtitle, style: TextStyle(color: colorScheme.onSurface.withOpacity(0.65))),
        ),
        trailing: Icon(Icons.chevron_right, color: colorScheme.onSurface.withOpacity(0.45)),
      ),
    );
  }
}