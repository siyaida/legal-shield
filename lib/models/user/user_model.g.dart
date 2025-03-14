// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      createdAt: const TimestampSerializer().fromJson(json['createdAt']),
      subscriptionDate:
          const TimestampSerializer().fromJson(json['subscriptionDate']),
      id: json['id'] as String?,
      displayName: json['displayName'] as String?,
      phone: json['phone'] as String?,
      photoURL: json['photoURL'] as String?,
      deviceToken: json['deviceToken'] as String?,
      provider: json['provider'] as String?,
      phoneCountryCode: json['phoneCountryCode'] as String?,
      blocked: json['blocked'] as bool? ?? false,
      hasConsultation: json['hasConsultation'] as bool? ?? false,
      languageCode: json['languageCode'] as String? ?? LanguageEnum.arabic,
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'createdAt': const TimestampSerializer().toJson(instance.createdAt),
      'subscriptionDate':
          const TimestampSerializer().toJson(instance.subscriptionDate),
      'id': instance.id,
      'displayName': instance.displayName,
      'phone': instance.phone,
      'photoURL': instance.photoURL,
      'deviceToken': instance.deviceToken,
      'provider': instance.provider,
      'phoneCountryCode': instance.phoneCountryCode,
      'blocked': instance.blocked,
      'hasConsultation': instance.hasConsultation,
      'languageCode': instance.languageCode,
    };

_$LightUserModelImpl _$$LightUserModelImplFromJson(Map<String, dynamic> json) =>
    _$LightUserModelImpl(
      id: json['id'] as String?,
      displayName: json['displayName'] as String?,
    );

Map<String, dynamic> _$$LightUserModelImplToJson(
        _$LightUserModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'displayName': instance.displayName,
    };
