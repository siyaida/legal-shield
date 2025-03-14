import 'package:freezed_annotation/freezed_annotation.dart';

import '../../helper/time_stamp_serializer.dart';

part 'residence_model.freezed.dart';
part 'residence_model.g.dart';

@unfreezed
class ResidenceModel with _$ResidenceModel {
  factory ResidenceModel({
    @TimestampSerializer() DateTime? createdAt,
    String? id,
    String? displayName,
    String? number,
  }) = _ResidenceModel;

  factory ResidenceModel.fromJson(Map<String, dynamic> json) => _$ResidenceModelFromJson(json);
}
