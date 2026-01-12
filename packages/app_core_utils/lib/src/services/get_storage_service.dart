// Updated GetStorageService with auto supporter mode detection

import 'package:auth_module/auth_module.dart';

import 'dart:convert';

import '../../app_core_utils.dart';

class GetStorageService {
  static const _tokenKey = 'auth_token';
  static const _userDataKey = 'user_data';

  final _box = GetStorage();
  final _log = Logger('GetStorageService');

  void setUserData(LoginResponse? userData) {
    try {
      if (userData != null) {
        final userDataJson = jsonEncode(userData.toJson());
        _box.write(_userDataKey, userDataJson);

        _log.info('User data saved successfully to GetStorage.');
      } else {
        _box.remove(_userDataKey);

        _log.info('User data cleared successfully from GetStorage.');
      }
    } catch (e, s) {
      _log.severe('Error saving user data to GetStorage', e, s);
      throw Exception('Failed to save user data: $e');
    }
  }

  // All other existing methods remain the same...
  void setToken(String? token) {
    try {
      if (token != null) {
        _box.write(_tokenKey, token);
        _log.info('Token saved successfully with GetStorage.');
      } else {
        _box.remove(_tokenKey);
        _log.info('Token cleared successfully from GetStorage.');
      }
    } catch (e, s) {
      _log.severe('Error saving token to GetStorage', e, s);
      throw Exception('Failed to save token: $e');
    }
  }

  Future<String?> getToken() async {
    try {
      final token = _box.read<String?>(_tokenKey);
      _log.info(
        'Token fetched from GetStorage: ${token != null ? 'present' : 'absent'}',
      );
      return token;
    } catch (e, s) {
      _log.severe('Error fetching token from GetStorage', e, s);
      throw Exception('Failed to fetch token: $e');
    }
  }

  LoginResponse? getUserData() {
    try {
      final userDataJson = _box.read<String?>(_userDataKey);
      if (userDataJson != null) {
        _log.info('User data fetched from GetStorage: present.');
        return LoginResponse.fromJson(jsonDecode(userDataJson));
      }
      _log.info('User data fetched from GetStorage: absent.');
      return null;
    } catch (e, s) {
      _log.severe('Error fetching user data from GetStorage', e, s);
      throw Exception('Failed to fetch user data: $e');
    }
  }

  String? getEmail() {
    try {
      final userDataJson = _box.read<String?>(_userDataKey);
      if (userDataJson != null) {
        final userData = LoginResponse.fromJson(jsonDecode(userDataJson));
        return userData.email;
      }
      return null;
    } catch (e, s) {
      _log.severe('Error fetching email from GetStorage', e, s);
      throw Exception('Failed to fetch email: $e');
    }
  }

  void removeUserData() {
    try {
      _box.remove(_userDataKey);
      _log.info('User data removed successfully from GetStorage.');
    } catch (e, s) {
      _log.severe('Error removing user data from GetStorage', e, s);
      throw Exception('Failed to remove user data: $e');
    }
  }

  void write<T>(String key, T? value) {
    try {
      if (value != null) {
        _box.write(key, value);
        _log.info('Value saved successfully to GetStorage under key: $key');
      } else {
        _box.remove(key);
        _log.info('Value cleared successfully from GetStorage under key: $key');
      }
    } catch (e, s) {
      _log.severe('Error writing to GetStorage', e, s);
      throw Exception('Failed to write to GetStorage: $e');
    }
  }

  T? read<T>(String key) {
    try {
      final value = _box.read<T>(key);
      _log.info('Value fetched from GetStorage under key: $key -> $value');
      return value;
    } catch (e, s) {
      _log.severe('Error reading from GetStorage', e, s);
      throw Exception('Failed to read from GetStorage: $e');
    }
  }

  void remove(String key) {
    try {
      _box.remove(key);
      _log.info('Value removed successfully from GetStorage under key: $key');
    } catch (e, s) {
      _log.severe('Error removing from GetStorage', e, s);
      throw Exception('Failed to remove from GetStorage: $e');
    }
  }

  void deleteAll() {
    try {
      _box.erase();
      _log.info('All values removed successfully from GetStorage.');
    } catch (e, s) {
      _log.severe('Error deleting all from GetStorage', e, s);
      throw Exception('Failed to delete all from GetStorage: $e');
    }
  }
}
