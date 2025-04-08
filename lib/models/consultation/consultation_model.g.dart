// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'consultation_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ConsultationModelImpl _$$ConsultationModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ConsultationModelImpl(
      createdAt: const TimestampSerializer().fromJson(json['createdAt']),
      id: json['id'] as String?,
      user: json['user'] == null
          ? null
          : LightUserModel.fromJson(json['user'] as Map<String, dynamic>),
      admin: json['admin'] == null
          ? null
          : LightUserModel.fromJson(json['admin'] as Map<String, dynamic>),
      status: json['status'] as String? ?? "PENDING",
      attorneyId: json['attorneyId'] as String? ?? '',
      adminInChat: json['adminInChat'] as bool? ?? false,
      clientInChat: json['clientInChat'] as bool? ?? false,
      unreadCount: (json['unreadCount'] as num?)?.toInt() ?? 0,
      lastClientMsg: json['lastClientMsg'] as String?,
      lastAdminMsg: json['lastAdminMsg'] as String?,
      clientDeviceToken: json['clientDeviceToken'] as String?,
      adminDeviceToken: json['adminDeviceToken'] as String?,
      lastClientMsgTime:
          const TimestampSerializer().fromJson(json['lastClientMsgTime']),
    );

Map<String, dynamic> _$$ConsultationModelImplToJson(
        _$ConsultationModelImpl instance) =>
    <String, dynamic>{
      'createdAt': const TimestampSerializer().toJson(instance.createdAt),
      'id': instance.id,
      'user': instance.user?.toJson(),
      'admin': instance.admin?.toJson(),
      'status': instance.status,
      'attorneyId': instance.attorneyId,
      'adminInChat': instance.adminInChat,
      'clientInChat': instance.clientInChat,
      'unreadCount': instance.unreadCount,
      'lastClientMsg': instance.lastClientMsg,
      'lastAdminMsg': instance.lastAdminMsg,
      'clientDeviceToken': instance.clientDeviceToken,
      'adminDeviceToken': instance.adminDeviceToken,
      'lastClientMsgTime':
          const TimestampSerializer().toJson(instance.lastClientMsgTime),
    };
