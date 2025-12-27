import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import '../../core/errors/auth_exception.dart';
import '../../core/errors/network_exception.dart';
import '../../core/helpers/network_helper.dart';
import '../../services/auth_service.dart';

class ApiProvider {
  final AuthService _auth = Get.find<AuthService>();

  Future<Map<String, dynamic>> post(
    String path, {
    Map<String, dynamic>? data,
  }) async {
    if (!await NetworkHelper.isOnline) {
      throw NetworkException('No internet connection');
    }
    final headers = {
      if (_auth.isLoggedIn) 'Authorization': 'Bearer ${_auth.token}',
      'Content-Type': 'application/json',
    };

    final response = await http.post(
      Uri.parse('https://your-api.com$path'),
      headers: headers,
      body: jsonEncode(data),
    );

    if (response.statusCode == 401) {
      // Token geçersiz veya süresi dolmuş
      _auth.logout();
      throw AuthException('Oturum süren doldu');
    }

    if (response.body.isEmpty) {
      throw NetworkException('Empty response');
    }

    return jsonDecode(response.body);
  }
}
