// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'provider_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProviderModel _$ProviderModelFromJson(Map<String, dynamic> json) {
  return _ProviderModel.fromJson(json);
}

/// @nodoc
mixin _$ProviderModel {
  @TimestampSerializer()
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @TimestampSerializer()
  set createdAt(DateTime? value) => throw _privateConstructorUsedError;
  String? get id => throw _privateConstructorUsedError;
  set id(String? value) => throw _privateConstructorUsedError;
  String? get nameEn => throw _privateConstructorUsedError;
  set nameEn(String? value) => throw _privateConstructorUsedError;
  String? get nameAr => throw _privateConstructorUsedError;
  set nameAr(String? value) => throw _privateConstructorUsedError;
  String? get descriptionEn => throw _privateConstructorUsedError;
  set descriptionEn(String? value) => throw _privateConstructorUsedError;
  String? get descriptionAr => throw _privateConstructorUsedError;
  set descriptionAr(String? value) => throw _privateConstructorUsedError;
  String? get thumbnail => throw _privateConstructorUsedError;
  set thumbnail(String? value) => throw _privateConstructorUsedError;
  String? get vlogImageURL => throw _privateConstructorUsedError;
  set vlogImageURL(String? value) => throw _privateConstructorUsedError;
  LightStateModel? get state => throw _privateConstructorUsedError;
  set state(LightStateModel? value) => throw _privateConstructorUsedError;
  LightCityModel? get city => throw _privateConstructorUsedError;
  set city(LightCityModel? value) => throw _privateConstructorUsedError;
  String? get fileName => throw _privateConstructorUsedError;
  set fileName(String? value) => throw _privateConstructorUsedError;
  List<String>? get images => throw _privateConstructorUsedError;
  set images(List<String>? value) => throw _privateConstructorUsedError;
  GeoModel? get geo => throw _privateConstructorUsedError;
  set geo(GeoModel? value) => throw _privateConstructorUsedError;
  String? get type => throw _privateConstructorUsedError;
  set type(String? value) => throw _privateConstructorUsedError;
  String get phoneCountryCode => throw _privateConstructorUsedError;
  set phoneCountryCode(String value) => throw _privateConstructorUsedError;
  String? get phoneNum => throw _privateConstructorUsedError;
  set phoneNum(String? value) => throw _privateConstructorUsedError;

  /// Serializes this ProviderModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProviderModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProviderModelCopyWith<ProviderModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProviderModelCopyWith<$Res> {
  factory $ProviderModelCopyWith(
          ProviderModel value, $Res Function(ProviderModel) then) =
      _$ProviderModelCopyWithImpl<$Res, ProviderModel>;
  @useResult
  $Res call(
      {@TimestampSerializer() DateTime? createdAt,
      String? id,
      String? nameEn,
      String? nameAr,
      String? descriptionEn,
      String? descriptionAr,
      String? thumbnail,
      String? vlogImageURL,
      LightStateModel? state,
      LightCityModel? city,
      String? fileName,
      List<String>? images,
      GeoModel? geo,
      String? type,
      String phoneCountryCode,
      String? phoneNum});

  $LightStateModelCopyWith<$Res>? get state;
  $LightCityModelCopyWith<$Res>? get city;
  $GeoModelCopyWith<$Res>? get geo;
}

