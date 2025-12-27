extension StringExtensions on String {
  bool get isEmail {
    final regex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
    return regex.hasMatch(this);
  }

  String get maskedEmail {
    final parts = split('@');
    if (parts.first.length <= 2) return this;

    final name = parts.first;
    return '${name[0]}***${name[name.length - 1]}@${parts.last}';
  }

  bool get isStrongPassword {
    return length >= 8;
  }
}
