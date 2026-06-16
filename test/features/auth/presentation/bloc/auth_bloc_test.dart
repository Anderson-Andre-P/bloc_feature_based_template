import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:clean_architecture_bloc_feature_based_template/core/error/failures.dart';
import 'package:clean_architecture_bloc_feature_based_template/features/auth/domain/entities/user_entity.dart';
import 'package:clean_architecture_bloc_feature_based_template/features/auth/domain/repositories/auth_repository.dart';
import 'package:clean_architecture_bloc_feature_based_template/features/auth/domain/usecases/login_usecase.dart';
import 'package:clean_architecture_bloc_feature_based_template/features/auth/domain/usecases/logout_usecase.dart';
import 'package:clean_architecture_bloc_feature_based_template/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:clean_architecture_bloc_feature_based_template/features/auth/presentation/bloc/auth_event.dart';
import 'package:clean_architecture_bloc_feature_based_template/features/auth/presentation/bloc/auth_state.dart';

class MockLoginUseCase extends Mock implements LoginUseCase {}
class MockLogoutUseCase extends Mock implements LogoutUseCase {}
class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late AuthBloc bloc;
  late MockLoginUseCase mockLogin;
  late MockLogoutUseCase mockLogout;
  late MockAuthRepository mockRepository;

  const tUser = UserEntity(
    id: 2,
    email: 'janet.weaver@reqres.in',
    firstName: 'Janet',
    lastName: 'Weaver',
    avatar: 'https://reqres.in/img/faces/2-image.jpg',
  );

  setUpAll(() {
    registerFallbackValue(const LoginParams(email: '', password: ''));
  });

  setUp(() {
    mockLogin = MockLoginUseCase();
    mockLogout = MockLogoutUseCase();
    mockRepository = MockAuthRepository();
    bloc = AuthBloc(
      loginUseCase: mockLogin,
      logoutUseCase: mockLogout,
      authRepository: mockRepository,
    );
  });

  tearDown(() => bloc.close());

  blocTest<AuthBloc, AuthState>(
    'emits [AuthLoading, AuthAuthenticated] on successful login',
    build: () {
      when(() => mockLogin(any())).thenAnswer((_) async => const Right(tUser));
      return bloc;
    },
    act: (b) => b.add(const AuthLoginRequested(email: 'eve.holt@reqres.in', password: 'cityslicka')),
    expect: () => [AuthLoading(), const AuthAuthenticated(tUser)],
  );

  blocTest<AuthBloc, AuthState>(
    'emits [AuthLoading, AuthFailureState] on auth failure',
    build: () {
      when(() => mockLogin(any())).thenAnswer((_) async => const Left(AuthFailure()));
      return bloc;
    },
    act: (b) => b.add(const AuthLoginRequested(email: 'bad@email.com', password: 'wrong')),
    expect: () => [AuthLoading(), const AuthFailureState('errorInvalidCredentials')],
  );

  blocTest<AuthBloc, AuthState>(
    'emits [AuthUnauthenticated] on logout',
    build: () {
      when(() => mockLogout()).thenAnswer((_) async => const Right(null));
      return bloc;
    },
    act: (b) => b.add(AuthLogoutRequested()),
    expect: () => [AuthUnauthenticated()],
  );

  blocTest<AuthBloc, AuthState>(
    'emits [AuthAuthenticated] on check when token and user exist in storage',
    build: () {
      when(() => mockRepository.isAuthenticated()).thenAnswer((_) async => true);
      when(() => mockRepository.getStoredUser()).thenAnswer((_) async => tUser);
      return bloc;
    },
    act: (b) => b.add(AuthCheckRequested()),
    expect: () => [const AuthAuthenticated(tUser)],
  );

  blocTest<AuthBloc, AuthState>(
    'emits [AuthUnauthenticated] on check when not authenticated',
    build: () {
      when(() => mockRepository.isAuthenticated()).thenAnswer((_) async => false);
      return bloc;
    },
    act: (b) => b.add(AuthCheckRequested()),
    expect: () => [AuthUnauthenticated()],
  );

  blocTest<AuthBloc, AuthState>(
    'emits [AuthUnauthenticated] on check when token exists but user data is missing',
    build: () {
      when(() => mockRepository.isAuthenticated()).thenAnswer((_) async => true);
      when(() => mockRepository.getStoredUser()).thenAnswer((_) async => null);
      return bloc;
    },
    act: (b) => b.add(AuthCheckRequested()),
    expect: () => [AuthUnauthenticated()],
  );
}
