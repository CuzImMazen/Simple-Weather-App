class WeatherModel {
  final String cityName;
  final double temperature;
  final double minTemperature;
  final double maxTemperature;
  final String weatherStateName;
  final String weatherImage;
  WeatherModel({
    required this.cityName,
    required this.temperature,
    required this.minTemperature,
    required this.maxTemperature,
    required this.weatherStateName,
    required this.weatherImage,
  });

  factory WeatherModel.fromJson(dynamic json) {
    return WeatherModel(
      cityName: json["location"]["name"],
      temperature: json["forecast"]["forecastday"][0]["day"]["avgtemp_c"]
          .toDouble(),
      minTemperature: json["forecast"]["forecastday"][0]["day"]["mintemp_c"]
          .toDouble(),
      maxTemperature: json["forecast"]["forecastday"][0]["day"]["maxtemp_c"]
          .toDouble(),
      weatherStateName: json["current"]["condition"]["text"],
      weatherImage: json["current"]["condition"]["icon"],
    );
  }
}
