import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/weather_entity.dart';
import '../../domain/repositories/weather_repository.dart';
import '../datasources/weather_remote_datasource.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSource _dataSource;

  const WeatherRepositoryImpl(this._dataSource);

  @override
  Future<Either<Failure, WeatherEntity>> getCurrentWeather() async {
    try {
      final weather = await _dataSource.getCurrentWeather();
      return Right(weather);
    } on NetworkException {
      return const Left(NetworkFailure());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
