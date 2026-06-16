class ServerException implements Exception {
  final String? message;
  const ServerException([this.message]);
}

class UnauthorizedException implements Exception {
  const UnauthorizedException();
}

class NetworkException implements Exception {
  const NetworkException();
}

class CacheException implements Exception {
  final String? message;
  const CacheException([this.message]);
}
