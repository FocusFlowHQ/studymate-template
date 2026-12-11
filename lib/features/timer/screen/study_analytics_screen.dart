import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../provider/study_stats_provider.dart';
import '../../../core/constants/app_strings.dart';

class StudyAnalyticsScreen extends ConsumerWidget {
  const StudyAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(studyStatsProvider);
    final colorScheme = Theme.of(context).colorScheme;
    final primaryColor = colorScheme.primary;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(title: Text(AppStrings.analyticsTitle)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(26),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [primaryColor, primaryColor.withOpacity(0.8)]),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(blurRadius: 18, offset: const Offset(0, 8), color: primaryColor.withOpacity(0.25)),
                ],
              ),
              child: Column(
                children: [
                  Text(AppStrings.totalFocusTime, style: TextStyle(color: colorScheme.onPrimary.withOpacity(0.8), fontSize: 16)),
                  const SizedBox(height: 8),
                  Text('${stats.totalFocusMinutes} min', style: TextStyle(color: colorScheme.onPrimary, fontSize: 42, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text('Keep building your study habit', style: TextStyle(color: colorScheme.onPrimary.withOpacity(0.8))),
                ],
              ),
            ),
            const SizedBox(height: 22),
            _buildStatCard(context, AppStrings.completedSessions, '${stats.completedSessions}', Icons.check_circle, Colors.green),
            _buildStatCard(context, AppStrings.completedSessions, '${stats.currentStreak} days', Icons.local_fire_department, Colors.orange),
            _buildStatCard(context, 'Today', '${stats.todayFocusMinutes} min', Icons.today, Colors.blue),
            _buildStatCard(context, 'This Week', '${stats.weeklyFocusMinutes} min', Icons.calendar_month, Colors.purple),
            _buildStatCard(context, 'Best Streak', '${stats.bestStreak} days', Icons.local_fire_department, Colors.red),
            _buildStatCard(context, 'Average Session', '${stats.averageDailyMinutes.toStringAsFixed(1)} min', Icons.bar_chart, Colors.teal),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, String title, String value, IconData icon, Color color) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(blurRadius: 12, offset: const Offset(0, 6), color: colorScheme.onSurface.withOpacity(0.05))],
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 28, backgroundColor: color.withOpacity(0.12), child: Icon(icon, color: color)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(color: colorScheme.onSurface.withOpacity(0.65), fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: colorScheme.onSurface)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}