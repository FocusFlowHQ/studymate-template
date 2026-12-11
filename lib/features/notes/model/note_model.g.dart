// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NoteModelImpl _$$NoteModelImplFromJson(Map<String, dynamic> json) =>
    _$NoteModelImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      subject: json['subject'] as String,
      semester: (json['semester'] as num).toInt(),
      category: json['category'] as String,
      privateFilePath: json['privateFilePath'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$NoteModelImplToJson(_$NoteModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'subject': instance.subject,
      'semester': instance.semester,
      'category': instance.category,
      'privateFilePath': instance.privateFilePath,
      'createdAt': instance.createdAt.toIso8601String(),
    };
