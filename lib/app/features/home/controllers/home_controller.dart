import 'package:get/get.dart';
import '../../../services/auth_service.dart';
import '../../../routes/app_routes.dart';

class HomeController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  void logout() {
    _authService.logout();
    Get.offAllNamed(AppRoutes.login);
  }
}
