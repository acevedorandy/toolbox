class Weather {
  final double temp;
  final String description;
  final String icon;

  Weather({
    required this.temp,
    required this.description,
    required this.icon,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    final weatherData = json['consolidated_weather'][0];
    return Weather(
      temp: weatherData['the_temp']?.toDouble() ?? 0,
      description: weatherData['weather_state_name'] ?? '',
      icon: weatherData['weather_state_abbr'] ?? 'c',
    );
  }
}