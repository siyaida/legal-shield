// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ritual_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RitualModel _$RitualModelFromJson(Map<String, dynamic> json) {
  return _RitualModel.fromJson(json);
}

/// @nodoc
mixin _$RitualModel {
  String? get id => throw _privateConstructorUsedError;
  set id(String? value) => throw _privateConstructorUsedError;
  @TimestampSerializer()
  dynamic get createdAt => throw _privateConstructorUsedError;
  @TimestampSerializer()
  set createdAt(dynamic value) => throw _privateConstructorUsedError;
  String? get titleEn => throw _privateConstructorUsedError;
  set titleEn(String? value) => throw _privateConstructorUsedError;
  String? get titleAr => throw _privateConstructorUsedError;
  set titleAr(String? value) => throw _privateConstructorUsedError;
  String? get contentEn => throw _privateConstructorUsedError;
  set contentEn(String? value) => throw _privateConstructorUsedError;
  String? get contentAr => throw _privateConstructorUsedError;
  set contentAr(String? value) => throw _privateConstructorUsedError;
  String? get videoURL => throw _privateConstructorUsedError;
  set videoURL(String? value) => throw _privateConstructorUsedError;
  int get order => throw _privateConstructorUsedError;
  set order(int value) => throw _privateConstructorUsedError;
  bool get pauseVideo => throw _privateConstructorUsedError;
  set pauseVideo(bool value) => throw _privateConstructorUsedError;

  /// Serializes this RitualModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RitualModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RitualModelCopyWith<RitualModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RitualModelCopyWith<$Res> {
  factory $RitualModelCopyWith(
          RitualModel value, $Res Function(RitualModel) then) =
      _$RitualModelCopyWithImpl<$Res, RitualModel>;
  @useResult
  $Res call(
      {String? id,
      @TimestampSerializer() dynamic createdAt,
      String? titleEn,
      String? titleAr,
      String? contentEn,
      String? contentAr,
      String? videoURL,
      int order,
      bool pauseVideo});
}

/// @nodoc
class _$RitualModelCopyWithImpl<$Res, $Val extends RitualModel>
    implements $RitualModelCopyWith<$Res> {
  _$RitualModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RitualModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? createdAt = freezed,
    Object? titleEn = freezed,
    Object? titleAr = freezed,
    Object? contentEn = freezed,
    Object? contentAr = freezed,
    Object? videoURL = freezed,
    Object? order = null,
    Object? pauseVideo = null,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as dynamic,
      titleEn: freezed == titleEn
          ? _value.titleEn
          : titleEn // ignore: cast_nullable_to_non_nullable
              as String?,
      titleAr: freezed == titleAr
          ? _value.titleAr
          : titleAr // ignore: cast_nullable_to_non_nullable
              as String?,
      contentEn: freezed == contentEn
          ? _value.contentEn
          : contentEn // ignore: cast_nullable_to_non_nullable
              as String?,
      contentAr: freezed == contentAr
          ? _value.contentAr
          : contentAr // ignore: cast_nullable_to_non_nullable
              as String?,
      videoURL: freezed == videoURL
          ? _value.videoURL
          : videoURL // ignore: cast_nullable_to_non_nullable
              as String?,
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
      pauseVideo: null == pauseVideo
          ? _value.pauseVideo
          : pauseVideo // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RitualModelImplCopyWith<$Res>
    implements $RitualModelCopyWith<$Res> {
  factory _$$RitualModelImplCopyWith(
          _$RitualModelImpl value, $Res Function(_$RitualModelImpl) then) =
      __$$RitualModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      @TimestampSerializer() dynamic createdAt,
      String? titleEn,
      String? titleAr,
      String? contentEn,
      String? contentAr,
      String? videoURL,
      int order,
      bool pauseVideo});
}

