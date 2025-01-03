import 'package:freezed_annotation/freezed_annotation.dart';

import '../../helper/time_stamp_serializer.dart';

part 'message_model.freezed.dart';
part 'message_model.g.dart';

@unfreezed
class MessageModel with _$MessageModel {
  factory MessageModel({
    @TimestampSerializer() DateTime? createdAt,
    String? id,
    String? prompt,
    String? response,
    String? senderId,
  }) = _MessageModel;

  factory MessageModel.fromJson(Map<String, dynamic> json) => _$MessageModelFromJson(json);
}
