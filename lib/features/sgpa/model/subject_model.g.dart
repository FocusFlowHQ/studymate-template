// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subject_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubjectModelImpl _$$SubjectModelImplFromJson(Map<String, dynamic> json) =>
    _$SubjectModelImpl(
      subjectName: json['subjectName'] as String,
      credits: (json['credits'] as num).toDouble(),
      gradePoint: (json['gradePoint'] as num).toDouble(),
      grade: json['grade'] as String?,
    );

Map<String, dynamic> _$$SubjectModelImplToJson(_$SubjectModelImpl instance) =>
    <String, dynamic>{
      'subjectName': instance.subjectName,
      'credits': instance.credits,
      'gradePoint': instance.gradePoint,
      'grade': instance.grade,
    };
