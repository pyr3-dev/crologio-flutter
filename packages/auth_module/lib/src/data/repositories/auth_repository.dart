import '../../../auth_module_export.dart';

/// An abstract repository that defines authentication operations.
abstract class AuthRepository {
  /// Logs in a user with [email] and [password].
  ///
  /// Returns a [Result] that either contains a [LoginResponse] with a token
  /// or an error if login fails.
  Future<Result<LoginResponse>> login({
    required String email,
    required String password,
  });

  /// Logs out the current user by clearing credentials or tokens.
  Future<void> logout();
}
