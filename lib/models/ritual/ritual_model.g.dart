// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ritual_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RitualModelImpl _$$RitualModelImplFromJson(Map<String, dynamic> json) =>
    _$RitualModelImpl(
      id: json['id'] as String?,
      createdAt: json['createdAt'],
      titleEn: json['titleEn'] as String?,
      titleAr: json['titleAr'] as String?,
      contentEn: json['contentEn'] as String?,
      contentAr: json['contentAr'] as String?,
      videoURL: json['videoURL'] as String?,
      order: (json['order'] as num?)?.toInt() ?? 0,
      pauseVideo: json['pauseVideo'] as bool? ?? false,
    );

Map<String, dynamic> _$$RitualModelImplToJson(_$RitualModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': instance.createdAt,
      'titleEn': instance.titleEn,
      'titleAr': instance.titleAr,
      'contentEn': instance.contentEn,
      'contentAr': instance.contentAr,
      'videoURL': instance.videoURL,
      'order': instance.order,
      'pauseVideo': instance.pauseVideo,
    };
