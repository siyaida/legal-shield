import 'package:freezed_annotation/freezed_annotation.dart';

import '../../helper/time_stamp_serializer.dart';
import '../../utils/app_constants.dart';

part 'faq_model.freezed.dart';
part 'faq_model.g.dart';

@unfreezed
class FaqModel with _$FaqModel {
  factory FaqModel({
    String? id,
    @TimestampSerializer() createdAt,
    String? questionEn,
    String? questionAr,
    String? answerEn,
    String? answerAr,
    @Default(kOrder) int order,
  }) = _FaqModel;

  factory FaqModel.fromJson(Map<String, dynamic> json) => _$FaqModelFromJson(json);
}
