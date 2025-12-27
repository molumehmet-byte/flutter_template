import 'package:get/get.dart';
import '../providers/api_provider.dart';
import '../../services/auth_service.dart';

class AuthRepository {
  final ApiProvider _api = Get.find<ApiProvider>();

  Future<void> login(String username, String password) async {
    final response = await _api.post('/login', data: {
      'username': username,
      'password': password,
    });

    // response'dan token ve role alındığını varsayalım
    final token = response['token'] as String;
    final role = response['role'] as String;

    // AuthService’e set edilir
    final authService = Get.find<AuthService>();
    authService.setAuth(token: token, role: role);
  }
}
