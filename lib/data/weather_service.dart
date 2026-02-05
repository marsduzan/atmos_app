import 'package:weather/weather.dart';

class WeatherService {
  final String _apiKey = "72a1455e43e38b8d01f7123d459b0497";
  late WeatherFactory _wf;

  WeatherService() {
    _wf = WeatherFactory(_apiKey);
  }

  Future<Weather> fetchWeather(String cityName) async {
    return await _wf.currentWeatherByCityName(cityName);
  }
}
