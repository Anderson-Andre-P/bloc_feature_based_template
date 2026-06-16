import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:clean_architecture_bloc_feature_based_template/core/error/failures.dart';
import 'package:clean_architecture_bloc_feature_based_template/features/auth/domain/entities/user_entity.dart';
import 'package:clean_architecture_bloc_feature_based_template/features/auth/domain/repositories/auth_repository.dart';
import 'package:clean_architecture_bloc_feature_based_template/features/auth/domain/usecases/login_usecase.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late LoginUseCase useCase;
  late MockAuthRepository mockRepository;

  const tUser = UserEntity(
    id: 2,
    email: 'janet.weaver@reqres.in',
    firstName: 'Janet',
    lastName: 'Weaver',
    avatar: 'https://reqres.in/img/faces/2-image.jpg',
  );
  const tParams = LoginParams(email: 'eve.holt@reqres.in', password: 'cityslicka');

  setUp(() {
    mockRepository = MockAuthRepository();
    useCase = LoginUseCase(mockRepository);
  });

  test('returns UserEntity on success', () async {
    when(() => mockRepository.login(any(), any())).thenAnswer((_) async => const Right(tUser));
    final result = await useCase(tParams);
    expect(result, const Right(tUser));
    verify(() => mockRepository.login(tParams.email, tParams.password));
  });

  test('returns AuthFailure on invalid credentials', () async {
    when(() => mockRepository.login(any(), any())).thenAnswer((_) async => const Left(AuthFailure()));
    final result = await useCase(tParams);
    expect(result, const Left(AuthFailure()));
  });

  test('returns NetworkFailure on no connection', () async {
    when(() => mockRepository.login(any(), any())).thenAnswer((_) async => const Left(NetworkFailure()));
    final result = await useCase(tParams);
    expect(result, const Left(NetworkFailure()));
  });
}
