import 'app_exception.dart';

class AuthException extends AppException {
  const AuthException(super.message, {super.code});
}

class InvalidCredentialsException extends AuthException {
  const InvalidCredentialsException()
      : super("E-posta veya şifre hatalı");
}

class TokenExpiredException extends AuthException {
  const TokenExpiredException()
      : super("Oturum süresi doldu");
}

class UnauthorizedException extends AuthException {
  const UnauthorizedException()
      : super("Bu işlem için yetkiniz yok");
}