/// @nodoc
class _$ProviderModelCopyWithImpl<$Res, $Val extends ProviderModel>
    implements $ProviderModelCopyWith<$Res> {
  _$ProviderModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProviderModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? createdAt = freezed,
    Object? id = freezed,
    Object? nameEn = freezed,
    Object? nameAr = freezed,
    Object? descriptionEn = freezed,
    Object? descriptionAr = freezed,
    Object? thumbnail = freezed,
    Object? vlogImageURL = freezed,
    Object? state = freezed,
    Object? city = freezed,
    Object? fileName = freezed,
    Object? images = freezed,
    Object? geo = freezed,
    Object? type = freezed,
    Object? phoneCountryCode = null,
    Object? phoneNum = freezed,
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
      nameEn: freezed == nameEn
          ? _value.nameEn
          : nameEn // ignore: cast_nullable_to_non_nullable
              as String?,
      nameAr: freezed == nameAr
          ? _value.nameAr
          : nameAr // ignore: cast_nullable_to_non_nullable
              as String?,
      descriptionEn: freezed == descriptionEn
          ? _value.descriptionEn
          : descriptionEn // ignore: cast_nullable_to_non_nullable
              as String?,
      descriptionAr: freezed == descriptionAr
          ? _value.descriptionAr
          : descriptionAr // ignore: cast_nullable_to_non_nullable
              as String?,
      thumbnail: freezed == thumbnail
          ? _value.thumbnail
          : thumbnail // ignore: cast_nullable_to_non_nullable
              as String?,
      vlogImageURL: freezed == vlogImageURL
          ? _value.vlogImageURL
          : vlogImageURL // ignore: cast_nullable_to_non_nullable
              as String?,
      state: freezed == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as LightStateModel?,
      city: freezed == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as LightCityModel?,
      fileName: freezed == fileName
          ? _value.fileName
          : fileName // ignore: cast_nullable_to_non_nullable
              as String?,
      images: freezed == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      geo: freezed == geo
          ? _value.geo
          : geo // ignore: cast_nullable_to_non_nullable
              as GeoModel?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneCountryCode: null == phoneCountryCode
          ? _value.phoneCountryCode
          : phoneCountryCode // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNum: freezed == phoneNum
          ? _value.phoneNum
          : phoneNum // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of ProviderModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LightStateModelCopyWith<$Res>? get state {
    if (_value.state == null) {
      return null;
    }

    return $LightStateModelCopyWith<$Res>(_value.state!, (value) {
      return _then(_value.copyWith(state: value) as $Val);
    });
  }

  /// Create a copy of ProviderModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LightCityModelCopyWith<$Res>? get city {
    if (_value.city == null) {
      return null;
    }

    return $LightCityModelCopyWith<$Res>(_value.city!, (value) {
      return _then(_value.copyWith(city: value) as $Val);
    });
  }

  /// Create a copy of ProviderModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GeoModelCopyWith<$Res>? get geo {
    if (_value.geo == null) {
      return null;
    }

    return $GeoModelCopyWith<$Res>(_value.geo!, (value) {
      return _then(_value.copyWith(geo: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ProviderModelImplCopyWith<$Res>
    implements $ProviderModelCopyWith<$Res> {
  factory _$$ProviderModelImplCopyWith(
          _$ProviderModelImpl value, $Res Function(_$ProviderModelImpl) then) =
      __$$ProviderModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@TimestampSerializer() DateTime? createdAt,
      String? id,
      String? nameEn,
      String? nameAr,
      String? descriptionEn,
      String? descriptionAr,
      String? thumbnail,
      String? vlogImageURL,
      LightStateModel? state,
      LightCityModel? city,
      String? fileName,
      List<String>? images,
      GeoModel? geo,
      String? type,
      String phoneCountryCode,
      String? phoneNum});

  @override
  $LightStateModelCopyWith<$Res>? get state;
  @override
  $LightCityModelCopyWith<$Res>? get city;
  @override
  $GeoModelCopyWith<$Res>? get geo;
}

/// @nodoc
class __$$ProviderModelImplCopyWithImpl<$Res>
    extends _$ProviderModelCopyWithImpl<$Res, _$ProviderModelImpl>
    implements _$$ProviderModelImplCopyWith<$Res> {
  __$$ProviderModelImplCopyWithImpl(
      _$ProviderModelImpl _value, $Res Function(_$ProviderModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProviderModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? createdAt = freezed,
    Object? id = freezed,
    Object? nameEn = freezed,
    Object? nameAr = freezed,
    Object? descriptionEn = freezed,
    Object? descriptionAr = freezed,
    Object? thumbnail = freezed,
    Object? vlogImageURL = freezed,
    Object? state = freezed,
    Object? city = freezed,
    Object? fileName = freezed,
    Object? images = freezed,
    Object? geo = freezed,
    Object? type = freezed,
    Object? phoneCountryCode = null,
    Object? phoneNum = freezed,
  }) {
    return _then(_$ProviderModelImpl(
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      nameEn: freezed == nameEn
          ? _value.nameEn
          : nameEn // ignore: cast_nullable_to_non_nullable
              as String?,
      nameAr: freezed == nameAr
          ? _value.nameAr
          : nameAr // ignore: cast_nullable_to_non_nullable
              as String?,
      descriptionEn: freezed == descriptionEn
          ? _value.descriptionEn
          : descriptionEn // ignore: cast_nullable_to_non_nullable
              as String?,
      descriptionAr: freezed == descriptionAr
          ? _value.descriptionAr
          : descriptionAr // ignore: cast_nullable_to_non_nullable
              as String?,
      thumbnail: freezed == thumbnail
          ? _value.thumbnail
          : thumbnail // ignore: cast_nullable_to_non_nullable
              as String?,
      vlogImageURL: freezed == vlogImageURL
          ? _value.vlogImageURL
          : vlogImageURL // ignore: cast_nullable_to_non_nullable
              as String?,
      state: freezed == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as LightStateModel?,
      city: freezed == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as LightCityModel?,
      fileName: freezed == fileName
          ? _value.fileName
          : fileName // ignore: cast_nullable_to_non_nullable
              as String?,
      images: freezed == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      geo: freezed == geo
          ? _value.geo
          : geo // ignore: cast_nullable_to_non_nullable
              as GeoModel?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneCountryCode: null == phoneCountryCode
          ? _value.phoneCountryCode
          : phoneCountryCode // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNum: freezed == phoneNum
          ? _value.phoneNum
          : phoneNum // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProviderModelImpl implements _ProviderModel {
  _$ProviderModelImpl(
      {@TimestampSerializer() this.createdAt,
      this.id,
      this.nameEn,
      this.nameAr,
      this.descriptionEn,
      this.descriptionAr,
      this.thumbnail,
      this.vlogImageURL,
      this.state,
      this.city,
      this.fileName,
      this.images,
      this.geo,
      this.type,
      this.phoneCountryCode = kFallBackCountryCode,
      this.phoneNum});

  factory _$ProviderModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProviderModelImplFromJson(json);

  @override
  @TimestampSerializer()
  DateTime? createdAt;
  @override
  String? id;
  @override
  String? nameEn;
  @override
  String? nameAr;
  @override
  String? descriptionEn;
  @override
  String? descriptionAr;
  @override
  String? thumbnail;
  @override
  String? vlogImageURL;
  @override
  LightStateModel? state;
  @override
  LightCityModel? city;
  @override
  String? fileName;
  @override
  List<String>? images;
  @override
  GeoModel? geo;
  @override
  String? type;
  @override
  @JsonKey()
  String phoneCountryCode;
  @override
  String? phoneNum;

  @override
  String toString() {
    return 'ProviderModel(createdAt: $createdAt, id: $id, nameEn: $nameEn, nameAr: $nameAr, descriptionEn: $descriptionEn, descriptionAr: $descriptionAr, thumbnail: $thumbnail, vlogImageURL: $vlogImageURL, state: $state, city: $city, fileName: $fileName, images: $images, geo: $geo, type: $type, phoneCountryCode: $phoneCountryCode, phoneNum: $phoneNum)';
  }

  /// Create a copy of ProviderModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProviderModelImplCopyWith<_$ProviderModelImpl> get copyWith =>
      __$$ProviderModelImplCopyWithImpl<_$ProviderModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProviderModelImplToJson(
      this,
    );
  }
}

abstract class _ProviderModel implements ProviderModel {
  factory _ProviderModel(
      {@TimestampSerializer() DateTime? createdAt,
      String? id,
      String? nameEn,
      String? nameAr,
      String? descriptionEn,
      String? descriptionAr,
      String? thumbnail,
      String? vlogImageURL,
      LightStateModel? state,
      LightCityModel? city,
      String? fileName,
      List<String>? images,
      GeoModel? geo,
      String? type,
      String phoneCountryCode,
      String? phoneNum}) = _$ProviderModelImpl;

  factory _ProviderModel.fromJson(Map<String, dynamic> json) =
      _$ProviderModelImpl.fromJson;

  @override
  @TimestampSerializer()
  DateTime? get createdAt;
  @TimestampSerializer()
  set createdAt(DateTime? value);
  @override
  String? get id;
  set id(String? value);
  @override
  String? get nameEn;
  set nameEn(String? value);
  @override
  String? get nameAr;
  set nameAr(String? value);
  @override
  String? get descriptionEn;
  set descriptionEn(String? value);
  @override
  String? get descriptionAr;
  set descriptionAr(String? value);
  @override
  String? get thumbnail;
  set thumbnail(String? value);
  @override
  String? get vlogImageURL;
  set vlogImageURL(String? value);
  @override
  LightStateModel? get state;
  set state(LightStateModel? value);
  @override
  LightCityModel? get city;
  set city(LightCityModel? value);
  @override
  String? get fileName;
  set fileName(String? value);
  @override
  List<String>? get images;
  set images(List<String>? value);
  @override
  GeoModel? get geo;
  set geo(GeoModel? value);
  @override
  String? get type;
  set type(String? value);
  @override
  String get phoneCountryCode;
  set phoneCountryCode(String value);
  @override
  String? get phoneNum;
  set phoneNum(String? value);

  /// Create a copy of ProviderModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProviderModelImplCopyWith<_$ProviderModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LightProviderModel _$LightProviderModelFromJson(Map<String, dynamic> json) {
  return _LightProviderModel.fromJson(json);
}

/// @nodoc
mixin _$LightProviderModel {
  String? get id => throw _privateConstructorUsedError;
  set id(String? value) => throw _privateConstructorUsedError;
  String? get nameEn => throw _privateConstructorUsedError;
  set nameEn(String? value) => throw _privateConstructorUsedError;
  String? get nameAr => throw _privateConstructorUsedError;
  set nameAr(String? value) => throw _privateConstructorUsedError;
  String? get thumbnail => throw _privateConstructorUsedError;
  set thumbnail(String? value) => throw _privateConstructorUsedError;
  List<String> get categoryIds => throw _privateConstructorUsedError;
  set categoryIds(List<String> value) => throw _privateConstructorUsedError;
  bool get isVerified => throw _privateConstructorUsedError;
  set isVerified(bool value) => throw _privateConstructorUsedError;

  /// Serializes this LightProviderModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LightProviderModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LightProviderModelCopyWith<LightProviderModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LightProviderModelCopyWith<$Res> {
  factory $LightProviderModelCopyWith(
          LightProviderModel value, $Res Function(LightProviderModel) then) =
      _$LightProviderModelCopyWithImpl<$Res, LightProviderModel>;
  @useResult
  $Res call(
      {String? id,
      String? nameEn,
      String? nameAr,
      String? thumbnail,
      List<String> categoryIds,
      bool isVerified});
}

/// @nodoc
class _$LightProviderModelCopyWithImpl<$Res, $Val extends LightProviderModel>
    implements $LightProviderModelCopyWith<$Res> {
  _$LightProviderModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LightProviderModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? nameEn = freezed,
    Object? nameAr = freezed,
    Object? thumbnail = freezed,
    Object? categoryIds = null,
    Object? isVerified = null,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      nameEn: freezed == nameEn
          ? _value.nameEn
          : nameEn // ignore: cast_nullable_to_non_nullable
              as String?,
      nameAr: freezed == nameAr
          ? _value.nameAr
          : nameAr // ignore: cast_nullable_to_non_nullable
              as String?,
      thumbnail: freezed == thumbnail
          ? _value.thumbnail
          : thumbnail // ignore: cast_nullable_to_non_nullable
              as String?,
      categoryIds: null == categoryIds
          ? _value.categoryIds
          : categoryIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      isVerified: null == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LightProviderModelImplCopyWith<$Res>
    implements $LightProviderModelCopyWith<$Res> {
  factory _$$LightProviderModelImplCopyWith(_$LightProviderModelImpl value,
          $Res Function(_$LightProviderModelImpl) then) =
      __$$LightProviderModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      String? nameEn,
      String? nameAr,
      String? thumbnail,
      List<String> categoryIds,
      bool isVerified});
}

/// @nodoc
class __$$LightProviderModelImplCopyWithImpl<$Res>
    extends _$LightProviderModelCopyWithImpl<$Res, _$LightProviderModelImpl>
    implements _$$LightProviderModelImplCopyWith<$Res> {
  __$$LightProviderModelImplCopyWithImpl(_$LightProviderModelImpl _value,
      $Res Function(_$LightProviderModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of LightProviderModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? nameEn = freezed,
    Object? nameAr = freezed,
    Object? thumbnail = freezed,
    Object? categoryIds = null,
    Object? isVerified = null,
  }) {
    return _then(_$LightProviderModelImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      nameEn: freezed == nameEn
          ? _value.nameEn
          : nameEn // ignore: cast_nullable_to_non_nullable
              as String?,
      nameAr: freezed == nameAr
          ? _value.nameAr
          : nameAr // ignore: cast_nullable_to_non_nullable
              as String?,
      thumbnail: freezed == thumbnail
          ? _value.thumbnail
          : thumbnail // ignore: cast_nullable_to_non_nullable
              as String?,
      categoryIds: null == categoryIds
          ? _value.categoryIds
          : categoryIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      isVerified: null == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LightProviderModelImpl implements _LightProviderModel {
  _$LightProviderModelImpl(
      {this.id,
      this.nameEn,
      this.nameAr,
      this.thumbnail,
      this.categoryIds = const [],
      this.isVerified = false});

  factory _$LightProviderModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LightProviderModelImplFromJson(json);

  @override
  String? id;
  @override
  String? nameEn;
  @override
  String? nameAr;
  @override
  String? thumbnail;
  @override
  @JsonKey()
  List<String> categoryIds;
  @override
  @JsonKey()
  bool isVerified;

  @override
  String toString() {
    return 'LightProviderModel(id: $id, nameEn: $nameEn, nameAr: $nameAr, thumbnail: $thumbnail, categoryIds: $categoryIds, isVerified: $isVerified)';
  }

  /// Create a copy of LightProviderModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LightProviderModelImplCopyWith<_$LightProviderModelImpl> get copyWith =>
      __$$LightProviderModelImplCopyWithImpl<_$LightProviderModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LightProviderModelImplToJson(
      this,
    );
  }
}

abstract class _LightProviderModel implements LightProviderModel {
  factory _LightProviderModel(
      {String? id,
      String? nameEn,
      String? nameAr,
      String? thumbnail,
      List<String> categoryIds,
      bool isVerified}) = _$LightProviderModelImpl;

  factory _LightProviderModel.fromJson(Map<String, dynamic> json) =
      _$LightProviderModelImpl.fromJson;

  @override
  String? get id;
  set id(String? value);
  @override
  String? get nameEn;
  set nameEn(String? value);
  @override
  String? get nameAr;
  set nameAr(String? value);
  @override
  String? get thumbnail;
  set thumbnail(String? value);
  @override
  List<String> get categoryIds;
  set categoryIds(List<String> value);
  @override
  bool get isVerified;
  set isVerified(bool value);

  /// Create a copy of LightProviderModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LightProviderModelImplCopyWith<_$LightProviderModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
