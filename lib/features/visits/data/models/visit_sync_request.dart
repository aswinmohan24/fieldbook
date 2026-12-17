import 'package:json_annotation/json_annotation.dart';

part 'visit_sync_request.g.dart';

@JsonSerializable(createToJson: false)
class VisitAcknowledgement {
  const VisitAcknowledgement(this.id);
  final String id;
  factory VisitAcknowledgement.fromJson(Map<String, dynamic> json) =>
      _$VisitAcknowledgementFromJson(json);
}

@JsonSerializable()
class VisitSyncRequest {
  const VisitSyncRequest({
    required this.id,
    required this.shopName,
    required this.outcome,
    required this.note,
    required this.createdAt,
    this.photoAttached = false,
  });
  final String id;
  final String shopName;
  final String outcome;
  final String note;
  final String createdAt;
  final bool photoAttached;
  factory VisitSyncRequest.fromJson(Map<String, dynamic> json) =>
      _$VisitSyncRequestFromJson(json);
  Map<String, dynamic> toJson() => _$VisitSyncRequestToJson(this);
}
