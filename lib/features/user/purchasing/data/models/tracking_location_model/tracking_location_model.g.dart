// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tracking_location_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$_TrackingLocationModel _$$_TrackingLocationModelFromJson(
        Map<String, dynamic> json) =>
    _$_TrackingLocationModel(
      lat: json['lat'] as String,
      lng: json['lng'] as String,
      recordedAt: json['recorded_at'] as String,
    );

Map<String, dynamic> _$$_TrackingLocationModelToJson(
        _$_TrackingLocationModel instance) =>
    <String, dynamic>{
      'lat': instance.lat,
      'lng': instance.lng,
      'recorded_at': instance.recordedAt,
    };
