// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'governmental_service_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GovernmentalServiceModelImpl _$$GovernmentalServiceModelImplFromJson(
        Map<String, dynamic> json) =>
    _$GovernmentalServiceModelImpl(
      createdAt: const TimestampSerializer().fromJson(json['createdAt']),
      id: json['id'] as String?,
      nameEn: json['nameEn'] as String?,
      nameAr: json['nameAr'] as String?,
      descriptionEn: json['descriptionEn'] as String?,
      descriptionAr: json['descriptionAr'] as String?,
      valueEn: json['valueEn'] as String?,
      valueAr: json['valueAr'] as String?,
      issuingEn: json['issuingEn'] as String?,
      issuingAr: json['issuingAr'] as String?,
      targetEn: json['targetEn'] as String?,
      targetAr: json['targetAr'] as String?,
      link: json['link'] as String?,
      imageURL: json['imageURL'] as String?,
    );

Map<String, dynamic> _$$GovernmentalServiceModelImplToJson(
        _$GovernmentalServiceModelImpl instance) =>
    <String, dynamic>{
      'createdAt': const TimestampSerializer().toJson(instance.createdAt),
      'id': instance.id,
      'nameEn': instance.nameEn,
      'nameAr': instance.nameAr,
      'descriptionEn': instance.descriptionEn,
      'descriptionAr': instance.descriptionAr,
      'valueEn': instance.valueEn,
      'valueAr': instance.valueAr,
      'issuingEn': instance.issuingEn,
      'issuingAr': instance.issuingAr,
      'targetEn': instance.targetEn,
      'targetAr': instance.targetAr,
      'link': instance.link,
      'imageURL': instance.imageURL,
    };
