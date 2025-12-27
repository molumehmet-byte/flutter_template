import 'package:get/get.dart';
import '../../../routes/app_routes.dart';
import '../../../data/repositories/auth_repository.dart';

class LoginController extends GetxController {
  final AuthRepository _authRepo = Get.find<AuthRepository>();

  Future<void> login(String username, String password) async {
    try {
      await _authRepo.login(username, password);
      Get.offAllNamed(AppRoutes.home);
    } catch (e) {
      Get.snackbar('Login Failed', e.toString());
    }
  }
}
