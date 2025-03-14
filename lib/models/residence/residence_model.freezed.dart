// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'residence_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ResidenceModel _$ResidenceModelFromJson(Map<String, dynamic> json) {
  return _ResidenceModel.fromJson(json);
}

/// @nodoc
mixin _$ResidenceModel {
  @TimestampSerializer()
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @TimestampSerializer()
  set createdAt(DateTime? value) => throw _privateConstructorUsedError;
  String? get id => throw _privateConstructorUsedError;
  set id(String? value) => throw _privateConstructorUsedError;
  String? get displayName => throw _privateConstructorUsedError;
  set displayName(String? value) => throw _privateConstructorUsedError;
  String? get number => throw _privateConstructorUsedError;
  set number(String? value) => throw _privateConstructorUsedError;

  /// Serializes this ResidenceModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ResidenceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ResidenceModelCopyWith<ResidenceModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ResidenceModelCopyWith<$Res> {
  factory $ResidenceModelCopyWith(
          ResidenceModel value, $Res Function(ResidenceModel) then) =
      _$ResidenceModelCopyWithImpl<$Res, ResidenceModel>;
  @useResult
  $Res call(
      {@TimestampSerializer() DateTime? createdAt,
      String? id,
      String? displayName,
      String? number});
}

/// @nodoc
class _$ResidenceModelCopyWithImpl<$Res, $Val extends ResidenceModel>
    implements $ResidenceModelCopyWith<$Res> {
  _$ResidenceModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ResidenceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? createdAt = freezed,
    Object? id = freezed,
    Object? displayName = freezed,
    Object? number = freezed,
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
      displayName: freezed == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      number: freezed == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ResidenceModelImplCopyWith<$Res>
    implements $ResidenceModelCopyWith<$Res> {
  factory _$$ResidenceModelImplCopyWith(_$ResidenceModelImpl value,
          $Res Function(_$ResidenceModelImpl) then) =
      __$$ResidenceModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@TimestampSerializer() DateTime? createdAt,
      String? id,
      String? displayName,
      String? number});
}

/// @nodoc
class __$$ResidenceModelImplCopyWithImpl<$Res>
    extends _$ResidenceModelCopyWithImpl<$Res, _$ResidenceModelImpl>
    implements _$$ResidenceModelImplCopyWith<$Res> {
  __$$ResidenceModelImplCopyWithImpl(
      _$ResidenceModelImpl _value, $Res Function(_$ResidenceModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ResidenceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? createdAt = freezed,
    Object? id = freezed,
    Object? displayName = freezed,
    Object? number = freezed,
  }) {
    return _then(_$ResidenceModelImpl(
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      displayName: freezed == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      number: freezed == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ResidenceModelImpl implements _ResidenceModel {
  _$ResidenceModelImpl(
      {@TimestampSerializer() this.createdAt,
      this.id,
      this.displayName,
      this.number});

  factory _$ResidenceModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ResidenceModelImplFromJson(json);

  @override
  @TimestampSerializer()
  DateTime? createdAt;
  @override
  String? id;
  @override
  String? displayName;
  @override
  String? number;

  @override
  String toString() {
    return 'ResidenceModel(createdAt: $createdAt, id: $id, displayName: $displayName, number: $number)';
  }

  /// Create a copy of ResidenceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ResidenceModelImplCopyWith<_$ResidenceModelImpl> get copyWith =>
      __$$ResidenceModelImplCopyWithImpl<_$ResidenceModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ResidenceModelImplToJson(
      this,
    );
  }
}

abstract class _ResidenceModel implements ResidenceModel {
  factory _ResidenceModel(
      {@TimestampSerializer() DateTime? createdAt,
      String? id,
      String? displayName,
      String? number}) = _$ResidenceModelImpl;

  factory _ResidenceModel.fromJson(Map<String, dynamic> json) =
      _$ResidenceModelImpl.fromJson;

  @override
  @TimestampSerializer()
  DateTime? get createdAt;
  @TimestampSerializer()
  set createdAt(DateTime? value);
  @override
  String? get id;
  set id(String? value);
  @override
  String? get displayName;
  set displayName(String? value);
  @override
  String? get number;
  set number(String? value);

  /// Create a copy of ResidenceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ResidenceModelImplCopyWith<_$ResidenceModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
