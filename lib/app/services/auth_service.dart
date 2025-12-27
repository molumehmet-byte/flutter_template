import 'package:get/get.dart';

class AuthService extends GetxService {
  final _token = RxnString(); // token
  final _role = RxnString(); // 'user', 'admin'

  String? get token => _token.value;
  String? get role => _role.value;
  bool get isLoggedIn => _token.value != null;

  // login işlemi sırasında token ve role set edilir
  void setAuth({required String token, required String role}) {
    _token.value = token;
    _role.value = role;
  }

  void logout() {
    _token.value = null;
    _role.value = null;
  }
}
