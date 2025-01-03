// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MessageModelImpl _$$MessageModelImplFromJson(Map<String, dynamic> json) =>
    _$MessageModelImpl(
      createTime: const TimestampSerializer().fromJson(json['createTime']),
      id: json['id'] as String?,
      prompt: json['prompt'] as String?,
      response: json['response'] as String?,
    );

Map<String, dynamic> _$$MessageModelImplToJson(_$MessageModelImpl instance) =>
    <String, dynamic>{
      'createTime': const TimestampSerializer().toJson(instance.createTime),
      'id': instance.id,
      'prompt': instance.prompt,
      'response': instance.response,
    };
