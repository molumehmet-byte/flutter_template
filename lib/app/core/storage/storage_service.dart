import '../constants/storage_keys.dart';
import 'local_storage.dart';
import 'secure_storage.dart';

class StorageService {
  final LocalStorage _local;
  final SecureStorage _secure;

  StorageService(this._local, this._secure);

  // JWT
  Future<void> saveToken(String token) async {
    await _secure.write(StorageKeys.accessToken, token);
  }

  Future<String?> getToken() async {
    return await _secure.read(StorageKeys.accessToken);
  }

  Future<void> clearToken() async {
    await _secure.delete(StorageKeys.accessToken);
  }

  // Theme
  Future<void> saveThemeMode(String mode) async {
    await _local.setString(StorageKeys.themeMode, mode);
  }

  String? getThemeMode() {
    return _local.getString(StorageKeys.themeMode);
  }

  Future<void> clearAll() async {
    await _secure.clear();
  }
}
