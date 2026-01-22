import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/Services/weather_service.dart';
import 'package:weather/cubits/weather_cubits/WeatherCubit.dart';
import 'package:weather/main.dart';
import 'package:weather/models/weather_model.dart';

class SearchPage extends StatelessWidget {
  String? searchText;
  SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search a City '),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: TextField(
            onSubmitted: (cityName) {
              BlocProvider.of<Weathercubit>(context).fetchWeather(cityName);

              Navigator.pop(context);
            },
            onChanged: (value) => searchText = value,
            decoration: InputDecoration(
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.blue, width: 2),
              ),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey, width: 1),
                borderRadius: BorderRadius.circular(10),
              ),
              labelText: ' Search',
              labelStyle: TextStyle(color: Colors.blue),
              hintText: '  Enter City Name',
              hintStyle: TextStyle(color: Colors.grey),
              contentPadding: EdgeInsets.symmetric(vertical: 30),
              suffixIcon: IconButton(
                onPressed: () {
                  BlocProvider.of<Weathercubit>(
                    context,
                  ).fetchWeather(searchText);

                  Navigator.pop(context);
                },
                icon: Icon(Icons.search, color: Colors.blue),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

WeatherModel? testWeather;
