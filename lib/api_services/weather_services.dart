
import 'package:dio/dio.dart';

import '../models/weather_model.dart';

class WeatherService {
  final Dio dio = Dio();
  final String apiKey = "195a8d6e48616f1cdb4ababab53e42e5";

  Future<List<Weather>> getWeather(String city) async {
    final response = await dio.get(
      "https://api.openweathermap.org/data/2.5/forecast",
      queryParameters: {
        "q": city,
        "apikey": apiKey,
        "units": "metric"
      },
    );

    List<Weather> weather = [];
    for (var item in response.data['list']) {
      weather.add(Weather.fromJson(item));
    }

    return weather;
  }

}
