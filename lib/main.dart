import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/Widgets/NoWeatherBody.dart';
import 'package:weather/cubits/weather_cubits/WeatherCubit.dart';
import 'package:weather/cubits/weather_cubits/WeatherState.dart';
import 'package:weather/pages/home_page.dart';
import 'package:weather/pages/search_page.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  await dotenv.load(fileName: ".env");
  runApp(const Weather());
}

class Weather extends StatelessWidget {
  const Weather({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => Weathercubit(),
      child: Builder(
        builder: (context) => BlocBuilder<Weathercubit, WeatherState>(
          builder: (context, state) => MaterialApp(
            theme: ThemeData(
              primarySwatch:
                  BlocProvider.of<Weathercubit>(context).theWeather == null
                  ? Colors.blue
                  : getWeatherColor(
                      BlocProvider.of<Weathercubit>(
                            context,
                          ).theWeather?.weatherStateName ??
                          "Clear",
                    ),
              useMaterial3: false,
            ),
            home: HomePage(),
            debugShowCheckedModeBanner: false,
          ),
        ),
      ),
    );
  }
}

MaterialColor getWeatherColor(String condition) {
  switch (condition) {
    case "Sunny":
    case "Clear":
      return Colors.yellow;

    case "Partly cloudy":
    case "Cloudy":
    case "Overcast":
      return Colors.blueGrey;

    case "Mist":
    case "Fog":
    case "Freezing fog":
      return Colors.grey;

    case "Patchy rain possible":
    case "Patchy light drizzle":
    case "Light drizzle":
    case "Freezing drizzle":
    case "Heavy freezing drizzle":
    case "Patchy light rain":
    case "Light rain":
    case "Moderate rain at times":
    case "Moderate rain":
    case "Heavy rain at times":
    case "Heavy rain":
    case "Light rain shower":
    case "Moderate or heavy rain shower":
    case "Torrential rain shower":
    case "Patchy light rain with thunder":
    case "Moderate or heavy rain with thunder":
      return Colors.blue;

    case "Patchy snow possible":
    case "Blowing snow":
    case "Blizzard":
    case "Patchy light snow":
    case "Light snow":
    case "Patchy moderate snow":
    case "Moderate snow":
    case "Patchy heavy snow":
    case "Heavy snow":
    case "Light snow showers":
    case "Moderate or heavy snow showers":
    case "Patchy light snow with thunder":
    case "Moderate or heavy snow with thunder":
      return Colors.lightBlue;

    case "Patchy sleet possible":
    case "Patchy freezing drizzle possible":
    case "Light sleet":
    case "Moderate or heavy sleet":
    case "Light sleet showers":
    case "Moderate or heavy sleet showers":
      return Colors.cyan;

    case "Thundery outbreaks possible":
      return Colors.deepPurple;

    case "Ice pellets":
    case "Light showers of ice pellets":
    case "Moderate or heavy showers of ice pellets":
      return Colors.teal;

    default:
      return Colors.grey; // fallback for unknown conditions
  }
}
