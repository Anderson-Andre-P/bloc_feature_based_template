import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/weather_entity.dart';
import '../repositories/weather_repository.dart';

class GetWeatherUseCase {
  final WeatherRepository _repository;

  const GetWeatherUseCase(this._repository);

  Future<Either<Failure, WeatherEntity>> call() => _repository.getCurrentWeather();
}
