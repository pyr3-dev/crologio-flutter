import 'package:crologio/export.dart';

class NotificationController extends GetxController {
  final _log = Logger('NotificationController');

  final notifications = <NotificationResponse>[].obs;
  final isLoading = false.obs;
  final errorMessage = Rx<String?>(null);
  final markingAsReadId = Rx<String?>(null);
  final isMarkingAllAsRead = false.obs;
  final deletingNotificationIds = <String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    _fetchNotifications();
    _subscribeToSocketEvents();
  }

  @override
  void onClose() {
    _unsubscribeFromSocketEvents();
    super.onClose();
  }

  void _subscribeToSocketEvents() {
    socketService.onNotificationCreated = _onNotificationCreated;
    socketService.onNotificationUpdated = _onNotificationUpdated;
    socketService.onNotificationDeleted = _onNotificationDeleted;
    socketService.onNotificationRead = _onNotificationRead;
  }

  void _unsubscribeFromSocketEvents() {
    socketService.onNotificationCreated = null;
    socketService.onNotificationUpdated = null;
    socketService.onNotificationDeleted = null;
    socketService.onNotificationRead = null;
  }

  void _onNotificationCreated(NotificationResponse notification) {
    notifications.insert(0, notification);
  }

  void _onNotificationUpdated(NotificationResponse notification) {
    final index = notifications.indexWhere((n) => n.id == notification.id);
    if (index != -1) {
      // Existing notification — update in place
      notifications[index] = notification;
    } else {
      // New notification — insert at top
      notifications.insert(0, notification);
    }
  }

  void _onNotificationDeleted(String notificationId) {
    final index = notifications.indexWhere((n) => n.id == notificationId);
    if (index != -1) {
      notifications.removeAt(index);
    }
  }

  void _onNotificationRead(String notificationId) {
    final index = notifications.indexWhere((n) => n.id == notificationId);
    if (index != -1) {
      final notification = notifications[index];
      if (!notification.isRead) {
        notifications[index] = notification.copyWith(
          isRead: true,
          readAt: DateTime.now(),
        );
      }
    }
  }

  Future<void> _fetchNotifications() async {
    try {
      isLoading.value = true;
      errorMessage.value = null;
      final data = await notificationApiClient.fetchAllNotifications();
      notifications.assignAll(data);
      // Sync unread count from actual data to ensure accuracy
      socketService.unreadCount.value = data.where((n) => !n.isRead).length;
    } catch (e) {
      _log.warning('Failed to fetch notifications: $e');
      errorMessage.value = 'Failed to load notifications';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshNotifications() async {
    await _fetchNotifications();
  }

  Future<void> markAsRead(String id) async {
    if (markingAsReadId.value != null ||
        isMarkingAllAsRead.value ||
        deletingNotificationIds.contains(id)) {
      return;
    }

    try {
      markingAsReadId.value = id;
      final updated = await notificationApiClient.markAsRead(id);
      final index = notifications.indexWhere((n) => n.id == id);
      if (index != -1) {
        notifications[index] = updated;
      }
      // Sync count from actual data for immediate UI feedback
      socketService.unreadCount.value = notifications
          .where((n) => !n.isRead)
          .length;
    } catch (e) {
      _log.warning('Failed to mark notification as read: $e');
      ShowCustomToast().showErrorToast(description: 'Failed to mark as read');
    } finally {
      if (markingAsReadId.value == id) {
        markingAsReadId.value = null;
      }
    }
  }

  Future<void> markAllAsRead() async {
    if (isMarkingAllAsRead.value ||
        markingAsReadId.value != null ||
        deletingNotificationIds.isNotEmpty) {
      return;
    }

    try {
      isMarkingAllAsRead.value = true;
      await notificationApiClient.markAllAsRead();
      notifications.value = notifications
          .map((n) => n.copyWith(isRead: true, readAt: DateTime.now()))
          .toList();
      socketService.unreadCount.value = 0;
    } catch (e) {
      _log.warning('Failed to mark all as read: $e');
      ShowCustomToast().showErrorToast(
        description: 'Failed to mark all as read',
      );
    } finally {
      isMarkingAllAsRead.value = false;
    }
  }

  Future<void> onNotificationTap(NotificationResponse notification) async {
    if (!notification.isRead) {
      await markAsRead(notification.id);
    }
    if (notification.isMessage && notification.data != null) {
      final conversationId = notification.data!['conversationId'] as String?;
      if (conversationId != null) {
        Get.toNamed(
          AppRoutes.chat,
          arguments: {
            'conversationId': conversationId,
            'participantName': notification.actorName,
          },
        );
      }
    }
  }

  Future<void> deleteNotification(String id) async {
    if (deletingNotificationIds.contains(id) || isMarkingAllAsRead.value) {
      return;
    }

    final originalIndex = notifications.indexWhere((n) => n.id == id);
    if (originalIndex == -1) return;

    final removedNotification = notifications[originalIndex];
    deletingNotificationIds.add(id);

    // Optimistically remove to keep Dismissible state and list indexes consistent.
    notifications.removeAt(originalIndex);
    socketService.unreadCount.value = notifications
        .where((n) => !n.isRead)
        .length;

    try {
      await notificationApiClient.deleteNotifications([id]);
    } catch (e) {
      _log.warning('Failed to delete notification: $e');
      if (!notifications.any((n) => n.id == id)) {
        final restoreIndex = originalIndex <= notifications.length
            ? originalIndex
            : notifications.length;
        notifications.insert(restoreIndex, removedNotification);
      }
      socketService.unreadCount.value = notifications
          .where((n) => !n.isRead)
          .length;
      ShowCustomToast().showErrorToast(
        description: 'Failed to delete notification',
      );
    } finally {
      deletingNotificationIds.remove(id);
    }
  }
}
