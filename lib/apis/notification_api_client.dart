import 'package:crologio/export.dart';

class NotificationApiClient {
  final _log = Logger('NotificationApiClient');

  Future<List<NotificationResponse>> fetchAllNotifications() async {
    try {
      _log.info('Fetching all notifications');

      final response = await dioClient.dio.get(ApiConstants.fetchNotifications);

      final List<dynamic> data = response.data;
      return data.map((json) => NotificationResponse.fromJson(json)).toList();
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to fetch notifications');
    }
  }

  Future<int> fetchUnreadCount() async {
    try {
      _log.info('Fetching unread notification count');

      final response = await dioClient.dio.get(
        ApiConstants.unreadNotificationCount,
      );

      // Backend returns a plain number from prisma.count()
      return response.data is int
          ? response.data
          : int.parse(response.data.toString());
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to fetch unread count');
    }
  }

  Future<NotificationResponse> markAsRead(String id) async {
    try {
      _log.info('Marking notification $id as read');

      final response = await dioClient.dio.patch(
        '${ApiConstants.markNotificationAsRead}/$id',
      );

      return NotificationResponse.fromJson(response.data);
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to mark notification as read');
    }
  }

  Future<int> markAllAsRead() async {
    try {
      _log.info('Marking all notifications as read');

      final response = await dioClient.dio.patch(
        ApiConstants.markAllNotificationsAsRead,
      );

      return response.data['count'] as int;
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to mark all notifications as read');
    }
  }

  Future<int> deleteNotifications(List<String> ids) async {
    try {
      _log.info('Deleting ${ids.length} notification(s)');

      final response = await dioClient.dio.post(
        ApiConstants.deleteNotifications,
        data: {'ids': ids},
      );

      return response.data['count'] as int;
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to delete notifications');
    }
  }
}
