import 'package:crologio/export.dart';

class ChatController extends GetxController {
  final _log = Logger('ChatController');

  final messages = <MessageResponse>[].obs;
  final isLoading = false.obs;
  final isSendingMessage = false.obs;
  final errorMessage = Rx<String?>(null);
  final hasNextPage = false.obs;
  final currentPage = 0.obs;

  late final String conversationId;
  late final String otherParticipantName;

  final TextEditingController textController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  String? get _currentUserId => getStorageService.getUserData()?.id;

  @override
  void onInit() {
    super.onInit();
    conversationId = Get.arguments['conversationId'] as String;
    otherParticipantName =
        Get.arguments['participantName'] as String? ?? 'Chat';
    _fetchMessages();
    _markAsRead();
    _subscribeToSocketEvents();
    scrollController.addListener(_onScroll);
  }

  @override
  void onClose() {
    _unsubscribeFromSocketEvents();
    textController.dispose();
    scrollController.dispose();
    super.onClose();
  }

  MessageSentCallback? _previousMessageSentCallback;

  void _subscribeToSocketEvents() {
    _previousMessageSentCallback = socketService.onMessageSent;
    socketService.onMessageSent = _onMessageSent;
  }

  void _unsubscribeFromSocketEvents() {
    socketService.onMessageSent = _previousMessageSentCallback;
    _previousMessageSentCallback = null;
  }

  void _onMessageSent(MessageResponse message) {
    if (message.conversationId != conversationId) return;
    // Avoid duplicates — if the real message already exists, skip
    if (messages.any((m) => m.id == message.id)) return;

    // If this is our own message, replace the optimistic temp message
    if (message.senderId == _currentUserId) {
      final tempIndex = messages.indexWhere((m) => m.id.startsWith('temp_'));
      if (tempIndex != -1) {
        messages[tempIndex] = message;
        return;
      }
    }

    messages.add(message);
    _scrollToBottom();
    // Mark as read since user is viewing the conversation
    _markAsRead();
  }

  void _onScroll() {
    if (scrollController.position.pixels <=
            scrollController.position.minScrollExtent + 50 &&
        hasNextPage.value &&
        !isLoading.value) {
      _loadMoreMessages();
    }
  }

  Future<void> _fetchMessages() async {
    try {
      isLoading.value = true;
      errorMessage.value = null;
      currentPage.value = 0;

      final result = await messageApiClient.fetchMessages(
        conversationId,
        page: 0,
      );
      messages.assignAll(result.messages);
      hasNextPage.value = result.hasNext;

      WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
    } catch (e) {
      _log.warning('Failed to fetch messages: $e');
      errorMessage.value = 'Failed to load messages';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _loadMoreMessages() async {
    if (!hasNextPage.value || isLoading.value) return;

    try {
      isLoading.value = true;
      final nextPage = currentPage.value + 1;

      final result = await messageApiClient.fetchMessages(
        conversationId,
        page: nextPage,
      );

      // Prepend older messages at the beginning
      messages.insertAll(0, result.messages);
      currentPage.value = nextPage;
      hasNextPage.value = result.hasNext;
    } catch (e) {
      _log.warning('Failed to load more messages: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _markAsRead() async {
    try {
      await messageApiClient.markAsRead(conversationId);
    } catch (e) {
      _log.warning('Failed to mark conversation as read: $e');
    }
  }

  Future<void> sendMessage() async {
    final body = textController.text.trim();
    if (body.isEmpty || isSendingMessage.value) return;

    final userId = _currentUserId;
    if (userId == null) return;

    textController.clear();
    isSendingMessage.value = true;

    // Optimistic message
    final optimisticMessage = MessageResponse(
      id: 'temp_${DateTime.now().millisecondsSinceEpoch}',
      senderId: userId,
      conversationId: conversationId,
      body: body,
      createdAt: DateTime.now(),
    );
    messages.add(optimisticMessage);
    _scrollToBottom();

    try {
      final sentMessage = await messageApiClient.sendMessage(
        conversationId,
        body,
      );
      // Replace optimistic message with real one (if socket hasn't already)
      final index = messages.indexWhere((m) => m.id == optimisticMessage.id);
      if (index != -1) {
        messages[index] = sentMessage;
      } else if (!messages.any((m) => m.id == sentMessage.id)) {
        // Neither temp nor real exists — socket may have been missed
        messages.add(sentMessage);
        _scrollToBottom();
      }
    } catch (e) {
      _log.warning('Failed to send message: $e');
      // Remove optimistic message on failure
      messages.removeWhere((m) => m.id == optimisticMessage.id);
      ShowCustomToast().showErrorToast(description: 'Failed to send message');
      // Restore text
      textController.text = body;
    } finally {
      isSendingMessage.value = false;
    }
  }

  Future<void> refreshMessages() async {
    await _fetchMessages();
  }

  void _scrollToBottom() {
    if (scrollController.hasClients) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      });
    }
  }
}
