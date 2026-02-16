import '../../export.dart';

class AuthApiClient {
  final _log = Logger('AuthApiClient');

  Future<LoginResponse> login(String email, String password) async {
    try {
      _log.info('AuthApiClient: Sending login request for: $email');

      final response = await dioClient.dio.post(
        ApiConstants.loginApiEndPoint,
        data: {'email': email, 'password': password},
      );

      _log.info(
        'AuthApiClient: Login successful. Status: ${response.statusCode}',
      );
      return LoginResponse.fromJson(response.data);
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('AuthApiClient: Unexpected error: $e', e, stackTrace);
      throw ApiException('An unexpected error occurred during login.');
    }
  }

  // Update to lib/apis/auth_api_client.dart - Add this method
  Future<LoginResponse> register(Map<String, dynamic> data) async {
    try {
      _log.info('AuthApiClient: Sending registration request');

      final response = await dioClient.dio.post(
        ApiConstants.registerApiEndPoint,
        data: data,
      );

      _log.info(
        'AuthApiClient: Registration successful. Status: ${response.statusCode}',
      );
      return LoginResponse.fromJson(response.data);
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('AuthApiClient: Unexpected error: $e', e, stackTrace);
      throw ApiException('An unexpected error occurred during registration.');
    }
  }

  Future<void> logout() async {
    _log.info('AuthRepositoryRemote: User logging out.');
    try {
      socketService.disconnect();
      getStorageService.setToken(null);
      dioClient.clearCookies();
      getStorageService.removeUserData();
      getStorageService.deleteAll();
      Get.offAllNamed(AppRoutes.signIn);
      _log.info('AuthRepositoryRemote: Logout successful.');
    } catch (e, stackTrace) {
      _log.severe('AuthRepositoryRemote: Logout error: $e', e, stackTrace);
      Get.offAllNamed(AppRoutes.signIn);
    }
  }
}
