// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'legal_advice_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LegalAdviceModel _$LegalAdviceModelFromJson(Map<String, dynamic> json) {
  return _LegalAdviceModel.fromJson(json);
}

/// @nodoc
mixin _$LegalAdviceModel {
  String? get id => throw _privateConstructorUsedError;
  set id(String? value) => throw _privateConstructorUsedError;
  @TimestampSerializer()
  dynamic get createdAt => throw _privateConstructorUsedError;
  @TimestampSerializer()
  set createdAt(dynamic value) => throw _privateConstructorUsedError;
  String? get contentEn => throw _privateConstructorUsedError;
  set contentEn(String? value) => throw _privateConstructorUsedError;
  String? get contentAr => throw _privateConstructorUsedError;
  set contentAr(String? value) => throw _privateConstructorUsedError;

  /// Serializes this LegalAdviceModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LegalAdviceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LegalAdviceModelCopyWith<LegalAdviceModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LegalAdviceModelCopyWith<$Res> {
  factory $LegalAdviceModelCopyWith(
          LegalAdviceModel value, $Res Function(LegalAdviceModel) then) =
      _$LegalAdviceModelCopyWithImpl<$Res, LegalAdviceModel>;
  @useResult
  $Res call(
      {String? id,
      @TimestampSerializer() dynamic createdAt,
      String? contentEn,
      String? contentAr});
}

/// @nodoc
class _$LegalAdviceModelCopyWithImpl<$Res, $Val extends LegalAdviceModel>
    implements $LegalAdviceModelCopyWith<$Res> {
  _$LegalAdviceModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LegalAdviceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? createdAt = freezed,
    Object? contentEn = freezed,
    Object? contentAr = freezed,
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
      contentEn: freezed == contentEn
          ? _value.contentEn
          : contentEn // ignore: cast_nullable_to_non_nullable
              as String?,
      contentAr: freezed == contentAr
          ? _value.contentAr
          : contentAr // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LegalAdviceModelImplCopyWith<$Res>
    implements $LegalAdviceModelCopyWith<$Res> {
  factory _$$LegalAdviceModelImplCopyWith(_$LegalAdviceModelImpl value,
          $Res Function(_$LegalAdviceModelImpl) then) =
      __$$LegalAdviceModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      @TimestampSerializer() dynamic createdAt,
      String? contentEn,
      String? contentAr});
}

/// @nodoc
class __$$LegalAdviceModelImplCopyWithImpl<$Res>
    extends _$LegalAdviceModelCopyWithImpl<$Res, _$LegalAdviceModelImpl>
    implements _$$LegalAdviceModelImplCopyWith<$Res> {
  __$$LegalAdviceModelImplCopyWithImpl(_$LegalAdviceModelImpl _value,
      $Res Function(_$LegalAdviceModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of LegalAdviceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? createdAt = freezed,
    Object? contentEn = freezed,
    Object? contentAr = freezed,
  }) {
    return _then(_$LegalAdviceModelImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt ? _value.createdAt! : createdAt,
      contentEn: freezed == contentEn
          ? _value.contentEn
          : contentEn // ignore: cast_nullable_to_non_nullable
              as String?,
      contentAr: freezed == contentAr
          ? _value.contentAr
          : contentAr // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LegalAdviceModelImpl extends _LegalAdviceModel {
  _$LegalAdviceModelImpl(
      {this.id,
      @TimestampSerializer() this.createdAt,
      this.contentEn,
      this.contentAr})
      : super._();

  factory _$LegalAdviceModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LegalAdviceModelImplFromJson(json);

  @override
  String? id;
  @override
  @TimestampSerializer()
  dynamic createdAt;
  @override
  String? contentEn;
  @override
  String? contentAr;

  @override
  String toString() {
    return 'LegalAdviceModel(id: $id, createdAt: $createdAt, contentEn: $contentEn, contentAr: $contentAr)';
  }

  /// Create a copy of LegalAdviceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LegalAdviceModelImplCopyWith<_$LegalAdviceModelImpl> get copyWith =>
      __$$LegalAdviceModelImplCopyWithImpl<_$LegalAdviceModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LegalAdviceModelImplToJson(
      this,
    );
  }
}

abstract class _LegalAdviceModel extends LegalAdviceModel {
  factory _LegalAdviceModel(
      {String? id,
      @TimestampSerializer() dynamic createdAt,
      String? contentEn,
      String? contentAr}) = _$LegalAdviceModelImpl;
  _LegalAdviceModel._() : super._();

  factory _LegalAdviceModel.fromJson(Map<String, dynamic> json) =
      _$LegalAdviceModelImpl.fromJson;

  @override
  String? get id;
  set id(String? value);
  @override
  @TimestampSerializer()
  dynamic get createdAt;
  @TimestampSerializer()
  set createdAt(dynamic value);
  @override
  String? get contentEn;
  set contentEn(String? value);
  @override
  String? get contentAr;
  set contentAr(String? value);

  /// Create a copy of LegalAdviceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LegalAdviceModelImplCopyWith<_$LegalAdviceModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
