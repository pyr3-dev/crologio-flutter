
import 'dart:math';

import 'package:cookie_jar/cookie_jar.dart';

import '../export.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:path_provider/path_provider.dart';

class DioClient {
  late final Dio _dio;
  late final PersistCookieJar _cookieJar;
  final _log = Logger('DioClient');

 

  Future<void> init() async {
    // Initialize persistent cookie jar
    await _initializeCookieJar();

    // Setup Dio with base options
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(minutes: AppConstants.requestTimeout),
        receiveTimeout: const Duration(minutes: AppConstants.requestTimeout),
        // Important for cookie handling
        followRedirects: false,
        validateStatus: (status) => status! < 500,
      ),
    );

    // Add CookieManager FIRST (this handles Set-Cookie headers automatically)
    _dio.interceptors.add(CookieManager(_cookieJar));

    // Add your existing interceptors
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Set default headers
          options.headers['accept'] = 'application/json';
          options.headers['Content-Type'] = 'application/json';

          // Add withCredentials equivalent for cross-origin requests
          options.headers['credentials'] = 'include';
          options.extra['withCredentials'] = true;

          // Log cookies being sent with this request
          final uri = options.uri;
          final cookies = await _cookieJar.loadForRequest(uri);
          if (cookies.isNotEmpty) {
            _log.info('Sending ${cookies.length} cookie(s) with request');
            _log.fine(
              'Cookies: ${cookies.map((c) => '${c.name}=${c.value.substring(0, 5)}...').toList()}',
            );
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

          // Check for Set-Cookie headers in response
          final setCookieHeaders = response.headers['set-cookie'];
          if (setCookieHeaders != null && setCookieHeaders.isNotEmpty) {
            _log.info(
              'Received Set-Cookie header(s): ${setCookieHeaders.length} cookie(s)',
            );
          }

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
        onError: (DioException e, handler) async {
          _log.warning('Error: ${e.response?.statusCode} ${e.message}');
          if (e.response != null) {
            _log.warning('Error Response Data: ${e.response?.data}');
          }

          if (e.response?.statusCode == 401 &&
              e.response?.requestOptions.uri.path != '/api/auth/login') {
            _log.warning('LOGOUT: ${e.response?.data}');

            // Clear all cookies on logout
            await clearCookies();

            authApiClient.logout();
            ShowCustomToast().showErrorToast(
              description: "Session expired, please login again",
            );

            return handler.next(e);
          }

          return handler.next(e);
        },
      ),
    );

    // Optional: Add LogInterceptor for more detailed logging
    _dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
        responseBody: false, // Set to true if you want to see response body
        logPrint: (object) => _log.fine(object.toString()),
      ),
    );
  }

  Future<void> _initializeCookieJar() async {
    try {
      // Get application documents directory for persistent storage
      final appDocDir = await getApplicationDocumentsDirectory();
      final cookiePath = '${appDocDir.path}/.cookies/';

      // Create persistent cookie jar
      _cookieJar = PersistCookieJar(
        ignoreExpires: true, // Keep cookies even if expired
        storage: FileStorage(cookiePath),
      );

      _log.info('Persistent cookie jar initialized at: $cookiePath');

      // Load and log existing cookies
      final uri = Uri.parse(ApiConstants.baseUrl);
      final existingCookies = await _cookieJar.loadForRequest(uri);
      if (existingCookies.isNotEmpty) {
        _log.info(
          'Loaded ${existingCookies.length} existing cookie(s) from storage',
        );
        _log.fine(
          'Existing cookies: ${existingCookies.map((c) => c.name).toList()}',
        );
      }
    } catch (e) {
      _log.severe('Failed to initialize persistent cookie jar: $e');
      // Fallback to memory cookie jar
      _cookieJar = PersistCookieJar(storage: FileStorage('/tmp/.cookies/'));
      _log.info('Using fallback cookie jar');
    }
  }

  Dio get dio => _dio;

  // Helper methods for cookie management

  /// Clear all cookies (useful for logout)
  Future<void> clearCookies() async {
    try {
      await _cookieJar.deleteAll();
      _log.info('All cookies cleared');
    } catch (e) {
      _log.warning('Error clearing cookies: $e');
    }
  }

  /// Clear cookies for a specific URL
  Future<void> clearCookiesForUrl(Uri uri) async {
    try {
      await _cookieJar.delete(uri);
      _log.info('Cookies cleared for URL: $uri');
    } catch (e) {
      _log.warning('Error clearing cookies for URL: $e');
    }
  }

  /// Get all cookies for a specific URL
  Future<List<Cookie>> getCookiesForUrl(Uri uri) async {
    try {
      return await _cookieJar.loadForRequest(uri);
    } catch (e) {
      _log.warning('Error getting cookies: $e');
      return [];
    }
  }

  /// Get all cookies for the base URL
  Future<List<Cookie>> getCookies() async {
    final uri = Uri.parse(ApiConstants.baseUrl);
    return await getCookiesForUrl(uri);
  }

  /// Get a specific cookie by name
  Future<Cookie?> getCookie(String name) async {
    try {
      final cookies = await getCookies();
      for (var cookie in cookies) {
        if (cookie.name == name) {
          return cookie;
        }
      }
      return null;
    } catch (e) {
      _log.warning('Error getting cookie $name: $e');
      return null;
    }
  }

  /// Check if a specific cookie exists
  Future<bool> hasCookie(String name) async {
    final cookie = await getCookie(name);
    return cookie != null && cookie.value.isNotEmpty;
  }

  /// Manually save cookies (useful for testing or special cases)
  Future<void> saveCookies(List<Cookie> cookies, Uri uri) async {
    try {
      await _cookieJar.saveFromResponse(uri, cookies);
      _log.info('Manually saved ${cookies.length} cookie(s)');
    } catch (e) {
      _log.warning('Error saving cookies: $e');
    }
  }

  /// Print all stored cookies (for debugging)
  Future<void> printAllCookies() async {
    try {
      final cookies = await getCookies();
      _log.info('=== Stored Cookies (${cookies.length}) ===');
      for (var cookie in cookies) {
        _log.info(
          '${cookie.name}: ${cookie.value.substring(0, min(20, cookie.value.length))}...',
        );
        _log.fine(
          '  Domain: ${cookie.domain}, Path: ${cookie.path}, Expires: ${cookie.expires}',
        );
      }
      _log.info('====================================');
    } catch (e) {
      _log.warning('Error printing cookies: $e');
    }
  }
}
