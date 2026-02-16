// ignore_for_file: invalid_annotation_target

import '../export.dart';

part 'notification_response.freezed.dart';
part 'notification_response.g.dart';

@freezed
class NotificationResponse with _$NotificationResponse {
  const factory NotificationResponse({
    required String id,
    required String userId,
    String? actorId,
    required String type,
    required String title,
    String? body,
    Map<String, dynamic>? data,
    @Default(false) bool isRead,
    DateTime? readAt,
    required DateTime createdAt,
    NotificationActor? actor,
    NotificationActor? user,
  }) = _NotificationResponse;

  factory NotificationResponse.fromJson(Map<String, dynamic> json) =>
      _$NotificationResponseFromJson(json);
}

@freezed
class NotificationActor with _$NotificationActor {
  const factory NotificationActor({
    required String id,
    String? firstName,
    String? lastName,
    String? profilePictureUrl,
    String? associationName,
    String? role,
  }) = _NotificationActor;

  factory NotificationActor.fromJson(Map<String, dynamic> json) =>
      _$NotificationActorFromJson(json);
}

extension NotificationResponseExtension on NotificationResponse {
  String get actorName {
    if (actor == null) return 'System';
    final first = actor!.firstName ?? '';
    final last = actor!.lastName ?? '';
    final full = '$first $last'.trim();
    return full.isNotEmpty ? full : (actor!.associationName ?? 'Unknown');
  }

  String get actorInitials {
    if (actor == null) return 'S';
    final first = actor!.firstName ?? '';
    final last = actor!.lastName ?? '';
    if (first.isNotEmpty && last.isNotEmpty) {
      return '${first[0]}${last[0]}'.toUpperCase();
    }
    if (first.isNotEmpty) return first[0].toUpperCase();
    return 'U';
  }

  String get displayTime {
    final now = DateTime.now();
    final diff = now.difference(createdAt);

    if (diff.inSeconds < 60) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    if (diff.inDays < 30) return '${(diff.inDays / 7).floor()}w ago';
    return '${(diff.inDays / 30).floor()}mo ago';
  }

  IconData get typeIcon {
    switch (type) {
      case 'message':
      case 'conversation':
        return Icons.mail_outline;
      case 'invoice':
        return Icons.receipt_long_outlined;
      case 'schedule':
        return Icons.calendar_today_outlined;
      case 'vacation':
        return Icons.beach_access_outlined;
      case 'linkRequest':
        return Icons.person_add_outlined;
      case 'linkRequestAccepted':
        return Icons.how_to_reg_outlined;
      case 'profileChange':
        return Icons.edit_outlined;
      case 'system':
        return Icons.info_outline;
      default:
        return Icons.notifications_outlined;
    }
  }

  Color get typeColor {
    switch (type) {
      case 'message':
      case 'conversation':
        return const Color(0xFF2196F3);
      case 'invoice':
        return const Color(0xFF4CAF50);
      case 'schedule':
        return const Color(0xFFFF9800);
      case 'vacation':
        return const Color(0xFF9C27B0);
      case 'linkRequest':
        return const Color(0xFF00BCD4);
      case 'linkRequestAccepted':
        return const Color(0xFF8BC34A);
      case 'profileChange':
        return const Color(0xFFFF5722);
      case 'system':
        return const Color(0xFF607D8B);
      default:
        return const Color(0xFF9E9E9E);
    }
  }

  bool get isLinkRequest => type == 'linkRequest';
  bool get isMessage => type == 'message' || type == 'conversation';
}
