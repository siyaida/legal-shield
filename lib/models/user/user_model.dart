import 'package:freezed_annotation/freezed_annotation.dart';

import '../../helper/time_stamp_serializer.dart';
import '../../utils/enums.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@unfreezed
class UserModel with _$UserModel {
  factory UserModel({
    @TimestampSerializer() DateTime? createdAt,
    @TimestampSerializer() DateTime? subscriptionDate,
    String? id,
    String? displayName,
    String? phone,
    String? photoURL,
    String? deviceToken,
    String? provider,
    String? phoneCountryCode,
    @Default(false) bool blocked,
    @Default(false) bool hasConsultation,
    @Default(LanguageEnum.arabic) String languageCode,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);
}

@unfreezed
class LightUserModel with _$LightUserModel {
  factory LightUserModel({
    String? id,
    String? displayName,
  }) = _LightUserModel;

  factory LightUserModel.fromJson(Map<String, dynamic> json) => _$LightUserModelFromJson(json);
}
