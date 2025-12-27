extension DateTimeExtensions on DateTime {
  String get toShortDate {
    return '$day.$month.$year';
  }

  bool get isExpired {
    return isBefore(DateTime.now());
  }
}
