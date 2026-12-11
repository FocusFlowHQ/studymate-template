import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import '../../../core/constants/app_config.dart';

final cgpaProvider =
  FutureProvider<Map<String, dynamic>>((ref) async {
    final box = Hive.box('semester_box');

    double totalCredits = 0;
    double totalPoints = 0;

    List<Map<String, dynamic>> semesterData = [];

    // Use AppConfig's min/max semesters (or default 1-8 if not set)
    int minSem = AppConfig.minSemesters;
    int maxSem = AppConfig.maxSemesters;
    // Use AppConfig ranges, fallback to 1-8 if not configured
    if (maxSem == 0 || maxSem > 10) {
      minSem = 1;
      maxSem = 8;
    }
    // Use a simple loop instead of range operator
    final semestersToCheck = List<int>.generate(maxSem - minSem + 1, (i) => minSem + i);

    for (int sem = minSem; sem <= maxSem; sem++) {
      final saved = box.get('sem_$sem');

      if (saved == null || (saved as List).isEmpty) {
        continue;
      }

      double semCredits = 0;
      double semPoints = 0;

      for (final subject in saved) {
        final credits = (subject.credits as num).toDouble();
        final gradePoint = (subject.gradePoint as num).toDouble();

        semCredits += credits;
        semPoints += credits * gradePoint;
      }

      final sgpa = semCredits == 0 ? 0 : semPoints / semCredits;

      semesterData.add(
        {
          'semester': sem,
          'sgpa': sgpa,
        },
      );

      totalCredits += semCredits;
      totalPoints += semPoints;
    }

    final cgpa = totalCredits == 0 ? 0 : totalPoints / totalCredits;

    return {
      'cgpa': cgpa,
      'semesters': semesterData,
      'totalCredits': totalCredits,
      'totalPoints': totalPoints,
    };
  });