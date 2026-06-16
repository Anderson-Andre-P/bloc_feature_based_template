import 'package:equatable/equatable.dart';

class WeatherEntity extends Equatable {
  final double temperature;
  final double windSpeed;
  final int humidity;
  final int weatherCode;
  final String time;

  const WeatherEntity({
    required this.temperature,
    required this.windSpeed,
    required this.humidity,
    required this.weatherCode,
    required this.time,
  });

  @override
  List<Object?> get props => [temperature, windSpeed, humidity, weatherCode, time];
}
