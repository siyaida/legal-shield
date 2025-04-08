// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'consultation_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ConsultationModel _$ConsultationModelFromJson(Map<String, dynamic> json) {
  return _ConsultationModel.fromJson(json);
}

/// @nodoc
mixin _$ConsultationModel {
  @TimestampSerializer()
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @TimestampSerializer()
  set createdAt(DateTime? value) => throw _privateConstructorUsedError;
  String? get id => throw _privateConstructorUsedError;
  set id(String? value) => throw _privateConstructorUsedError;
  LightUserModel? get user => throw _privateConstructorUsedError;
  set user(LightUserModel? value) => throw _privateConstructorUsedError;
  LightUserModel? get admin => throw _privateConstructorUsedError;
  set admin(LightUserModel? value) => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  set status(String value) => throw _privateConstructorUsedError;
  String get attorneyId => throw _privateConstructorUsedError;
  set attorneyId(String value) => throw _privateConstructorUsedError;
  bool get adminInChat => throw _privateConstructorUsedError;
  set adminInChat(bool value) => throw _privateConstructorUsedError;
  bool get clientInChat => throw _privateConstructorUsedError;
  set clientInChat(bool value) => throw _privateConstructorUsedError;
  int get unreadCount => throw _privateConstructorUsedError;
  set unreadCount(int value) => throw _privateConstructorUsedError;
  String? get lastClientMsg => throw _privateConstructorUsedError;
  set lastClientMsg(String? value) => throw _privateConstructorUsedError;
  String? get lastAdminMsg => throw _privateConstructorUsedError;
  set lastAdminMsg(String? value) => throw _privateConstructorUsedError;
  String? get clientDeviceToken => throw _privateConstructorUsedError;
  set clientDeviceToken(String? value) => throw _privateConstructorUsedError;
  String? get adminDeviceToken => throw _privateConstructorUsedError;
  set adminDeviceToken(String? value) => throw _privateConstructorUsedError;
  @TimestampSerializer()
  DateTime? get lastClientMsgTime => throw _privateConstructorUsedError;
  @TimestampSerializer()
  set lastClientMsgTime(DateTime? value) => throw _privateConstructorUsedError;

  /// Serializes this ConsultationModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ConsultationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ConsultationModelCopyWith<ConsultationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConsultationModelCopyWith<$Res> {
  factory $ConsultationModelCopyWith(
          ConsultationModel value, $Res Function(ConsultationModel) then) =
      _$ConsultationModelCopyWithImpl<$Res, ConsultationModel>;
  @useResult
  $Res call(
      {@TimestampSerializer() DateTime? createdAt,
      String? id,
      LightUserModel? user,
      LightUserModel? admin,
      String status,
      String attorneyId,
      bool adminInChat,
      bool clientInChat,
      int unreadCount,
      String? lastClientMsg,
      String? lastAdminMsg,
      String? clientDeviceToken,
      String? adminDeviceToken,
      @TimestampSerializer() DateTime? lastClientMsgTime});

  $LightUserModelCopyWith<$Res>? get user;
  $LightUserModelCopyWith<$Res>? get admin;
}

