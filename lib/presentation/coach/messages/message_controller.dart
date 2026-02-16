import 'package:crologio/export.dart';

class MessageController extends GetxController {
  final _log = Logger('MessageController');

  final conversations = <ConversationResponse>[].obs;
  final unreadMap = <String, int>{}.obs;
  final isLoading = false.obs;
  final errorMessage = Rx<String?>(null);
  final deletingConversationIds = <String>{}.obs;

  // New conversation bottom sheet state
  final contacts = <CoachStudent>[].obs;
  final isLoadingContacts = false.obs;
  final isCreatingConversation = false.obs;

  @override
  void onInit() {
    super.onInit();
    _fetchConversations();
    _subscribeToSocketEvents();
  }

  @override
  void onClose() {
    _unsubscribeFromSocketEvents();
    super.onClose();
  }

  void _subscribeToSocketEvents() {
    socketService.onMessageSent = _onMessageSent;
    socketService.onConversationCreated = _onConversationCreated;
  }

  void _unsubscribeFromSocketEvents() {
    socketService.onMessageSent = null;
    socketService.onConversationCreated = null;
  }

  void _onMessageSent(MessageResponse message) {
    final index = conversations.indexWhere(
      (c) => c.id == message.conversationId,
    );
    if (index != -1) {
      final convo = conversations[index];
      final updatedConvo = convo.copyWith(
        lastMessageAt: message.createdAt,
        messages: [
          ConversationMessage(
            id: message.id,
            senderId: message.senderId,
            conversationId: message.conversationId,
            body: message.body,
            type: message.type,
            createdAt: message.createdAt,
          ),
        ],
      );
      conversations.removeAt(index);
      conversations.insert(0, updatedConvo);

      // Increment unread if message is not from me
      final userId = getStorageService.getUserData()?.id;
      if (userId != null && message.senderId != userId) {
        unreadMap[message.conversationId] =
            (unreadMap[message.conversationId] ?? 0) + 1;
      }
    } else {
      // Conversation not in list yet — refresh to get it
      _fetchConversations();
    }
  }

  void _onConversationCreated(ConversationResponse conversation) {
    final exists = conversations.any((c) => c.id == conversation.id);
    if (!exists) {
      conversations.insert(0, conversation);
    }
  }

  Future<void> _fetchConversations() async {
    try {
      isLoading.value = true;
      errorMessage.value = null;
      final results = await Future.wait([
        messageApiClient.fetchConversations(),
        messageApiClient.fetchUnreadMap(),
      ]);
      conversations.assignAll(results[0] as List<ConversationResponse>);
      unreadMap.clear();
      unreadMap.addAll(results[1] as Map<String, int>);
    } catch (e) {
      _log.warning('Failed to fetch conversations: $e');
      errorMessage.value = 'Failed to load conversations';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshConversations() async {
    await _fetchConversations();
  }

  void markConversationAsRead(String convoId) {
    unreadMap.remove(convoId);
    unreadMap.refresh();
  }

  Future<void> fetchContacts() async {
    try {
      isLoadingContacts.value = true;
      final role = getStorageService.getUserData()?.role;
      if (role == 'coach') {
        contacts.assignAll(await messageApiClient.fetchStudents());
      } else {
        contacts.assignAll(await messageApiClient.fetchStudentCoaches());
      }
    } catch (e) {
      _log.warning('Failed to fetch contacts: $e');
      ShowCustomToast().showErrorToast(description: 'Failed to load contacts');
    } finally {
      isLoadingContacts.value = false;
    }
  }

  Future<void> startConversation(CoachStudent contact) async {
    try {
      isCreatingConversation.value = true;
      final conversation = await messageApiClient.createConversation(
        contact.id,
      );

      // Add to list if not already there
      if (!conversations.any((c) => c.id == conversation.id)) {
        conversations.insert(0, conversation);
      }

      Get.back(); // Close bottom sheet

      // Navigate to chat
      await Get.toNamed(
        AppRoutes.chat,
        arguments: {
          'conversationId': conversation.id,
          'participantName': contact.fullName,
        },
      );
      refreshUnreadMap();
    } catch (e) {
      _log.warning('Failed to create conversation: $e');
      ShowCustomToast().showErrorToast(
        description: 'Failed to start conversation',
      );
    } finally {
      isCreatingConversation.value = false;
    }
  }

  Future<void> refreshUnreadMap() async {
    try {
      final map = await messageApiClient.fetchUnreadMap();
      unreadMap.clear();
      unreadMap.addAll(map);
    } catch (e) {
      _log.warning('Failed to refresh unread map: $e');
    }
    _subscribeToSocketEvents();
  }
}
