import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../provider/cgpa_provider.dart';
import '../widgets/semester_cgpa_tile.dart';
import '../../../core/constants/app_strings.dart';

class CgpaScreen extends ConsumerWidget {
  const CgpaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cgpaData = ref.watch(cgpaProvider);
    final colorScheme = Theme.of(context).colorScheme;
    final primaryColor = colorScheme.primary;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(title: Text(AppStrings.cgpaTitle)),
      body: SafeArea(
        child: cgpaData.when(
          data: (data) {
            final cgpa = (data['cgpa'] as num?)?.toDouble() ?? 0.0;
            final semesters = (data['semesters'] as List?) ?? [];
            final totalCredits = (data['totalCredits'] as num?)?.toDouble() ?? 0.0;
            final totalPoints = (data['totalPoints'] as num?)?.toDouble() ?? 0.0;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [primaryColor, primaryColor.withOpacity(0.8)],
                      ),
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 18,
                          offset: const Offset(0, 8),
                          color: primaryColor.withOpacity(0.25),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Text(
                          AppStrings.yourCGPA,
                          style: TextStyle(
                            color: colorScheme.onPrimary.withOpacity(0.8),
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          cgpa.toStringAsFixed(2),
                          style: TextStyle(
                            fontSize: 46,
                            color: colorScheme.onPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Based on ${semesters.length} saved semester${semesters.length == 1 ? '' : 's'}',
                          style: TextStyle(
                            color: colorScheme.onPrimary.withOpacity(0.8),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _statTile(
                              icon: Icons.menu_book,
                              title: 'Total Credits',
                              value: totalCredits.toStringAsFixed(1),
                              color: colorScheme.onPrimary,
                            ),
                            _statTile(
                              icon: Icons.calculate,
                              title: 'Total Points',
                              value: totalPoints.toStringAsFixed(1),
                              color: colorScheme.onPrimary,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  Text(
                    'Semester Breakdown',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSurface,
                    ),
                  ),

                  const SizedBox(height: 16),

                  if (semesters.isEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardTheme.color,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Text(
                        'No semester data saved yet.\nGo to Grades tab and save semesters to see CGPA.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: colorScheme.onSurface.withOpacity(0.65),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    )
                  else
                    ...semesters.map(
                          (e) => SemesterCgpaTile(
                        semester: e['semester'],
                        sgpa: (e['sgpa'] as num?)?.toDouble() ?? 0.0,
                      ),
                    ),
                ],
              ),
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, s) => Center(
            child: Text(
              e.toString(),
              style: TextStyle(color: colorScheme.onSurface),
            ),
          ),
        ),
      ),
    );
  }

  Widget _statTile({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Icon(icon, size: 24, color: color.withOpacity(0.8)),
        const SizedBox(height: 4),
        Text(
          title,
          style: TextStyle(color: color.withOpacity(0.7), fontSize: 12),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ],
    );
  }
}