/// @nodoc
class _$ConsultationModelCopyWithImpl<$Res, $Val extends ConsultationModel>
    implements $ConsultationModelCopyWith<$Res> {
  _$ConsultationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ConsultationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? createdAt = freezed,
    Object? id = freezed,
    Object? user = freezed,
    Object? admin = freezed,
    Object? status = null,
    Object? attorneyId = null,
    Object? adminInChat = null,
    Object? clientInChat = null,
    Object? unreadCount = null,
    Object? lastClientMsg = freezed,
    Object? lastAdminMsg = freezed,
    Object? clientDeviceToken = freezed,
    Object? adminDeviceToken = freezed,
    Object? lastClientMsgTime = freezed,
  }) {
    return _then(_value.copyWith(
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as LightUserModel?,
      admin: freezed == admin
          ? _value.admin
          : admin // ignore: cast_nullable_to_non_nullable
              as LightUserModel?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      attorneyId: null == attorneyId
          ? _value.attorneyId
          : attorneyId // ignore: cast_nullable_to_non_nullable
              as String,
      adminInChat: null == adminInChat
          ? _value.adminInChat
          : adminInChat // ignore: cast_nullable_to_non_nullable
              as bool,
      clientInChat: null == clientInChat
          ? _value.clientInChat
          : clientInChat // ignore: cast_nullable_to_non_nullable
              as bool,
      unreadCount: null == unreadCount
          ? _value.unreadCount
          : unreadCount // ignore: cast_nullable_to_non_nullable
              as int,
      lastClientMsg: freezed == lastClientMsg
          ? _value.lastClientMsg
          : lastClientMsg // ignore: cast_nullable_to_non_nullable
              as String?,
      lastAdminMsg: freezed == lastAdminMsg
          ? _value.lastAdminMsg
          : lastAdminMsg // ignore: cast_nullable_to_non_nullable
              as String?,
      clientDeviceToken: freezed == clientDeviceToken
          ? _value.clientDeviceToken
          : clientDeviceToken // ignore: cast_nullable_to_non_nullable
              as String?,
      adminDeviceToken: freezed == adminDeviceToken
          ? _value.adminDeviceToken
          : adminDeviceToken // ignore: cast_nullable_to_non_nullable
              as String?,
      lastClientMsgTime: freezed == lastClientMsgTime
          ? _value.lastClientMsgTime
          : lastClientMsgTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }

  /// Create a copy of ConsultationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LightUserModelCopyWith<$Res>? get user {
    if (_value.user == null) {
      return null;
    }

    return $LightUserModelCopyWith<$Res>(_value.user!, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }

  /// Create a copy of ConsultationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LightUserModelCopyWith<$Res>? get admin {
    if (_value.admin == null) {
      return null;
    }

    return $LightUserModelCopyWith<$Res>(_value.admin!, (value) {
      return _then(_value.copyWith(admin: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ConsultationModelImplCopyWith<$Res>
    implements $ConsultationModelCopyWith<$Res> {
  factory _$$ConsultationModelImplCopyWith(_$ConsultationModelImpl value,
          $Res Function(_$ConsultationModelImpl) then) =
      __$$ConsultationModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@TimestampSerializer() DateTime? createdAt,
      String? id,
      LightUserModel? user,
      LightUserModel? admin,
      String status,
      String attorneyId,
      bool adminInChat,
      bool clientInChat,
      int unreadCount,
      String? lastClientMsg,
      String? lastAdminMsg,
      String? clientDeviceToken,
      String? adminDeviceToken,
      @TimestampSerializer() DateTime? lastClientMsgTime});

  @override
  $LightUserModelCopyWith<$Res>? get user;
  @override
  $LightUserModelCopyWith<$Res>? get admin;
}

/// @nodoc
class __$$ConsultationModelImplCopyWithImpl<$Res>
    extends _$ConsultationModelCopyWithImpl<$Res, _$ConsultationModelImpl>
    implements _$$ConsultationModelImplCopyWith<$Res> {
  __$$ConsultationModelImplCopyWithImpl(_$ConsultationModelImpl _value,
      $Res Function(_$ConsultationModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ConsultationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? createdAt = freezed,
    Object? id = freezed,
    Object? user = freezed,
    Object? admin = freezed,
    Object? status = null,
    Object? attorneyId = null,
    Object? adminInChat = null,
    Object? clientInChat = null,
    Object? unreadCount = null,
    Object? lastClientMsg = freezed,
    Object? lastAdminMsg = freezed,
    Object? clientDeviceToken = freezed,
    Object? adminDeviceToken = freezed,
    Object? lastClientMsgTime = freezed,
  }) {
    return _then(_$ConsultationModelImpl(
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as LightUserModel?,
      admin: freezed == admin
          ? _value.admin
          : admin // ignore: cast_nullable_to_non_nullable
              as LightUserModel?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      attorneyId: null == attorneyId
          ? _value.attorneyId
          : attorneyId // ignore: cast_nullable_to_non_nullable
              as String,
      adminInChat: null == adminInChat
          ? _value.adminInChat
          : adminInChat // ignore: cast_nullable_to_non_nullable
              as bool,
      clientInChat: null == clientInChat
          ? _value.clientInChat
          : clientInChat // ignore: cast_nullable_to_non_nullable
              as bool,
      unreadCount: null == unreadCount
          ? _value.unreadCount
          : unreadCount // ignore: cast_nullable_to_non_nullable
              as int,
      lastClientMsg: freezed == lastClientMsg
          ? _value.lastClientMsg
          : lastClientMsg // ignore: cast_nullable_to_non_nullable
              as String?,
      lastAdminMsg: freezed == lastAdminMsg
          ? _value.lastAdminMsg
          : lastAdminMsg // ignore: cast_nullable_to_non_nullable
              as String?,
      clientDeviceToken: freezed == clientDeviceToken
          ? _value.clientDeviceToken
          : clientDeviceToken // ignore: cast_nullable_to_non_nullable
              as String?,
      adminDeviceToken: freezed == adminDeviceToken
          ? _value.adminDeviceToken
          : adminDeviceToken // ignore: cast_nullable_to_non_nullable
              as String?,
      lastClientMsgTime: freezed == lastClientMsgTime
          ? _value.lastClientMsgTime
          : lastClientMsgTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ConsultationModelImpl implements _ConsultationModel {
  _$ConsultationModelImpl(
      {@TimestampSerializer() this.createdAt,
      this.id,
      this.user,
      this.admin,
      this.status = "PENDING",
      this.attorneyId = '',
      this.adminInChat = false,
      this.clientInChat = false,
      this.unreadCount = 0,
      this.lastClientMsg,
      this.lastAdminMsg,
      this.clientDeviceToken,
      this.adminDeviceToken,
      @TimestampSerializer() this.lastClientMsgTime});

  factory _$ConsultationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ConsultationModelImplFromJson(json);

  @override
  @TimestampSerializer()
  DateTime? createdAt;
  @override
  String? id;
  @override
  LightUserModel? user;
  @override
  LightUserModel? admin;
  @override
  @JsonKey()
  String status;
  @override
  @JsonKey()
  String attorneyId;
  @override
  @JsonKey()
  bool adminInChat;
  @override
  @JsonKey()
  bool clientInChat;
  @override
  @JsonKey()
  int unreadCount;
  @override
  String? lastClientMsg;
  @override
  String? lastAdminMsg;
  @override
  String? clientDeviceToken;
  @override
  String? adminDeviceToken;
  @override
  @TimestampSerializer()
  DateTime? lastClientMsgTime;

  @override
  String toString() {
    return 'ConsultationModel(createdAt: $createdAt, id: $id, user: $user, admin: $admin, status: $status, attorneyId: $attorneyId, adminInChat: $adminInChat, clientInChat: $clientInChat, unreadCount: $unreadCount, lastClientMsg: $lastClientMsg, lastAdminMsg: $lastAdminMsg, clientDeviceToken: $clientDeviceToken, adminDeviceToken: $adminDeviceToken, lastClientMsgTime: $lastClientMsgTime)';
  }

  /// Create a copy of ConsultationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConsultationModelImplCopyWith<_$ConsultationModelImpl> get copyWith =>
      __$$ConsultationModelImplCopyWithImpl<_$ConsultationModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ConsultationModelImplToJson(
      this,
    );
  }
}

abstract class _ConsultationModel implements ConsultationModel {
  factory _ConsultationModel(
          {@TimestampSerializer() DateTime? createdAt,
          String? id,
          LightUserModel? user,
          LightUserModel? admin,
          String status,
          String attorneyId,
          bool adminInChat,
          bool clientInChat,
          int unreadCount,
          String? lastClientMsg,
          String? lastAdminMsg,
          String? clientDeviceToken,
          String? adminDeviceToken,
          @TimestampSerializer() DateTime? lastClientMsgTime}) =
      _$ConsultationModelImpl;

  factory _ConsultationModel.fromJson(Map<String, dynamic> json) =
      _$ConsultationModelImpl.fromJson;

  @override
  @TimestampSerializer()
  DateTime? get createdAt;
  @TimestampSerializer()
  set createdAt(DateTime? value);
  @override
  String? get id;
  set id(String? value);
  @override
  LightUserModel? get user;
  set user(LightUserModel? value);
  @override
  LightUserModel? get admin;
  set admin(LightUserModel? value);
  @override
  String get status;
  set status(String value);
  @override
  String get attorneyId;
  set attorneyId(String value);
  @override
  bool get adminInChat;
  set adminInChat(bool value);
  @override
  bool get clientInChat;
  set clientInChat(bool value);
  @override
  int get unreadCount;
  set unreadCount(int value);
  @override
  String? get lastClientMsg;
  set lastClientMsg(String? value);
  @override
  String? get lastAdminMsg;
  set lastAdminMsg(String? value);
  @override
  String? get clientDeviceToken;
  set clientDeviceToken(String? value);
  @override
  String? get adminDeviceToken;
  set adminDeviceToken(String? value);
  @override
  @TimestampSerializer()
  DateTime? get lastClientMsgTime;
  @TimestampSerializer()
  set lastClientMsgTime(DateTime? value);

  /// Create a copy of ConsultationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConsultationModelImplCopyWith<_$ConsultationModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