/// @nodoc
class __$$RitualModelImplCopyWithImpl<$Res>
    extends _$RitualModelCopyWithImpl<$Res, _$RitualModelImpl>
    implements _$$RitualModelImplCopyWith<$Res> {
  __$$RitualModelImplCopyWithImpl(
      _$RitualModelImpl _value, $Res Function(_$RitualModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of RitualModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? createdAt = freezed,
    Object? titleEn = freezed,
    Object? titleAr = freezed,
    Object? contentEn = freezed,
    Object? contentAr = freezed,
    Object? videoURL = freezed,
    Object? order = null,
    Object? pauseVideo = null,
  }) {
    return _then(_$RitualModelImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt ? _value.createdAt! : createdAt,
      titleEn: freezed == titleEn
          ? _value.titleEn
          : titleEn // ignore: cast_nullable_to_non_nullable
              as String?,
      titleAr: freezed == titleAr
          ? _value.titleAr
          : titleAr // ignore: cast_nullable_to_non_nullable
              as String?,
      contentEn: freezed == contentEn
          ? _value.contentEn
          : contentEn // ignore: cast_nullable_to_non_nullable
              as String?,
      contentAr: freezed == contentAr
          ? _value.contentAr
          : contentAr // ignore: cast_nullable_to_non_nullable
              as String?,
      videoURL: freezed == videoURL
          ? _value.videoURL
          : videoURL // ignore: cast_nullable_to_non_nullable
              as String?,
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
      pauseVideo: null == pauseVideo
          ? _value.pauseVideo
          : pauseVideo // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RitualModelImpl extends _RitualModel {
  _$RitualModelImpl(
      {this.id,
      @TimestampSerializer() this.createdAt,
      this.titleEn,
      this.titleAr,
      this.contentEn,
      this.contentAr,
      this.videoURL,
      this.order = 0,
      this.pauseVideo = false})
      : super._();

  factory _$RitualModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RitualModelImplFromJson(json);

  @override
  String? id;
  @override
  @TimestampSerializer()
  dynamic createdAt;
  @override
  String? titleEn;
  @override
  String? titleAr;
  @override
  String? contentEn;
  @override
  String? contentAr;
  @override
  String? videoURL;
  @override
  @JsonKey()
  int order;
  @override
  @JsonKey()
  bool pauseVideo;

  @override
  String toString() {
    return 'RitualModel(id: $id, createdAt: $createdAt, titleEn: $titleEn, titleAr: $titleAr, contentEn: $contentEn, contentAr: $contentAr, videoURL: $videoURL, order: $order, pauseVideo: $pauseVideo)';
  }

  /// Create a copy of RitualModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RitualModelImplCopyWith<_$RitualModelImpl> get copyWith =>
      __$$RitualModelImplCopyWithImpl<_$RitualModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RitualModelImplToJson(
      this,
    );
  }
}

abstract class _RitualModel extends RitualModel {
  factory _RitualModel(
      {String? id,
      @TimestampSerializer() dynamic createdAt,
      String? titleEn,
      String? titleAr,
      String? contentEn,
      String? contentAr,
      String? videoURL,
      int order,
      bool pauseVideo}) = _$RitualModelImpl;
  _RitualModel._() : super._();

  factory _RitualModel.fromJson(Map<String, dynamic> json) =
      _$RitualModelImpl.fromJson;

  @override
  String? get id;
  set id(String? value);
  @override
  @TimestampSerializer()
  dynamic get createdAt;
  @TimestampSerializer()
  set createdAt(dynamic value);
  @override
  String? get titleEn;
  set titleEn(String? value);
  @override
  String? get titleAr;
  set titleAr(String? value);
  @override
  String? get contentEn;
  set contentEn(String? value);
  @override
  String? get contentAr;
  set contentAr(String? value);
  @override
  String? get videoURL;
  set videoURL(String? value);
  @override
  int get order;
  set order(int value);
  @override
  bool get pauseVideo;
  set pauseVideo(bool value);

  /// Create a copy of RitualModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RitualModelImplCopyWith<_$RitualModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
