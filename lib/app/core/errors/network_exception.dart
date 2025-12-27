import 'app_exception.dart';

class NetworkException extends AppException {
  const NetworkException(
    super.message, {
    super.code,
  });
}

class NoInternetException extends NetworkException {
  const NoInternetException()
      : super("İnternet bağlantısı yok");
}

class TimeoutException extends NetworkException {
  const TimeoutException()
      : super("İstek zaman aşımına uğradı");
}

class ServerException extends NetworkException {
  final int statusCode;

  const ServerException(
    this.statusCode,
    String message,
  ) : super(message);
}
