import '../../domain/entities/weather_entity.dart';

class WeatherModel extends WeatherEntity {
  const WeatherModel({
    required super.temperature,
    required super.windSpeed,
    required super.humidity,
    required super.weatherCode,
    required super.time,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final current = json['current'] as Map<String, dynamic>;
    return WeatherModel(
      temperature: (current['temperature_2m'] as num).toDouble(),
      windSpeed: (current['windspeed_10m'] as num).toDouble(),
      humidity: current['relative_humidity_2m'] as int,
      weatherCode: current['weathercode'] as int,
      time: current['time'] as String,
    );
  }
}
