//lib/apis/club_api_client.dart
import 'package:crologio/export.dart';

class ClubApiClient {
  final _log = Logger('ClubApiClient');

  Future<List<ClubResponse>> fetchAllClubs() async {
    try {
      _log.info('ClubApiClient: Fetching all clubs');

      final response = await dioClient.dio.get(ApiConstants.fetchAllClubs);

      _log.info('ClubApiClient: Clubs fetched successfully');

      final List<dynamic> data = response.data;
      return data.map((json) => ClubResponse.fromJson(json)).toList();
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('ClubApiClient: Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to fetch clubs');
    }
  }

  Future<void> sendLinkRequest(String receiverId) async {
    try {
      _log.info('ClubApiClient: Sending link request to $receiverId');

      await dioClient.dio.post(
        ApiConstants.linkRequest,
        data: {'receiverId': receiverId},
      );

      _log.info('ClubApiClient: Link request sent successfully');
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('ClubApiClient: Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to send link request');
    }
  }
}
