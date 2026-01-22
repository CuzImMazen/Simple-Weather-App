import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/Services/weather_service.dart';
import 'package:weather/cubits/weather_cubits/WeatherState.dart';
import 'package:weather/models/weather_model.dart';

class Weathercubit extends Cubit<WeatherState> {
  Weathercubit() : super(NoWeatherState());

  WeatherModel? theWeather;

  fetchWeather(String? cityName) async {
    try {
      theWeather = (await WeatherService(Dio()).fetchWeather(cityName))!;
      emit(WeatherLoadedState());
    } catch (e) {
      emit(ErrorWeather());
    }
  }
}
