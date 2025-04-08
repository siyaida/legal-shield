import 'package:freezed_annotation/freezed_annotation.dart';

import '../../helper/time_stamp_serializer.dart';
import '../user/user_model.dart';

part 'consultation_model.freezed.dart';
part 'consultation_model.g.dart';

@unfreezed
class ConsultationModel with _$ConsultationModel {
  factory ConsultationModel({
    @TimestampSerializer() DateTime? createdAt,
    String? id,
    LightUserModel? user,
    LightUserModel? admin,
    @Default("PENDING") String status,
    @Default('') String attorneyId,
    @Default(false) bool adminInChat,
    @Default(false) bool clientInChat,
    @Default(0) int unreadCount,
    String? lastClientMsg,
    String? lastAdminMsg,
    String? clientDeviceToken,
    String? adminDeviceToken,
    @TimestampSerializer() DateTime? lastClientMsgTime,
  }) = _ConsultationModel;

  factory ConsultationModel.fromJson(Map<String, dynamic> json) =>
      _$ConsultationModelFromJson(json);
}
