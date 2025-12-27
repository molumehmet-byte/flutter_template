import 'package:get_storage/get_storage.dart';
import '../constants/storage_keys.dart';

class TokenHelper {
  static final GetStorage _box = GetStorage();

  /// Access Token alır
  static String? getToken() {
    return _box.read<String>(StorageKeys.accessToken);
  }

  /// Access Token kaydeder
  static Future<void> saveToken(String token) async {
    await _box.write(StorageKeys.accessToken, token);
  }

  /// Token siler (logout vb.)
  static Future<void> clearToken() async {
    await _box.remove(StorageKeys.accessToken);
  }

  /// Token var mı
  static bool hasToken() {
    return _box.hasData(StorageKeys.accessToken);
  }
}
