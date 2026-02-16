import 'package:crologio/export.dart';

class MessageApiClient {
  final _log = Logger('MessageApiClient');

  Future<List<ConversationResponse>> fetchConversations() async {
    try {
      _log.info('Fetching all conversations');

      final response = await dioClient.dio.get(ApiConstants.getConversations);

      final List<dynamic> data = response.data;
      return data.map((json) => ConversationResponse.fromJson(json)).toList();
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to fetch conversations');
    }
  }

  Future<ConversationResponse> fetchConversation(String id) async {
    try {
      _log.info('Fetching conversation $id');

      final response = await dioClient.dio.get(
        '${ApiConstants.getConversation}/$id',
      );

      return ConversationResponse.fromJson(response.data);
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to fetch conversation');
    }
  }

  Future<MessagePageResponse> fetchMessages(
    String convoId, {
    int page = 0,
  }) async {
    try {
      _log.info('Fetching messages for conversation $convoId, page $page');

      final response = await dioClient.dio.get(
        '${ApiConstants.messagesBase}/$convoId',
        queryParameters: {'page': page},
      );

      final data = response.data as Map<String, dynamic>;
      final List<dynamic> messagesJson = data['messages'] ?? [];
      final messages = messagesJson
          .map((json) => MessageResponse.fromJson(json))
          .toList();

      return MessagePageResponse(
        messages: messages,
        hasNext: data['hasNext'] as bool? ?? false,
        totalPages: data['totalPages'] as int? ?? 0,
      );
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to fetch messages');
    }
  }

  Future<Map<String, int>> fetchUnreadMap() async {
    try {
      _log.info('Fetching conversations unread map');

      final response = await dioClient.dio.get(
        ApiConstants.getConversationsUnreadMap,
      );

      final Map<String, dynamic> data = response.data;
      return data.map((key, value) => MapEntry(key, value as int));
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to fetch unread map');
    }
  }

  Future<MessageResponse> sendMessage(String convoId, String body) async {
    try {
      _log.info('Sending message to conversation $convoId');

      final response = await dioClient.dio.post(
        ApiConstants.sendMessage,
        data: {'convoId': convoId, 'body': body},
      );

      return MessageResponse.fromJson(response.data);
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to send message');
    }
  }

  Future<ConversationResponse> createConversation(String userBId) async {
    try {
      _log.info('Creating conversation with user $userBId');

      final response = await dioClient.dio.post(
        ApiConstants.createConversation,
        data: {'userB': userBId},
      );

      return ConversationResponse.fromJson(response.data);
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to create conversation');
    }
  }

  Future<MessageResponse> sendCreateConvoMessage(
    String receiverId,
    String body,
  ) async {
    try {
      _log.info('Creating conversation and sending message to $receiverId');

      final response = await dioClient.dio.post(
        ApiConstants.sendCreateConversationMessage,
        data: {'receiverId': receiverId, 'body': body},
      );

      return MessageResponse.fromJson(response.data);
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to create conversation and send message');
    }
  }

  Future<List<CoachStudent>> fetchStudents() async {
    try {
      _log.info('Fetching students for new conversation');

      final response = await dioClient.dio.get(ApiConstants.getStudents);

      final List<dynamic> data = response.data;
      return data.map((json) => CoachStudent.fromJson(json)).toList();
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to fetch students');
    }
  }

  Future<List<CoachStudent>> fetchStudentCoaches() async {
    try {
      _log.info('Fetching coaches for new conversation');

      final response = await dioClient.dio.get(ApiConstants.getStudentCoaches);

      final List<dynamic> data = response.data;
      return data.map((json) => CoachStudent.fromJson(json)).toList();
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to fetch coaches');
    }
  }

  Future<void> markAsRead(String convoId) async {
    try {
      _log.info('Marking conversation $convoId as read');

      await dioClient.dio.patch('${ApiConstants.messagesBase}/$convoId');
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to mark conversation as read');
    }
  }

  Future<void> deleteConversation(String convoId) async {
    try {
      _log.info('Deleting conversation $convoId');

      await dioClient.dio.delete('${ApiConstants.messagesBase}/$convoId');
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to delete conversation');
    }
  }
}

class MessagePageResponse {
  final List<MessageResponse> messages;
  final bool hasNext;
  final int totalPages;

  const MessagePageResponse({
    required this.messages,
    required this.hasNext,
    required this.totalPages,
  });
}
