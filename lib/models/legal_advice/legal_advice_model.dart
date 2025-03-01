import 'package:freezed_annotation/freezed_annotation.dart';

import '../../helper/time_stamp_serializer.dart';
import '../../helper/ui_helper.dart';

part 'legal_advice_model.freezed.dart';
part 'legal_advice_model.g.dart';

@unfreezed
class LegalAdviceModel with _$LegalAdviceModel {
  factory LegalAdviceModel({
    String? id,
    @TimestampSerializer() createdAt,
    String? contentEn,
    String? contentAr,
  }) = _LegalAdviceModel;

  factory LegalAdviceModel.fromJson(Map<String, dynamic> json) => _$LegalAdviceModelFromJson(json);

  LegalAdviceModel._();

  String get content {
    return UiHelper.translate(
      textEN: contentEn,
      textAR: contentAr,
    );
  }
}
