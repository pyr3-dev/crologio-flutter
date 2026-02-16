// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NotificationResponseImpl _$$NotificationResponseImplFromJson(
  Map<String, dynamic> json,
) => _$NotificationResponseImpl(
  id: json['id'] as String,
  userId: json['userId'] as String,
  actorId: json['actorId'] as String?,
  type: json['type'] as String,
  title: json['title'] as String,
  body: json['body'] as String?,
  data: json['data'] as Map<String, dynamic>?,
  isRead: json['isRead'] as bool? ?? false,
  readAt: json['readAt'] == null
      ? null
      : DateTime.parse(json['readAt'] as String),
  createdAt: DateTime.parse(json['createdAt'] as String),
  actor: json['actor'] == null
      ? null
      : NotificationActor.fromJson(json['actor'] as Map<String, dynamic>),
  user: json['user'] == null
      ? null
      : NotificationActor.fromJson(json['user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$NotificationResponseImplToJson(
  _$NotificationResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'userId': instance.userId,
  'actorId': instance.actorId,
  'type': instance.type,
  'title': instance.title,
  'body': instance.body,
  'data': instance.data,
  'isRead': instance.isRead,
  'readAt': instance.readAt?.toIso8601String(),
  'createdAt': instance.createdAt.toIso8601String(),
  'actor': instance.actor,
  'user': instance.user,
};

_$NotificationActorImpl _$$NotificationActorImplFromJson(
  Map<String, dynamic> json,
) => _$NotificationActorImpl(
  id: json['id'] as String,
  firstName: json['firstName'] as String?,
  lastName: json['lastName'] as String?,
  profilePictureUrl: json['profilePictureUrl'] as String?,
  associationName: json['associationName'] as String?,
  role: json['role'] as String?,
);

Map<String, dynamic> _$$NotificationActorImplToJson(
  _$NotificationActorImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'profilePictureUrl': instance.profilePictureUrl,
  'associationName': instance.associationName,
  'role': instance.role,
};
