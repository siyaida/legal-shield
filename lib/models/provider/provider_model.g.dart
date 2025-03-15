// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'provider_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProviderModelImpl _$$ProviderModelImplFromJson(Map<String, dynamic> json) =>
    _$ProviderModelImpl(
      createdAt: const TimestampSerializer().fromJson(json['createdAt']),
      id: json['id'] as String?,
      nameEn: json['nameEn'] as String?,
      nameAr: json['nameAr'] as String?,
      descriptionEn: json['descriptionEn'] as String?,
      descriptionAr: json['descriptionAr'] as String?,
      thumbnail: json['thumbnail'] as String?,
      vlogImageURL: json['vlogImageURL'] as String?,
      state: json['state'] == null
          ? null
          : LightStateModel.fromJson(json['state'] as Map<String, dynamic>),
      city: json['city'] == null
          ? null
          : LightCityModel.fromJson(json['city'] as Map<String, dynamic>),
      fileName: json['fileName'] as String?,
      images:
          (json['images'] as List<dynamic>?)?.map((e) => e as String).toList(),
      geo: json['geo'] == null
          ? null
          : GeoModel.fromJson(json['geo'] as Map<String, dynamic>),
      type: json['type'] as String?,
      phoneCountryCode:
          json['phoneCountryCode'] as String? ?? kFallBackCountryCode,
      phoneNum: json['phoneNum'] as String?,
    );

Map<String, dynamic> _$$ProviderModelImplToJson(_$ProviderModelImpl instance) =>
    <String, dynamic>{
      'createdAt': const TimestampSerializer().toJson(instance.createdAt),
      'id': instance.id,
      'nameEn': instance.nameEn,
      'nameAr': instance.nameAr,
      'descriptionEn': instance.descriptionEn,
      'descriptionAr': instance.descriptionAr,
      'thumbnail': instance.thumbnail,
      'vlogImageURL': instance.vlogImageURL,
      'state': instance.state?.toJson(),
      'city': instance.city?.toJson(),
      'fileName': instance.fileName,
      'images': instance.images,
      'geo': instance.geo?.toJson(),
      'type': instance.type,
      'phoneCountryCode': instance.phoneCountryCode,
      'phoneNum': instance.phoneNum,
    };

_$LightProviderModelImpl _$$LightProviderModelImplFromJson(
        Map<String, dynamic> json) =>
    _$LightProviderModelImpl(
      id: json['id'] as String?,
      nameEn: json['nameEn'] as String?,
      nameAr: json['nameAr'] as String?,
      thumbnail: json['thumbnail'] as String?,
      categoryIds: (json['categoryIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      isVerified: json['isVerified'] as bool? ?? false,
    );

Map<String, dynamic> _$$LightProviderModelImplToJson(
        _$LightProviderModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nameEn': instance.nameEn,
      'nameAr': instance.nameAr,
      'thumbnail': instance.thumbnail,
      'categoryIds': instance.categoryIds,
      'isVerified': instance.isVerified,
    };
