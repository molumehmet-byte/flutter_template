import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import '../../services/auth_service.dart';
import '../storage/local_storage.dart';
import '../storage/secure_storage.dart';
import '../storage/storage_service.dart';

class GlobalBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<AuthService>(AuthService(), permanent: true);
    Get.lazyPut<StorageService>(
      () => StorageService(
        LocalStorage(Get.find()),
        SecureStorage(const FlutterSecureStorage()),
      ),
    );
  }
}
