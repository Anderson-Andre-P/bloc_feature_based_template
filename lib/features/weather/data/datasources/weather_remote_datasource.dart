import '../../../../core/error/exceptions.dart';
import '../../../../core/network/http_client.dart';
import '../models/weather_model.dart';

abstract class WeatherRemoteDataSource {
  Future<WeatherModel> getCurrentWeather();
}

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  static const _latitude = -23.5505;
  static const _longitude = -46.6333;
  static const _baseUrl = 'https://api.open-meteo.com/v1/forecast';

  final HttpClient _httpClient;

  const WeatherRemoteDataSourceImpl(this._httpClient);

  @override
  Future<WeatherModel> getCurrentWeather() async {
    try {
      final json = await _httpClient.get(
        '$_baseUrl?latitude=$_latitude&longitude=$_longitude'
        '&current=temperature_2m,weathercode,windspeed_10m,relative_humidity_2m'
        '&timezone=America%2FSao_Paulo',
      );
      return WeatherModel.fromJson(json);
    } on ServerException {
      rethrow;
    } on NetworkException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
