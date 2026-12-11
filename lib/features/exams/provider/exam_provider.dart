import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../model/exam_hive_model.dart';
import '../model/exam_model.dart';
import '../../../core/constants/app_config.dart';
import '../../../core/services/notification_service.dart';

final examProvider =
StateNotifierProvider<ExamNotifier, List<ExamModel>>(
  (ref) => ExamNotifier(),
);

class ExamNotifier extends StateNotifier<List<ExamModel>> {
  ExamNotifier() : super([]) {
    loadExams();
  }

  final Box box = Hive.box('exam_box');

  Future<void> loadExams() async {
    final saved = box.get('exams');

    if (saved == null) {
      state = [];
      return;
    }

    final exams = (saved as List)
        .map(
          (e) => ExamModel(
            id: e.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
            subjectName: e.subjectName,
            examDate: e.examDate,
            note: e.note,
          ),
    )
        .toList();

    exams.sort((a, b) => a.examDate.compareTo(b.examDate));

    state = exams;
  }

  Future<void> saveExams() async {
    final exams = state
        .map(
          (e) => ExamHiveModel(
            id: e.id,
            subjectName: e.subjectName,
            examDate: e.examDate,
            note: e.note,
          ),
    )
        .toList();

    await box.put('exams', exams);
  }

  Future<void> addExam(ExamModel exam) async {
    // Check free tier limit
    if (!AppConfig.enablePremium && state.length >= AppConfig.maxFreeExams) {
      throw Exception('Free tier limit reached. Upgrade to add more exams.');
    }

    final updated = [...state, exam];
    updated.sort((a, b) => a.examDate.compareTo(b.examDate));
    state = updated;
    await saveExams();

    if (AppConfig.enableNotifications) {
      await NotificationService.scheduleExamReminder(
        examId: exam.id,
        subject: exam.subjectName,
        examDate: exam.examDate,
      );
    }
  }

  Future<void> updateExam(int index, ExamModel exam) async {
    final updated = [...state];
    await NotificationService.cancelExamReminder(updated[index].id);
    updated[index] = exam;
    updated.sort((a, b) => a.examDate.compareTo(b.examDate));
    state = updated;
    await saveExams();

    if (AppConfig.enableNotifications) {
      await NotificationService.scheduleExamReminder(
        examId: exam.id,
        subject: exam.subjectName,
        examDate: exam.examDate,
      );
    }
  }

  Future<void> deleteExam(int index) async {
    final updated = [...state];
    await NotificationService.cancelExamReminder(updated[index].id);
    updated.removeAt(index);
    state = updated;
    await saveExams();
  }

  List<ExamModel> getUpcomingExams({int limit = 3}) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return state
        .where((exam) {
          final examDay = DateTime(exam.examDate.year, exam.examDate.month, exam.examDate.day);
          return !examDay.isBefore(today);
        })
        .take(limit)
        .toList();
  }

  int getExamCount() => state.length;
}