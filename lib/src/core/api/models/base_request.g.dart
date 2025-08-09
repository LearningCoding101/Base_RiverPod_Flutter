// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BaseRequest _$BaseRequestFromJson(Map<String, dynamic> json) => BaseRequest(
      requestId: json['request_id'] as String?,
      timestamp: json['timestamp'] == null
          ? null
          : DateTime.parse(json['timestamp'] as String),
      clientVersion: json['client_version'] as String?,
      platform: json['platform'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$BaseRequestToJson(BaseRequest instance) =>
    <String, dynamic>{
      'request_id': instance.requestId,
      'timestamp': instance.timestamp?.toIso8601String(),
      'client_version': instance.clientVersion,
      'platform': instance.platform,
      'metadata': instance.metadata,
    };
