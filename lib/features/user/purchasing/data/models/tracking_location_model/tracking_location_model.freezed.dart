// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tracking_location_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

TrackingLocationModel _$TrackingLocationModelFromJson(
    Map<String, dynamic> json) {
  return _TrackingLocationModel.fromJson(json);
}

/// @nodoc
mixin _$TrackingLocationModel {
  String get lat => throw _privateConstructorUsedError;
  String get lng => throw _privateConstructorUsedError;
  @JsonKey(name: "recorded_at")
  String get recordedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TrackingLocationModelCopyWith<TrackingLocationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TrackingLocationModelCopyWith<$Res> {
  factory $TrackingLocationModelCopyWith(TrackingLocationModel value,
          $Res Function(TrackingLocationModel) then) =
      _$TrackingLocationModelCopyWithImpl<$Res, TrackingLocationModel>;
  @useResult
  $Res call(
      {String lat,
      String lng,
      @JsonKey(name: "recorded_at") String recordedAt});
}

/// @nodoc
class _$TrackingLocationModelCopyWithImpl<$Res,
        $Val extends TrackingLocationModel>
    implements $TrackingLocationModelCopyWith<$Res> {
  _$TrackingLocationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lat = null,
    Object? lng = null,
    Object? recordedAt = null,
  }) {
    return _then(_value.copyWith(
      lat: null == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as String,
      lng: null == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as String,
      recordedAt: null == recordedAt
          ? _value.recordedAt
          : recordedAt // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_TrackingLocationModelCopyWith<$Res>
    implements $TrackingLocationModelCopyWith<$Res> {
  factory _$$_TrackingLocationModelCopyWith(_$_TrackingLocationModel value,
          $Res Function(_$_TrackingLocationModel) then) =
      __$$_TrackingLocationModelCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String lat,
      String lng,
      @JsonKey(name: "recorded_at") String recordedAt});
}

/// @nodoc
class __$$_TrackingLocationModelCopyWithImpl<$Res>
    extends _$TrackingLocationModelCopyWithImpl<$Res, _$_TrackingLocationModel>
    implements _$$_TrackingLocationModelCopyWith<$Res> {
  __$$_TrackingLocationModelCopyWithImpl(_$_TrackingLocationModel _value,
      $Res Function(_$_TrackingLocationModel) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lat = null,
    Object? lng = null,
    Object? recordedAt = null,
  }) {
    return _then(_$_TrackingLocationModel(
      lat: null == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as String,
      lng: null == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as String,
      recordedAt: null == recordedAt
          ? _value.recordedAt
          : recordedAt // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$_TrackingLocationModel extends _TrackingLocationModel {
  _$_TrackingLocationModel(
      {required this.lat,
      required this.lng,
      @JsonKey(name: "recorded_at") required this.recordedAt})
      : super._();

  factory _$_TrackingLocationModel.fromJson(Map<String, dynamic> json) =>
      _$$_TrackingLocationModelFromJson(json);

  @override
  final String lat;
  @override
  final String lng;
  @override
  @JsonKey(name: "recorded_at")
  final String recordedAt;

  @override
  String toString() {
    return 'TrackingLocationModel(lat: $lat, lng: $lng, recordedAt: $recordedAt)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_TrackingLocationModel &&
            (identical(other.lat, lat) || other.lat == lat) &&
            (identical(other.lng, lng) || other.lng == lng) &&
            (identical(other.recordedAt, recordedAt) ||
                other.recordedAt == recordedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, lat, lng, recordedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_TrackingLocationModelCopyWith<_$_TrackingLocationModel> get copyWith =>
      __$$_TrackingLocationModelCopyWithImpl<_$_TrackingLocationModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_TrackingLocationModelToJson(
      this,
    );
  }
}

abstract class _TrackingLocationModel extends TrackingLocationModel {
  factory _TrackingLocationModel(
          {required final String lat,
          required final String lng,
          @JsonKey(name: "recorded_at") required final String recordedAt}) =
      _$_TrackingLocationModel;
  _TrackingLocationModel._() : super._();

  factory _TrackingLocationModel.fromJson(Map<String, dynamic> json) =
      _$_TrackingLocationModel.fromJson;

  @override
  String get lat;
  @override
  String get lng;
  @override
  @JsonKey(name: "recorded_at")
  String get recordedAt;
  @override
  @JsonKey(ignore: true)
  _$$_TrackingLocationModelCopyWith<_$_TrackingLocationModel> get copyWith =>
      throw _privateConstructorUsedError;
}
