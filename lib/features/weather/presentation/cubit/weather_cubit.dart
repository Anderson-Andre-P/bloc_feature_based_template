import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_weather_usecase.dart';
import 'weather_state.dart';

class WeatherCubit extends Cubit<WeatherState> {
  final GetWeatherUseCase _getWeather;

  WeatherCubit(this._getWeather) : super(WeatherInitial());

  Future<void> loadWeather() async {
    emit(WeatherLoading());
    final result = await _getWeather();
    result.fold(
      (failure) => emit(const WeatherError('errorNetwork')),
      (weather) => emit(WeatherLoaded(weather)),
    );
  }
}
