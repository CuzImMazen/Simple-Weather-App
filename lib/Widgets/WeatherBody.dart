import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/main.dart';
import 'package:weather/models/weather_model.dart';
import 'package:weather/pages/search_page.dart';

class WeatherBody extends StatelessWidget {
  WeatherBody({required this.weather});
  final WeatherModel weather;
  final DateTime time = DateTime.now();
  @override
  Widget build(BuildContext context) {
    // String? city = testWeather?.cityName ?? "City";
    return Center(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              getWeatherColor(weather.weatherStateName),
              getWeatherColor(weather.weatherStateName)[300]!,
              getWeatherColor(weather.weatherStateName)[50]!,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          //mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              weather.cityName,
              style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            Text("updated at : ${time.hour}:${time.minute} "),
            SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                Image.network(
                  height: 100,
                  width: 100,
                  "https:" + weather.weatherImage,
                  fit: BoxFit.cover,
                ),
                SizedBox(width: 15),
                Text(
                  "${weather.temperature}",
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
                SizedBox(width: 40),
                Column(
                  children: [
                    Text(
                      "Max:${weather.maxTemperature}",
                      style: TextStyle(
                        fontSize: 12,
                        // fontWeight: FontWeight.bold
                      ),
                    ),
                    Text(
                      "Min: ${weather.minTemperature} ",
                      style: TextStyle(
                        fontSize: 12,
                        // fontWeight: FontWeight.bold
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 50),
            Text(
              weather.weatherStateName,
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 150),
          ],
        ),
      ),
    );
  }
}
