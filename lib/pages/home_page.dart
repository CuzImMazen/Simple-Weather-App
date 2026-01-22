import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/Widgets/ErrorWeatherBody.dart';
import 'package:weather/Widgets/NoWeatherBody.dart';
import 'package:weather/Widgets/WeatherBody.dart';
import 'package:weather/cubits/weather_cubits/WeatherCubit.dart';
import 'package:weather/cubits/weather_cubits/WeatherState.dart';
import 'package:weather/pages/search_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //  backgroundColor: Colors.orange,
      appBar: AppBar(
        // backgroundColor: Colors.blue,
        title: const Text('Weather App'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return SearchPage();
                  },
                ),
              );
            },
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: BlocBuilder<Weathercubit, WeatherState>(
        builder: (context, state) {
          if (state is NoWeatherState) {
            return NoWeatherBody();
          } else if (state is WeatherLoadedState) {
            return WeatherBody(
              weather: BlocProvider.of<Weathercubit>(context).theWeather!,
            );
          } else {
            return ErrorWeatherBody();
          }
        },
      ),
    );
  }
}
