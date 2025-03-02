// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ChatMessageModelImpl _$$ChatMessageModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ChatMessageModelImpl(
      createTime: const TimestampSerializer().fromJson(json['createTime']),
      id: json['id'] as String? ?? '',
      msg: json['msg'] as String? ?? '',
      senderId: json['senderId'] as String? ?? '',
    );

Map<String, dynamic> _$$ChatMessageModelImplToJson(
        _$ChatMessageModelImpl instance) =>
    <String, dynamic>{
      'createTime': const TimestampSerializer().toJson(instance.createTime),
      'id': instance.id,
      'msg': instance.msg,
      'senderId': instance.senderId,
    };
