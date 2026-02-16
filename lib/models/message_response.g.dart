// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MessageResponseImpl _$$MessageResponseImplFromJson(
  Map<String, dynamic> json,
) => _$MessageResponseImpl(
  id: json['id'] as String,
  senderId: json['senderId'] as String,
  conversationId: json['conversationId'] as String,
  subject: json['subject'] as String?,
  body: json['body'] as String,
  type: json['type'] as String? ?? 'general',
  readAt: json['readAt'] == null
      ? null
      : DateTime.parse(json['readAt'] as String),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$$MessageResponseImplToJson(
  _$MessageResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'senderId': instance.senderId,
  'conversationId': instance.conversationId,
  'subject': instance.subject,
  'body': instance.body,
  'type': instance.type,
  'readAt': instance.readAt?.toIso8601String(),
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
};
