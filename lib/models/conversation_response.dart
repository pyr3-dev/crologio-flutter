// ignore_for_file: invalid_annotation_target

import '../export.dart';

part 'conversation_response.freezed.dart';
part 'conversation_response.g.dart';

@freezed
class ConversationResponse with _$ConversationResponse {
  const factory ConversationResponse({
    required String id,
    String? title,
    @Default(false) bool isDirect,
    String? directKey,
    DateTime? lastMessageAt,
    required DateTime createdAt,
    DateTime? updatedAt,
    @Default([]) List<ConversationParticipant> participants,
    @Default([]) List<ConversationMessage> messages,
  }) = _ConversationResponse;

  factory ConversationResponse.fromJson(Map<String, dynamic> json) =>
      _$ConversationResponseFromJson(json);
}

@freezed
class ConversationParticipant with _$ConversationParticipant {
  const factory ConversationParticipant({
    required String id,
    required String conversationId,
    required String userId,
    @Default('member') String role,
    DateTime? lastReadAt,
    DateTime? deletedAt,
    DateTime? mutedUntil,
    ConversationUser? user,
  }) = _ConversationParticipant;

  factory ConversationParticipant.fromJson(Map<String, dynamic> json) =>
      _$ConversationParticipantFromJson(json);
}

@freezed
class ConversationUser with _$ConversationUser {
  const factory ConversationUser({
    required String id,
    String? firstName,
    String? lastName,
    String? profilePictureUrl,
    String? email,
    String? role,
  }) = _ConversationUser;

  factory ConversationUser.fromJson(Map<String, dynamic> json) =>
      _$ConversationUserFromJson(json);
}

@freezed
class ConversationMessage with _$ConversationMessage {
  const factory ConversationMessage({
    required String id,
    required String senderId,
    required String conversationId,
    String? subject,
    required String body,
    @Default('general') String type,
    DateTime? readAt,
    required DateTime createdAt,
  }) = _ConversationMessage;

  factory ConversationMessage.fromJson(Map<String, dynamic> json) =>
      _$ConversationMessageFromJson(json);
}

extension ConversationResponseExtension on ConversationResponse {
  String get otherParticipantName {
    if (participants.isEmpty) return 'Unknown';
    final p = participants.first;
    if (p.user == null) return 'Unknown';
    final first = p.user!.firstName ?? '';
    final last = p.user!.lastName ?? '';
    final full = '$first $last'.trim();
    return full.isNotEmpty ? full : 'Unknown';
  }

  String get otherParticipantInitials {
    if (participants.isEmpty) return 'U';
    final p = participants.first;
    if (p.user == null) return 'U';
    final first = p.user!.firstName ?? '';
    final last = p.user!.lastName ?? '';
    if (first.isNotEmpty && last.isNotEmpty) {
      return '${first[0]}${last[0]}'.toUpperCase();
    }
    if (first.isNotEmpty) return first[0].toUpperCase();
    return 'U';
  }

  String? get otherParticipantId {
    if (participants.isEmpty) return null;
    return participants.first.userId;
  }

  String? get otherParticipantProfilePictureUrl {
    if (participants.isEmpty) return null;
    return participants.first.user?.profilePictureUrl != null
        ? AppConstants.s3AvatarUrl + participants.first.user!.profilePictureUrl!
        : null;
  }

  String get lastMessagePreview {
    if (messages.isEmpty) return 'No messages yet';
    return messages.first.body;
  }

  String get displayTime {
    final date = lastMessageAt ?? createdAt;
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inSeconds < 60) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    if (diff.inDays < 30) return '${(diff.inDays / 7).floor()}w ago';
    return '${(diff.inDays / 30).floor()}mo ago';
  }
}
