// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversation_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ConversationResponseImpl _$$ConversationResponseImplFromJson(
  Map<String, dynamic> json,
) => _$ConversationResponseImpl(
  id: json['id'] as String,
  title: json['title'] as String?,
  isDirect: json['isDirect'] as bool? ?? false,
  directKey: json['directKey'] as String?,
  lastMessageAt: json['lastMessageAt'] == null
      ? null
      : DateTime.parse(json['lastMessageAt'] as String),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  participants:
      (json['participants'] as List<dynamic>?)
          ?.map(
            (e) => ConversationParticipant.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  messages:
      (json['messages'] as List<dynamic>?)
          ?.map((e) => ConversationMessage.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ConversationResponseImplToJson(
  _$ConversationResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'isDirect': instance.isDirect,
  'directKey': instance.directKey,
  'lastMessageAt': instance.lastMessageAt?.toIso8601String(),
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
  'participants': instance.participants,
  'messages': instance.messages,
};

_$ConversationParticipantImpl _$$ConversationParticipantImplFromJson(
  Map<String, dynamic> json,
) => _$ConversationParticipantImpl(
  id: json['id'] as String,
  conversationId: json['conversationId'] as String,
  userId: json['userId'] as String,
  role: json['role'] as String? ?? 'member',
  lastReadAt: json['lastReadAt'] == null
      ? null
      : DateTime.parse(json['lastReadAt'] as String),
  deletedAt: json['deletedAt'] == null
      ? null
      : DateTime.parse(json['deletedAt'] as String),
  mutedUntil: json['mutedUntil'] == null
      ? null
      : DateTime.parse(json['mutedUntil'] as String),
  user: json['user'] == null
      ? null
      : ConversationUser.fromJson(json['user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$ConversationParticipantImplToJson(
  _$ConversationParticipantImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'conversationId': instance.conversationId,
  'userId': instance.userId,
  'role': instance.role,
  'lastReadAt': instance.lastReadAt?.toIso8601String(),
  'deletedAt': instance.deletedAt?.toIso8601String(),
  'mutedUntil': instance.mutedUntil?.toIso8601String(),
  'user': instance.user,
};

_$ConversationUserImpl _$$ConversationUserImplFromJson(
  Map<String, dynamic> json,
) => _$ConversationUserImpl(
  id: json['id'] as String,
  firstName: json['firstName'] as String?,
  lastName: json['lastName'] as String?,
  profilePictureUrl: json['profilePictureUrl'] as String?,
  email: json['email'] as String?,
  role: json['role'] as String?,
);

Map<String, dynamic> _$$ConversationUserImplToJson(
  _$ConversationUserImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'profilePictureUrl': instance.profilePictureUrl,
  'email': instance.email,
  'role': instance.role,
};

_$ConversationMessageImpl _$$ConversationMessageImplFromJson(
  Map<String, dynamic> json,
) => _$ConversationMessageImpl(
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
);

Map<String, dynamic> _$$ConversationMessageImplToJson(
  _$ConversationMessageImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'senderId': instance.senderId,
  'conversationId': instance.conversationId,
  'subject': instance.subject,
  'body': instance.body,
  'type': instance.type,
  'readAt': instance.readAt?.toIso8601String(),
  'createdAt': instance.createdAt.toIso8601String(),
};
