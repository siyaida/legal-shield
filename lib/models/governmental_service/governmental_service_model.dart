import 'package:freezed_annotation/freezed_annotation.dart';

import '../../helper/time_stamp_serializer.dart';
import '../../helper/ui_helper.dart';

part 'governmental_service_model.freezed.dart';
part 'governmental_service_model.g.dart';

@unfreezed
class GovernmentalServiceModel with _$GovernmentalServiceModel {
  factory GovernmentalServiceModel({
    @TimestampSerializer() DateTime? createdAt,
    String? id,
    String? nameEn,
    String? nameAr,
    String? descriptionEn,
    String? descriptionAr,
    String? valueEn,
    String? valueAr,
    String? issuingEn,
    String? issuingAr,
    String? targetEn,
    String? targetAr,
    String? link,
    String? imageURL,
  }) = _GovernmentalServiceModel;

  factory GovernmentalServiceModel.fromJson(Map<String, dynamic> json) => _$GovernmentalServiceModelFromJson(json);

  GovernmentalServiceModel._();

  String get name {
    return UiHelper.translate(
      textEN: nameEn,
      textAR: nameAr,
    );
  }

  String get description {
    return UiHelper.translate(
      textEN: descriptionEn,
      textAR: descriptionAr,
    );
  }

  String get issuing {
    return UiHelper.translate(
      textEN: issuingEn,
      textAR: issuingAr,
    );
  }

  String get target {
    return UiHelper.translate(
      textEN: targetEn,
      textAR: targetAr,
    );
  }

  String get value {
    return UiHelper.translate(
      textEN: valueEn,
      textAR: valueAr,
    );
  }
}
