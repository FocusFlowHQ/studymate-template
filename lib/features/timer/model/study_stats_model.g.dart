// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'study_stats_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StudyStatsModelImpl _$$StudyStatsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$StudyStatsModelImpl(
      totalFocusMinutes: (json['totalFocusMinutes'] as num).toInt(),
      completedSessions: (json['completedSessions'] as num).toInt(),
      currentStreak: (json['currentStreak'] as num).toInt(),
      bestStreak: (json['bestStreak'] as num).toInt(),
      todayFocusMinutes: (json['todayFocusMinutes'] as num).toInt(),
      weeklyFocusMinutes: (json['weeklyFocusMinutes'] as num).toInt(),
      averageDailyMinutes: (json['averageDailyMinutes'] as num).toDouble(),
      lastStudyDate: json['lastStudyDate'] as String?,
    );

Map<String, dynamic> _$$StudyStatsModelImplToJson(
        _$StudyStatsModelImpl instance) =>
    <String, dynamic>{
      'totalFocusMinutes': instance.totalFocusMinutes,
      'completedSessions': instance.completedSessions,
      'currentStreak': instance.currentStreak,
      'bestStreak': instance.bestStreak,
      'todayFocusMinutes': instance.todayFocusMinutes,
      'weeklyFocusMinutes': instance.weeklyFocusMinutes,
      'averageDailyMinutes': instance.averageDailyMinutes,
      'lastStudyDate': instance.lastStudyDate,
    };
