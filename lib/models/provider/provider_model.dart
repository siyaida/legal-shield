import 'package:freezed_annotation/freezed_annotation.dart';

import '../../helper/time_stamp_serializer.dart';
import '../../utils/app_constants.dart';
import '../city/city_model.dart';
import '../geo/geo_model.dart';
import '../state/state_model.dart';

part 'provider_model.freezed.dart';
part 'provider_model.g.dart';

@unfreezed
class ProviderModel with _$ProviderModel {
  factory ProviderModel({
    @TimestampSerializer() DateTime? createdAt,
    String? id,
    String? nameEn,
    String? nameAr,
    String? descriptionEn,
    String? descriptionAr,
    String? thumbnail,
    String? vlogImageURL,
    LightStateModel? state,
    LightCityModel? city,
    String? fileName,
    List<String>? images,
    GeoModel? geo,
    String? type,
    @Default(kFallBackCountryCode) String phoneCountryCode,
    String? phoneNum,
  }) = _ProviderModel;

  factory ProviderModel.fromJson(Map<String, dynamic> json) => _$ProviderModelFromJson(json);
}

@unfreezed
class LightProviderModel with _$LightProviderModel {
  factory LightProviderModel({
    String? id,
    String? nameEn,
    String? nameAr,
    String? thumbnail,
    @Default([]) List<String> categoryIds,
    @Default(false) bool isVerified,
  }) = _LightProviderModel;

  factory LightProviderModel.fromJson(Map<String, dynamic> json) => _$LightProviderModelFromJson(json);
}
