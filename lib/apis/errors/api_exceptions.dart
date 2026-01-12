
/// Base class for all API-related exceptions.
class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final String? code; // Custom error code from backend
  final dynamic details; // More detailed error information from backend

  ApiException(this.message, {this.statusCode, this.code, this.details});

  @override
  String toString() {
    return message; // Only return the message for cleaner display
  }
}

/// Exception for network-related issues (e.g., no internet, timeout).
class NetworkException extends ApiException {
  NetworkException(super.message);
}

/// Exception for server-side errors (e.g., 5xx status codes).
class ServerException extends ApiException {
  ServerException(super.message, {super.statusCode, super.code, super.details});
}

/// Exception for client-side errors (e.g., 4xx status codes like 400 Bad Request).
class BadRequestException extends ApiException {
  BadRequestException(
    super.message, {
    super.statusCode,
    super.code,
    super.details,
  });
}

/// Exception for unauthorized access (e.g., 401 Unauthorized).
class UnauthorizedException extends ApiException {
  UnauthorizedException(
    super.message, {
    super.statusCode,
    super.code,
    super.details,
  });
}

/// Exception for forbidden access (e.g., 403 Forbidden).
class ForbiddenException extends ApiException {
  ForbiddenException(
    super.message, {
    super.statusCode,
    super.code,
    super.details,
  });
}

/// Exception for not found resources (e.g., 404 Not Found).
class NotFoundException extends ApiException {
  NotFoundException(
    super.message, {
    super.statusCode,
    super.code,
    super.details,
  });
}
