// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visit_sync_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VisitAcknowledgement _$VisitAcknowledgementFromJson(
  Map<String, dynamic> json,
) => VisitAcknowledgement(json['id'] as String);

VisitSyncRequest _$VisitSyncRequestFromJson(Map<String, dynamic> json) =>
    VisitSyncRequest(
      id: json['id'] as String,
      shopName: json['shopName'] as String,
      outcome: json['outcome'] as String,
      note: json['note'] as String,
      createdAt: json['createdAt'] as String,
      photoAttached: json['photoAttached'] as bool? ?? false,
    );

Map<String, dynamic> _$VisitSyncRequestToJson(VisitSyncRequest instance) =>
    <String, dynamic>{
      'id': instance.id,
      'shopName': instance.shopName,
      'outcome': instance.outcome,
      'note': instance.note,
      'createdAt': instance.createdAt,
      'photoAttached': instance.photoAttached,
    };
