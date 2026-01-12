import '../../../auth_module_export.dart';

// /// A remote implementation of [AuthRepository] that interacts with a backend server.
class AuthRepositoryRemote extends AuthRepository {
  final _log = Logger('AuthRepositoryRemote');

  /// Constructor to optionally inject FirebaseAuth for testing,
  /// otherwise uses the default instance.
  AuthRepositoryRemote();
  @override
  Future<Result<LoginResponse>> login({
    required String email,
    required String password,
  }) async {
    try {
      _log.info(
        'AuthRepositoryRemote: Attempting Firebase sign-in for email: $email',
      );

      final backendLoginResponse = await authApiClient.login(email, password);

      return Result.ok(backendLoginResponse);
    } on ApiException catch (e, stackTrace) {
      _log.severe(
        'AuthRepositoryRemote: Backend API Exception during login: $e',
        e,
        stackTrace,
      );
      return Result.error(e);
    } catch (e, stackTrace) {
      _log.severe(
        'AuthRepositoryRemote: Unexpected error during login process: $e',
        e,
        stackTrace,
      );
      return Result.error(
        ApiException('An unexpected error occurred during login.'),
      );
    }
  }

  @override
  Future<void> logout() async {
    _log.info('AuthRepositoryRemote: User attempting to log out.');
    try {
      getStorageService.setToken(null);
      getStorageService.removeUserData();
      getStorageService.deleteAll();
      Get.offAllNamed(AppRoutesAuthModule.signIn);
      _log.info(
        'AuthRepositoryRemote: User successfully logged out from Firebase and app storage.',
      );
    } catch (e, stackTrace) {
      _log.severe(
        'AuthRepositoryRemote: Error during logout: $e',
        e,
        stackTrace,
      );
      _log.severe(
        'AuthRepositoryRemote: Error during logout: $stackTrace',
        e,
        stackTrace,
      );
      Get.offAllNamed(AppRoutesAuthModule.signIn);
    }
  }
}
