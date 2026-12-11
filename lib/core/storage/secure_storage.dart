import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  final FlutterSecureStorage _storage;
  SecureStorage(this._storage);

  static const _accessToken = "access_token";
  static const _refreshToken = "refresh_token";

  Future<void> saveTokens({
    required String access_token,
    required String refresh_token,
  }) async {
    await _storage.write(key: _accessToken, value: access_token);
    await _storage.write(key: _refreshToken, value: refresh_token);
  }

  Future<String?> getAcessToken() => _storage.read(key: _accessToken);
  Future<String?> getRefreshToken() => _storage.read(key: _refreshToken);

  Future<void> clearTokens() async {
    await _storage.delete(key: _accessToken);
    await _storage.delete(key: _refreshToken);
  }
}

final secureStorageProvider = Provider<SecureStorage>((ref) {
  return SecureStorage(const FlutterSecureStorage());
});
