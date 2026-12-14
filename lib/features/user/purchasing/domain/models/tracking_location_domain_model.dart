import 'package:flutter_tdd/core/models/domain_model/base_domain_model.dart';

class TrackingLocationDomainModel extends BaseDomainModel {
  final String lat;
  final String lng;
  final String recordedAt;

  TrackingLocationDomainModel({
    required this.lat,
    required this.lng,
    required this.recordedAt,
  });
}
