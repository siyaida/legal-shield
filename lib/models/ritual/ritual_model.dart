import 'package:freezed_annotation/freezed_annotation.dart';

import '../../helper/time_stamp_serializer.dart';
import '../../utils/app_constants.dart';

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
    @Default(kOrder) int order,
  }) = _RitualModel;

  factory RitualModel.fromJson(Map<String, dynamic> json) => _$RitualModelFromJson(json);
}
