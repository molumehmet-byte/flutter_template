import 'package:get/get.dart';
import 'app_routes.dart';
import '../features/auth/bindings/login_bindings.dart';
import '../features/auth/views/login_view.dart';
import '../features/home/bindings/home_bindings.dart';
import '../features/home/views/home_view.dart';
import '../core/middleware/auth_middleware.dart';
import '../core/middleware/reverse_auth_middleware.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
      middlewares: [ReverseAuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
      middlewares: [AuthMiddleware()],
    ),
  ];
}
