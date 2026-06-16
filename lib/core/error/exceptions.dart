class ServerException implements Exception {
  final String? message;
  const ServerException([this.message]);
}

class UnauthorizedException implements Exception {}

class NetworkException implements Exception {}

class CacheException implements Exception {
  final String? message;
  const CacheException([this.message]);
}
