import 'app_exception.dart';
import 'failure.dart';

class ErrorMapper {
  static Failure map(dynamic error) {
    if (error is AppException) {
      return Failure(error.message);
    }

    // Beklenmeyen hata
    return const Failure("Beklenmeyen bir hata oluştu");
  }
}

// Controller içinde Kullanım Örneği
/*
try {
  await authService.login(email, password);
} catch (e) {
  final failure = ErrorMapper.map(e);
  state.value = state.value.copyWith(
    error: failure.message,
  );
}
*/
