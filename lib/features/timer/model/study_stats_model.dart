import 'package:freezed_annotation/freezed_annotation.dart';

part 'study_stats_model.freezed.dart';
part 'study_stats_model.g.dart';

@freezed
class StudyStatsModel with _$StudyStatsModel {
  const factory StudyStatsModel({
    required int totalFocusMinutes,
    required int completedSessions,
    required int currentStreak,
    required int bestStreak,
    required int todayFocusMinutes,
    required int weeklyFocusMinutes,
    required double averageDailyMinutes,
    String? lastStudyDate,
  }) = _StudyStatsModel;

  factory StudyStatsModel.fromJson(Map<String, dynamic> json) =>
      _$StudyStatsModelFromJson(json);
}