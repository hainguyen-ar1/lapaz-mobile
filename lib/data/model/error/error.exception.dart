class ErrorException implements Exception {
  final String? msg;

  const ErrorException([this.msg]);

  @override
  String toString() => msg ?? 'ErrorException';
}

class ErrorLoginException implements Exception {
  final String? msg;

  const ErrorLoginException([this.msg]);

  @override
  String toString() => msg ?? 'ErrorLoginException';
}

class ErrorRegisterException implements Exception {
  final String? msg;

  const ErrorRegisterException([this.msg]);

  @override
  String toString() => msg ?? 'ErrorRegisterException';
}