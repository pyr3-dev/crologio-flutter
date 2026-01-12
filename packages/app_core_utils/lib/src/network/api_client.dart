import 'package:auth_module/auth_module.dart';

import 'package:crologio_ui_library/crologio_ui_library.dart';

class DioClient {
  final Dio _dio;
  final _log = Logger('DioClient');

  DioClient()
    : _dio = Dio(
        BaseOptions(
          baseUrl: ApiConstants.baseUrl,
          connectTimeout: const Duration(minutes: AppConstants.requestTimeout),
          receiveTimeout: const Duration(minutes: AppConstants.requestTimeout),
        ),
      ) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await getStorageService.getToken();

          options.headers['accept'] = 'application/json';
          options.headers['Content-Type'] = 'application/json';

          _log.info('TOKEN: ${token.toString()}');

          if (token != null && token.isNotEmpty && token != "") {
            options.headers["Authorization"] = "Bearer $token";
          } else {
            options.headers.remove("Authorization");
          }

          _log.info('Request: ${options.method} ${options.uri}');
          if (options.data != null) {
            _log.fine('Request Data: ${options.data}');
          }
          return handler.next(options);
        },
        onResponse: (response, handler) {
          _log.info(
            'Response: ${response.statusCode} ${response.requestOptions.uri}',
          );
          _log.fine('Response Data: ${response.data}');
          if (response.statusCode == 401) {
            RequestOptions originalRequest = response.requestOptions;
            throw DioException(
              requestOptions: originalRequest,
              response: response,
              error: 'Unauthorized',
              type: DioExceptionType.badResponse,
            );
          }
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          _log.warning('Error: ${e.response?.statusCode} ${e.message}');
          if (e.response != null) {
            _log.warning('Error Response Data: ${e.response?.data}');
          }
          if (e.response?.statusCode == 401) {
            _log.warning('LOGOUT: ${e.response?.data}');

            authRepository.logout();

            ShowCustomToast().showErrorToast(
              description: "Session expired, please login again",
            );

            return handler.next(e);
          }

          return handler.next(e);
        },
      ),
    );
  }

  Dio get dio => _dio;
}
