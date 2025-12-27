import 'app_exception.dart';

class StorageException extends AppException {
  const StorageException(super.message);
}

class ReadStorageException extends StorageException {
  const ReadStorageException()
      : super("Veri okunamadı");
}

class WriteStorageException extends StorageException {
  const WriteStorageException()
      : super("Veri kaydedilemedi");
}
