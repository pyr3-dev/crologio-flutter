import 'package:crologio/export.dart';
import 'package:crologio/presentation/coach/messages/message_controller.dart';

class MessageScreen extends GetView<MessageController> {
  const MessageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1F4D6A),
        title: const Text(
          'Messages',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_comment_outlined, color: Colors.white),
            tooltip: 'Add Conversation',
            onPressed: () => _showNewConversationSheet(context),
          ),
        ],
      ),
      body: Obx(() {
        controller.unreadMap.length;
        controller.deletingConversationIds.length;

        if (controller.isLoading.value) {
          return Center(
            child: CircularAnimationIndicator(
              size: 50,
              color: CrologioTheme.primaryColor,
            ),
          );
        }

        if (controller.errorMessage.value != null) {
          return RefreshIndicator(
            onRefresh: controller.refreshConversations,
            child: _ErrorState(
              message: controller.errorMessage.value!,
              onRetry: controller.refreshConversations,
            ),
          );
        }

        if (controller.conversations.isEmpty) {
          return RefreshIndicator(
            onRefresh: controller.refreshConversations,
            child: const _EmptyState(),
          );
        }

        return RefreshIndicator(
          onRefresh: controller.refreshConversations,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: controller.conversations.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final conversation = controller.conversations[index];
              final unreadCount = controller.unreadMap[conversation.id] ?? 0;

              return _ConversationTile(
                conversation: conversation,
                unreadCount: unreadCount,
                onTap: () async {
                  controller.markConversationAsRead(conversation.id);
                  await Get.toNamed(
                    AppRoutes.chat,
                    arguments: {
                      'conversationId': conversation.id,
                      'participantName': conversation.otherParticipantName,
                    },
                  );
                  controller.refreshUnreadMap();
                },
              );
            },
          ),
        );
      }),
    );
  }

  void _showNewConversationSheet(BuildContext context) {
    controller.fetchContacts();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        minChildSize: 0.4,
        maxChildSize: 0.85,
        expand: false,
        builder: (context, scrollController) {
          return _NewConversationSheet(
            controller: controller,
            scrollController: scrollController,
          );
        },
      ),
    );
  }
}

class _NewConversationSheet extends StatelessWidget {
  final MessageController controller;
  final ScrollController scrollController;

  const _NewConversationSheet({
    required this.controller,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Drag handle
        Container(
          margin: const EdgeInsets.only(top: 12),
          width: 40,
          height: 4,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(height: 16),
        // Header
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Add New Conversation',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1F4D6A),
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Start a conversation by selecting participants and sending a message.',
                style: TextStyle(fontSize: 13, color: Colors.grey),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        // Contact list
        Expanded(
          child: Obx(() {
            if (controller.isLoadingContacts.value) {
              return Center(
                child: CircularAnimationIndicator(
                  size: 40,
                  color: CrologioTheme.primaryColor,
                ),
              );
            }

            if (controller.contacts.isEmpty) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.person_off_outlined,
                        size: 48,
                        color: Colors.grey.shade400,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'No contacts found',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            return ListView.separated(
              controller: scrollController,
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: controller.contacts.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final contact = controller.contacts[index];
                return _ContactTile(
                  contact: contact,
                  isCreating: controller.isCreatingConversation.value,
                  onTap: () => controller.startConversation(contact),
                );
              },
            );
          }),
        ),
      ],
    );
  }
}

class _ContactTile extends StatelessWidget {
  final CoachStudent contact;
  final bool isCreating;
  final VoidCallback onTap;

  const _ContactTile({
    required this.contact,
    required this.isCreating,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final initials =
        '${contact.firstName.isNotEmpty ? contact.firstName[0] : ''}'
        '${contact.lastName.isNotEmpty ? contact.lastName[0] : ''}';

    return InkWell(
      onTap: isCreating ? null : onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          children: [
            // Avatar
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFF1F4D6A).withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: contact.profilePictureUrl != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(100.0)),
                      child: Image(
                        image: NetworkImage(contact.fullProfilePictureUrl!),
                        fit: BoxFit.cover,
                      ),
                    )
                  : Text(
                      initials.toUpperCase(),
                      style: const TextStyle(
                        color: Color(0xFF1F4D6A),
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
            ),
            const SizedBox(width: 14),
            // Name
            Expanded(
              child: Text(
                contact.fullName,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ),
            // Arrow
            Icon(Icons.chevron_right, color: Colors.grey.shade400, size: 24),
          ],
        ),
      ),
    );
  }
}

class _ConversationTile extends StatelessWidget {
  final ConversationResponse conversation;
  final int unreadCount;
  final VoidCallback onTap;

  const _ConversationTile({
    required this.conversation,
    required this.unreadCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final hasUnread = unreadCount > 0;

    return InkWell(
      onTap: onTap,
      child: Container(
        color: hasUnread ? const Color(0xFFE8F4FD) : Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFF1F4D6A).withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: conversation.otherParticipantProfilePictureUrl != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(100.0)),
                      child: Image(
                        image: NetworkImage(
                          conversation.otherParticipantProfilePictureUrl!,
                        ),
                        fit: BoxFit.cover,
                      ),
                    )
                  : Text(
                      conversation.otherParticipantInitials,
                      style: const TextStyle(
                        color: Color(0xFF1F4D6A),
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
            ),
            const SizedBox(width: 12),

            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          conversation.otherParticipantName,
                          style: TextStyle(
                            fontWeight: hasUnread
                                ? FontWeight.w700
                                : FontWeight.w500,
                            fontSize: 15,
                            color: Colors.black87,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        conversation.displayTime,
                        style: TextStyle(
                          fontSize: 12,
                          color: hasUnread
                              ? const Color(0xFF1F4D6A)
                              : Colors.grey.shade500,
                          fontWeight: hasUnread
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          conversation.lastMessagePreview,
                          style: TextStyle(
                            fontSize: 13,
                            color: hasUnread
                                ? Colors.black87
                                : Colors.grey.shade600,
                            fontWeight: hasUnread
                                ? FontWeight.w500
                                : FontWeight.normal,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (hasUnread) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1F4D6A),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            unreadCount > 99 ? '99+' : unreadCount.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorState({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.6,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 64, color: Colors.red.shade400),
              const SizedBox(height: 16),
              Text(
                'Error Loading Messages',
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  message,
                  textAlign: TextAlign.center,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: Colors.grey.shade600,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E4B66),
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.6,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.chat_bubble_outline,
                size: 64,
                color: Colors.grey.shade400,
              ),
              const SizedBox(height: 16),
              Text(
                'No Messages',
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Start a conversation!',
                style: context.textTheme.bodyMedium?.copyWith(
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
