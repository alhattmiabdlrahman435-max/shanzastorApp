import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:t_store/core/utils/helpers/logger_helper.dart';

/// Enterprise-grade secure hardware-backed storage service (iOS Keychain & Android EncryptedSharedPreferences/KeyStore).
/// Compliant with OWASP Mobile Security Standards (MASVS-STORAGE).
class SecureStorageService {
  final FlutterSecureStorage _storage;

  SecureStorageService({FlutterSecureStorage? storage})
      : _storage = storage ??
            const FlutterSecureStorage(
              aOptions: AndroidOptions(),
              iOptions: IOSOptions(
                accessibility: KeychainAccessibility.first_unlock,
              ),
            );

  Future<void> write(String key, String value) async {
    try {
      await _storage.write(key: key, value: value);
    } catch (e) {
      LoggerHelper.error('SecureStorage write error for key $key: $e');
    }
  }

  Future<String?> read(String key) async {
    try {
      return await _storage.read(key: key);
    } catch (e) {
      LoggerHelper.error('SecureStorage read error for key $key: $e');
      return null;
    }
  }

  Future<void> delete(String key) async {
    try {
      await _storage.delete(key: key);
    } catch (e) {
      LoggerHelper.error('SecureStorage delete error for key $key: $e');
    }
  }

  Future<void> deleteAll() async {
    try {
      await _storage.deleteAll();
    } catch (e) {
      LoggerHelper.error('SecureStorage deleteAll error: $e');
    }
  }

  Future<bool> containsKey(String key) async {
    try {
      return await _storage.containsKey(key: key);
    } catch (e) {
      return false;
    }
  }
}
