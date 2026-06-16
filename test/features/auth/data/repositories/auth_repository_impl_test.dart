import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:clean_architecture_bloc_feature_based_template/core/error/exceptions.dart';
import 'package:clean_architecture_bloc_feature_based_template/core/error/failures.dart';
import 'package:clean_architecture_bloc_feature_based_template/core/storage/secure_storage_service.dart';
import 'package:clean_architecture_bloc_feature_based_template/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:clean_architecture_bloc_feature_based_template/features/auth/data/models/user_model.dart';
import 'package:clean_architecture_bloc_feature_based_template/features/auth/data/repositories/auth_repository_impl.dart';

class MockAuthRemoteDataSource extends Mock implements AuthRemoteDataSource {}
class MockSecureStorageService extends Mock implements SecureStorageService {}

void main() {
  late AuthRepositoryImpl repository;
  late MockAuthRemoteDataSource mockDataSource;
  late MockSecureStorageService mockStorage;

  const tUser = UserModel(
    id: 2,
    email: 'janet.weaver@reqres.in',
    firstName: 'Janet',
    lastName: 'Weaver',
    avatar: 'https://reqres.in/img/faces/2-image.jpg',
  );

  setUp(() {
    mockDataSource = MockAuthRemoteDataSource();
    mockStorage = MockSecureStorageService();
    repository = AuthRepositoryImpl(mockDataSource, mockStorage);
  });

  group('login', () {
    test('returns UserEntity on success', () async {
      when(() => mockDataSource.login(any(), any())).thenAnswer((_) async => 'QpwL5tpe83ilfN2');
      when(() => mockDataSource.getUser(any())).thenAnswer((_) async => tUser);
      final result = await repository.login('eve.holt@reqres.in', 'cityslicka');
      expect(result, const Right(tUser));
    });

    test('returns AuthFailure on UnauthorizedException', () async {
      when(() => mockDataSource.login(any(), any())).thenThrow(const UnauthorizedException());
      final result = await repository.login('bad@email.com', 'wrong');
      expect(result, const Left(AuthFailure()));
    });

    test('returns NetworkFailure on NetworkException', () async {
      when(() => mockDataSource.login(any(), any())).thenThrow(const NetworkException());
      final result = await repository.login('email@test.com', 'pass');
      expect(result, const Left(NetworkFailure()));
    });

    test('returns ServerFailure on ServerException', () async {
      when(() => mockDataSource.login(any(), any())).thenThrow(const ServerException('500'));
      final result = await repository.login('email@test.com', 'pass');
      expect(result, const Left(ServerFailure('500')));
    });
  });

  group('logout', () {
    test('calls deleteAll on storage and returns Right', () async {
      when(() => mockStorage.deleteAll()).thenAnswer((_) async {});
      final result = await repository.logout();
      expect(result, const Right(null));
      verify(() => mockStorage.deleteAll());
    });
  });
}
