
import '../../../../auth_module_export.dart';

/// API client responsible for calling authentication endpoints.
class AuthApiClient {
  final _log = Logger('AuthApiClient');

  /// Sends a login request to the backend with [loginRequest] and
  /// for your backend to verify.
  Future<LoginResponse> login(String email, String password) async {
    try {
      _log.info('AuthApiClient: Preparing to send login request to backend.');
      _log.info('AuthApiClient: Email provided: $email');
      _log.info('AuthApiClient: Password provided: $password');

      final response = await dioClient.dio.post(
        ApiConstants.loginApiEndPoint,
        data: {'email': email, 'password': password},
      );

      _log.info(
        'AuthApiClient: Backend login successful. Status: ${response.statusCode}',
      );
      _log.fine('AuthApiClient: Response data: ${response.data}');
      return LoginResponse.fromJson(response.data);
    } on DioException catch (e) {
      handleDioError(e); // Use the global error handler
      rethrow; // Re-throw the handled exception
    } on Exception catch (error, stackTrace) {
      _log.severe(
        'AuthApiClient: Unknown error during backend login: $error',
        error,
        stackTrace,
      );
      throw ApiException(
        'An unexpected error occurred during backend communication: $error',
      );
    }
  }
}
