import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import '../locale/locale_cubit.dart';
import '../network/http_client.dart';
import '../storage/secure_storage_service.dart';
import '../theme/theme_cubit.dart';
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/datasources/fake/fake_auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/logout_usecase.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/profile/data/datasources/fake/fake_profile_remote_datasource.dart';
import '../../features/profile/data/datasources/profile_remote_datasource.dart';
import '../../features/profile/data/repositories/profile_repository_impl.dart';
import '../../features/profile/domain/repositories/profile_repository.dart';
import '../../features/profile/domain/usecases/get_profile_usecase.dart';
import '../../features/profile/presentation/bloc/profile_bloc.dart';
import '../../features/weather/data/datasources/weather_remote_datasource.dart';
import '../../features/weather/data/repositories/weather_repository_impl.dart';
import '../../features/weather/domain/repositories/weather_repository.dart';
import '../../features/weather/domain/usecases/get_weather_usecase.dart';
import '../../features/weather/presentation/cubit/weather_cubit.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // External
  sl.registerLazySingleton(() => http.Client());
  sl.registerLazySingleton(() => const FlutterSecureStorage());

  // Core
  sl.registerLazySingleton<SecureStorageService>(() => SecureStorageServiceImpl(sl()));
  sl.registerLazySingleton(() => HttpClient(sl(), sl()));
  sl.registerLazySingleton(() => ThemeCubit(sl()));
  sl.registerLazySingleton(() => LocaleCubit(sl()));

  // Auth - Data
  // Swap FakeAuthRemoteDataSource → AuthRemoteDataSourceImpl(sl(), sl()) to use a real API
  sl.registerLazySingleton<AuthRemoteDataSource>(() => FakeAuthRemoteDataSource());
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl(), sl()));

  // Auth - Domain
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));

  // Auth - Presentation
  sl.registerLazySingleton(() => AuthBloc(
        loginUseCase: sl(),
        logoutUseCase: sl(),
        authRepository: sl(),
      ));

  // Profile - Data
  // Swap FakeProfileRemoteDataSource → ProfileRemoteDataSourceImpl(sl()) to use a real API
  sl.registerLazySingleton<ProfileRemoteDataSource>(() => FakeProfileRemoteDataSource());
  sl.registerLazySingleton<ProfileRepository>(() => ProfileRepositoryImpl(sl()));

  // Profile - Domain
  sl.registerLazySingleton(() => GetProfileUseCase(sl()));

  // Profile - Presentation
  sl.registerFactory(() => ProfileBloc(sl()));

  // Weather - Data
  sl.registerLazySingleton<WeatherRemoteDataSource>(() => WeatherRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<WeatherRepository>(() => WeatherRepositoryImpl(sl()));

  // Weather - Domain
  sl.registerLazySingleton(() => GetWeatherUseCase(sl()));

  // Weather - Presentation
  sl.registerFactory(() => WeatherCubit(sl()));
}
