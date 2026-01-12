import '../../../app_core_utils.dart';

final _log = Logger('DioErrorHandler');

/// A globally accessible function to handle DioExceptions and throw specific ApiExceptions.
///
/// This centralizes error handling logic for all Dio calls.
void handleDioError(DioException e) {
  if (e.response != null) {
    final errorData = e.response?.data;
    final statusCode = e.response?.statusCode;
    final message = errorData is Map && errorData.containsKey('message')
        ? errorData['message']
        : (errorData is Map && errorData.containsKey('description')
              ? errorData['description']
              : e.message);
    final code = errorData is Map && errorData.containsKey('code')
        ? errorData['code'].toString()
        : null;

    _log.severe(
      'API Error Response [Status: $statusCode]: $message',
      e,
      e.stackTrace,
    );

    switch (statusCode) {
      case 400:
        throw BadRequestException(
          message ?? 'Bad Request',
          statusCode: statusCode,
          code: code,
          details: errorData,
        );
      case 401:
        throw UnauthorizedException(
          message ?? 'Unauthorized',
          statusCode: statusCode,
          code: code,
          details: errorData,
        );
      case 403:
        throw ForbiddenException(
          message ?? 'Forbidden',
          statusCode: statusCode,
          code: code,
          details: errorData,
        );
      case 404:
        throw NotFoundException(
          message ?? 'Not Found',
          statusCode: statusCode,
          code: code,
          details: errorData,
        );
      case 500: // Specific for signup 500 or general server error
        throw ServerException(
          message ?? 'Internal Server Error',
          statusCode: statusCode,
          code: code,
          details: errorData,
        );
      default:
        if (statusCode != null && statusCode >= 500) {
          throw ServerException(
            message ?? 'Server Error',
            statusCode: statusCode,
            code: code,
            details: errorData,
          );
        }
        throw ApiException(
          message ?? 'An API error occurred',
          statusCode: statusCode,
          code: code,
          details: errorData,
        );
    }
  } else if (e.type == DioExceptionType.connectionError) {
    throw NetworkException(
      'Connection error. Please check your internet connection.',
    );
  } else if (e.type == DioExceptionType.receiveTimeout ||
      e.type == DioExceptionType.sendTimeout) {
    throw NetworkException('Network timeout. Please try again.');
  } else {
    throw ApiException(e.message ?? 'An unknown Dio error occurred.');
  }
}
