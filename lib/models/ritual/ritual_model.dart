import 'package:freezed_annotation/freezed_annotation.dart';

import '../../helper/time_stamp_serializer.dart';
import '../../helper/ui_helper.dart';

part 'ritual_model.freezed.dart';
part 'ritual_model.g.dart';

@unfreezed
class RitualModel with _$RitualModel {
  factory RitualModel({
    String? id,
    @TimestampSerializer() createdAt,
    String? titleEn,
    String? titleAr,
    String? contentEn,
    String? contentAr,
    String? videoURL,
    @Default(0) int order,
    @Default(false) bool pauseVideo,
  }) = _RitualModel;

  factory RitualModel.fromJson(Map<String, dynamic> json) => _$RitualModelFromJson(json);

  RitualModel._();

  String get title {
    return UiHelper.translate(
      textEN: titleEn,
      textAR: titleAr,
    );
  }

  String get content {
    return UiHelper.translate(
      textEN: contentEn,
      textAR: contentAr,
    );
  }
}
