import 'package:freezed_annotation/freezed_annotation.dart';

import '../../helper/time_stamp_serializer.dart';

part 'chat_message_model.freezed.dart';
part 'chat_message_model.g.dart';

@unfreezed
class ChatMessageModel with _$ChatMessageModel {
  factory ChatMessageModel({
    @TimestampSerializer() DateTime? createTime,
    @Default('') String id,
    @Default('') String msg,
    @Default('') String senderId,
  }) = _ChatMessageModel;

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) => _$ChatMessageModelFromJson(json);
}
