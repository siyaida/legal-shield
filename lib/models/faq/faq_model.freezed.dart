// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'faq_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FaqModel _$FaqModelFromJson(Map<String, dynamic> json) {
  return _FaqModel.fromJson(json);
}

/// @nodoc
mixin _$FaqModel {
  String? get id => throw _privateConstructorUsedError;
  set id(String? value) => throw _privateConstructorUsedError;
  @TimestampSerializer()
  dynamic get createdAt => throw _privateConstructorUsedError;
  @TimestampSerializer()
  set createdAt(dynamic value) => throw _privateConstructorUsedError;
  String? get questionEn => throw _privateConstructorUsedError;
  set questionEn(String? value) => throw _privateConstructorUsedError;
  String? get questionAr => throw _privateConstructorUsedError;
  set questionAr(String? value) => throw _privateConstructorUsedError;
  String? get answerEn => throw _privateConstructorUsedError;
  set answerEn(String? value) => throw _privateConstructorUsedError;
  String? get answerAr => throw _privateConstructorUsedError;
  set answerAr(String? value) => throw _privateConstructorUsedError;
  int get order => throw _privateConstructorUsedError;
  set order(int value) => throw _privateConstructorUsedError;

  /// Serializes this FaqModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FaqModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FaqModelCopyWith<FaqModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FaqModelCopyWith<$Res> {
  factory $FaqModelCopyWith(FaqModel value, $Res Function(FaqModel) then) =
      _$FaqModelCopyWithImpl<$Res, FaqModel>;
  @useResult
  $Res call(
      {String? id,
      @TimestampSerializer() dynamic createdAt,
      String? questionEn,
      String? questionAr,
      String? answerEn,
      String? answerAr,
      int order});
}

/// @nodoc
class _$FaqModelCopyWithImpl<$Res, $Val extends FaqModel>
    implements $FaqModelCopyWith<$Res> {
  _$FaqModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FaqModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? createdAt = freezed,
    Object? questionEn = freezed,
    Object? questionAr = freezed,
    Object? answerEn = freezed,
    Object? answerAr = freezed,
    Object? order = null,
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
      questionEn: freezed == questionEn
          ? _value.questionEn
          : questionEn // ignore: cast_nullable_to_non_nullable
              as String?,
      questionAr: freezed == questionAr
          ? _value.questionAr
          : questionAr // ignore: cast_nullable_to_non_nullable
              as String?,
      answerEn: freezed == answerEn
          ? _value.answerEn
          : answerEn // ignore: cast_nullable_to_non_nullable
              as String?,
      answerAr: freezed == answerAr
          ? _value.answerAr
          : answerAr // ignore: cast_nullable_to_non_nullable
              as String?,
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FaqModelImplCopyWith<$Res>
    implements $FaqModelCopyWith<$Res> {
  factory _$$FaqModelImplCopyWith(
          _$FaqModelImpl value, $Res Function(_$FaqModelImpl) then) =
      __$$FaqModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      @TimestampSerializer() dynamic createdAt,
      String? questionEn,
      String? questionAr,
      String? answerEn,
      String? answerAr,
      int order});
}

/// @nodoc
class __$$FaqModelImplCopyWithImpl<$Res>
    extends _$FaqModelCopyWithImpl<$Res, _$FaqModelImpl>
    implements _$$FaqModelImplCopyWith<$Res> {
  __$$FaqModelImplCopyWithImpl(
      _$FaqModelImpl _value, $Res Function(_$FaqModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of FaqModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? createdAt = freezed,
    Object? questionEn = freezed,
    Object? questionAr = freezed,
    Object? answerEn = freezed,
    Object? answerAr = freezed,
    Object? order = null,
  }) {
    return _then(_$FaqModelImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt ? _value.createdAt! : createdAt,
      questionEn: freezed == questionEn
          ? _value.questionEn
          : questionEn // ignore: cast_nullable_to_non_nullable
              as String?,
      questionAr: freezed == questionAr
          ? _value.questionAr
          : questionAr // ignore: cast_nullable_to_non_nullable
              as String?,
      answerEn: freezed == answerEn
          ? _value.answerEn
          : answerEn // ignore: cast_nullable_to_non_nullable
              as String?,
      answerAr: freezed == answerAr
          ? _value.answerAr
          : answerAr // ignore: cast_nullable_to_non_nullable
              as String?,
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FaqModelImpl implements _FaqModel {
  _$FaqModelImpl(
      {this.id,
      @TimestampSerializer() this.createdAt,
      this.questionEn,
      this.questionAr,
      this.answerEn,
      this.answerAr,
      this.order = kOrder});

  factory _$FaqModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$FaqModelImplFromJson(json);

  @override
  String? id;
  @override
  @TimestampSerializer()
  dynamic createdAt;
  @override
  String? questionEn;
  @override
  String? questionAr;
  @override
  String? answerEn;
  @override
  String? answerAr;
  @override
  @JsonKey()
  int order;

  @override
  String toString() {
    return 'FaqModel(id: $id, createdAt: $createdAt, questionEn: $questionEn, questionAr: $questionAr, answerEn: $answerEn, answerAr: $answerAr, order: $order)';
  }

  /// Create a copy of FaqModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FaqModelImplCopyWith<_$FaqModelImpl> get copyWith =>
      __$$FaqModelImplCopyWithImpl<_$FaqModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FaqModelImplToJson(
      this,
    );
  }
}

abstract class _FaqModel implements FaqModel {
  factory _FaqModel(
      {String? id,
      @TimestampSerializer() dynamic createdAt,
      String? questionEn,
      String? questionAr,
      String? answerEn,
      String? answerAr,
      int order}) = _$FaqModelImpl;

  factory _FaqModel.fromJson(Map<String, dynamic> json) =
      _$FaqModelImpl.fromJson;

  @override
  String? get id;
  set id(String? value);
  @override
  @TimestampSerializer()
  dynamic get createdAt;
  @TimestampSerializer()
  set createdAt(dynamic value);
  @override
  String? get questionEn;
  set questionEn(String? value);
  @override
  String? get questionAr;
  set questionAr(String? value);
  @override
  String? get answerEn;
  set answerEn(String? value);
  @override
  String? get answerAr;
  set answerAr(String? value);
  @override
  int get order;
  set order(int value);

  /// Create a copy of FaqModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FaqModelImplCopyWith<_$FaqModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
