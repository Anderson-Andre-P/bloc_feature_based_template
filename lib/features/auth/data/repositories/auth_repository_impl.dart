import 'dart:convert';
import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/storage/secure_storage_service.dart';
import '../../../../core/utils/constants.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _dataSource;
  final SecureStorageService _storage;

  const AuthRepositoryImpl(this._dataSource, this._storage);

  @override
  Future<Either<Failure, UserEntity>> login(String email, String password) async {
    try {
      final token = await _dataSource.login(email, password);
      final user = await _dataSource.getUser(1);
      await _storage.write(StorageKeys.token, token);
      await _storage.write(StorageKeys.user, jsonEncode(user.toJson()));
      return Right(user);
    } on UnauthorizedException {
      return const Left(AuthFailure());
    } on NetworkException {
      return const Left(NetworkFailure());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await _storage.deleteAll();
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<bool> isAuthenticated() async {
    final token = await _storage.read(StorageKeys.token);
    return token != null && token.isNotEmpty;
  }

  @override
  Future<UserEntity?> getStoredUser() async {
    final json = await _storage.read(StorageKeys.user);
    if (json == null) return null;
    return UserModel.fromJson(jsonDecode(json) as Map<String, dynamic>);
  }
}
