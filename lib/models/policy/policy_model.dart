import 'package:freezed_annotation/freezed_annotation.dart';

import '../../helper/ui_helper.dart';

part 'policy_model.freezed.dart';
part 'policy_model.g.dart';

@unfreezed
class PolicyModel with _$PolicyModel {
  factory PolicyModel({
    String? id,
    String? contentEn,
    String? contentAr,
    String? titleEn,
    String? titleAr,
    String? contentUr,
    String? contentFr,
    String? contentTr,
    String? contentFa,
    String? titleUr,
    String? titleFr,
    String? titleTr,
    String? titleFa,
  }) = _PolicyModel;

  factory PolicyModel.fromJson(Map<String, dynamic> json) => _$PolicyModelFromJson(json);

  PolicyModel._();

  String get title {
    return UiHelper.translate(
      textEN: titleEn,
      textAR: titleAr,
    );
  }
}
