import 'package:dio/dio.dart';
import 'package:weather/main.dart';
import 'package:weather/models/weather_model.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class WeatherService {
  final apiKey = dotenv.env['WEATHER_API_KEY'] ?? '';
  String baseUrl = "http://api.weatherapi.com/v1";
  Dio dio;
  WeatherService(this.dio);
  Future<WeatherModel?> fetchWeather(String? cityName) async {
    Response response = await dio.get(
      "$baseUrl/forecast.json?key=$apiKey&q=$cityName&days=1",
    );

    return WeatherModel.fromJson(response.data);
  }
}
