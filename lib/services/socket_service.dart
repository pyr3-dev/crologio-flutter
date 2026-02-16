import 'package:crologio/export.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

typedef NotificationCallback = void Function(NotificationResponse notification);
typedef NotificationIdCallback = void Function(String notificationId);
typedef MessageSentCallback = void Function(MessageResponse message);
typedef ConversationCreatedCallback =
    void Function(ConversationResponse conversation);

class SocketService {
  final _log = Logger('SocketService');

  io.Socket? _socket;
  final isConnected = false.obs;
  final unreadCount = 0.obs;

  NotificationCallback? onNotificationCreated;
  NotificationCallback? onNotificationUpdated;
  NotificationIdCallback? onNotificationDeleted;
  NotificationIdCallback? onNotificationRead;

  MessageSentCallback? onMessageSent;
  ConversationCreatedCallback? onConversationCreated;

  Future<void> connect() async {
    _fetchUnreadCount();

    if (_socket != null && _socket!.connected) {
      _log.info('Socket already connected');
      return;
    }

    try {
      final sessionCookie = await dioClient.getCookie('connect.sid');
      if (sessionCookie == null) {
        _log.warning('No connect.sid cookie found, cannot connect socket');
        return;
      }

      final baseUrl = ApiConstants.baseUrl.replaceAll('/api', '');
      _log.info(
        'Socket connecting to $baseUrl with cookie: connect.sid=${sessionCookie.value.substring(0, 20)}...',
      );

      _socket = io.io(
        baseUrl,
        io.OptionBuilder()
            .setTransports(['websocket'])
            .enableReconnection()
            .setReconnectionAttempts(10)
            .setReconnectionDelay(1000)
            .setReconnectionDelayMax(5000)
            .setExtraHeaders({'Cookie': 'connect.sid=${sessionCookie.value}'})
            .build(),
      );

      _setupEventListeners();
    } catch (e, stackTrace) {
      _log.severe('Failed to connect socket: $e', e, stackTrace);
    }
  }

  Future<void> _fetchUnreadCount() async {
    try {
      unreadCount.value = await notificationApiClient.fetchUnreadCount();
    } catch (e) {
      _log.warning('Failed to fetch unread count: $e');
    }
  }

  void _setupEventListeners() {
    _socket!.onConnect((_) {
      _log.info('Socket connected');
      isConnected.value = true;
    });

    _socket!.onDisconnect((_) {
      _log.info('Socket disconnected');
      isConnected.value = false;
    });

    _socket!.onConnectError((error) {
      _log.warning('Socket connection error: $error');
      isConnected.value = false;
    });

    _socket!.onError((error) {
      _log.warning('Socket error: $error');
    });

    // Notification events
    _socket!.on('notification:created', (data) {
      _log.info('Received notification:created');
      try {
        final notification = NotificationResponse.fromJson(
          data is Map<String, dynamic> ? data : Map<String, dynamic>.from(data),
        );
        onNotificationCreated?.call(notification);
      } catch (e) {
        _log.warning('Failed to parse notification:created: $e');
      }
      _fetchUnreadCount();
    });

    // Backend fires notification:updated for both new and updated notifications
    _socket!.on('notification:updated', (data) {
      _log.info('Received notification:updated');
      try {
        final notification = NotificationResponse.fromJson(
          data is Map<String, dynamic> ? data : Map<String, dynamic>.from(data),
        );
        onNotificationUpdated?.call(notification);
      } catch (e) {
        _log.warning('Failed to parse notification:updated: $e');
      }
      _fetchUnreadCount();
    });

    _socket!.on('notification:deleted', (data) {
      _log.info('Received notification:deleted');
      try {
        final map = data is Map<String, dynamic>
            ? data
            : Map<String, dynamic>.from(data);
        final notificationId = map['notificationId'] as String;
        onNotificationDeleted?.call(notificationId);
      } catch (e) {
        _log.warning('Failed to parse notification:deleted: $e');
      }
      _fetchUnreadCount();
    });

    _socket!.on('notification:read', (data) {
      _log.info('Received notification:read');
      try {
        final map = data is Map<String, dynamic>
            ? data
            : Map<String, dynamic>.from(data);
        final notificationId = map['notificationId'] as String;
        onNotificationRead?.call(notificationId);
      } catch (e) {
        _log.warning('Failed to parse notification:read: $e');
      }
      _fetchUnreadCount();
    });

    // Message events
    _socket!.on('message:sent', (data) {
      _log.info('Received message:sent');
      try {
        final message = MessageResponse.fromJson(
          data is Map<String, dynamic> ? data : Map<String, dynamic>.from(data),
        );
        onMessageSent?.call(message);
      } catch (e) {
        _log.warning('Failed to parse message:sent: $e');
      }
    });

    _socket!.on('conversation:created', (data) {
      _log.info('Received conversation:created');
      try {
        final conversation = ConversationResponse.fromJson(
          data is Map<String, dynamic> ? data : Map<String, dynamic>.from(data),
        );
        onConversationCreated?.call(conversation);
      } catch (e) {
        _log.warning('Failed to parse conversation:created: $e');
      }
    });
  }

  void disconnect() {
    _log.info('Disconnecting socket');
    onNotificationCreated = null;
    onNotificationUpdated = null;
    onNotificationDeleted = null;
    onNotificationRead = null;
    onMessageSent = null;
    onConversationCreated = null;
    _socket?.disconnect();
    _socket?.dispose();
    _socket = null;
    isConnected.value = false;
    unreadCount.value = 0;
  }
}
