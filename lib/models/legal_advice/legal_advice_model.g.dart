// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'legal_advice_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LegalAdviceModelImpl _$$LegalAdviceModelImplFromJson(
        Map<String, dynamic> json) =>
    _$LegalAdviceModelImpl(
      id: json['id'] as String?,
      createdAt: json['createdAt'],
      contentEn: json['contentEn'] as String?,
      contentAr: json['contentAr'] as String?,
    );

Map<String, dynamic> _$$LegalAdviceModelImplToJson(
        _$LegalAdviceModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': instance.createdAt,
      'contentEn': instance.contentEn,
      'contentAr': instance.contentAr,
    };
