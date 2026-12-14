import 'package:flutter_tdd/core/models/api_model/base_api_model.dart';
import 'package:flutter_tdd/features/user/purchasing/domain/models/tracking_location_domain_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'tracking_location_model.freezed.dart';

part 'tracking_location_model.g.dart';

@freezed
class TrackingLocationModel extends BaseApiModel<TrackingLocationDomainModel>
    with _$TrackingLocationModel {
  TrackingLocationModel._();

  @JsonSerializable(explicitToJson: true)
  factory TrackingLocationModel({
    required String lat,
    required String lng,
    @JsonKey(name: "recorded_at") required String recordedAt,
  }) = _TrackingLocationModel;

  factory TrackingLocationModel.fromJson(Map<String, dynamic> json) =>
      _$TrackingLocationModelFromJson(json);

  @override
  TrackingLocationDomainModel toDomainModel() {
    return TrackingLocationDomainModel(
      lat: lat,
      lng: lng,
      recordedAt: recordedAt,
    );
  }
}
