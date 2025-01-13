// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'faq_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FaqModelImpl _$$FaqModelImplFromJson(Map<String, dynamic> json) =>
    _$FaqModelImpl(
      id: json['id'] as String?,
      createdAt: json['createdAt'],
      questionEn: json['questionEn'] as String?,
      questionAr: json['questionAr'] as String?,
      answerEn: json['answerEn'] as String?,
      answerAr: json['answerAr'] as String?,
      order: (json['order'] as num?)?.toInt() ?? kOrder,
    );

Map<String, dynamic> _$$FaqModelImplToJson(_$FaqModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': instance.createdAt,
      'questionEn': instance.questionEn,
      'questionAr': instance.questionAr,
      'answerEn': instance.answerEn,
      'answerAr': instance.answerAr,
      'order': instance.order,
    };
