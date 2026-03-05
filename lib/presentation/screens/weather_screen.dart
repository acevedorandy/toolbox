import 'package:flutter/material.dart';
import '../../data/models/weather_model.dart';
import '../../data/services/weather_service.dart';

class WeatherScreen extends StatefulWidget {
  WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  Weather? weather;
  bool isLoading = false;

  Future<void> loadWeather() async {
    setState(() => isLoading = true);
    weather = await WeatherService.getWeather();
    setState(() => isLoading = false);
  }

  @override
  void initState() {
    super.initState();
    loadWeather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Clima en RD"),
        backgroundColor: Colors.indigo,
        centerTitle: true,
      ),
      body: Center(
        child: isLoading
            ? const CircularProgressIndicator()
            : weather == null
                ? const Text(
                    "Error cargando clima",
                    style: TextStyle(fontSize: 18),
                  )
                : Container(
                    padding: const EdgeInsets.all(20),
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.indigo.shade300, Colors.indigo.shade100],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.indigo.shade100.withOpacity(0.5),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        )
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Icono del clima
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.2),
                          ),
                          child: weather!.icon.isNotEmpty
                              ? Image.network(
                                  "https://www.metaweather.com/static/img/weather/png/${weather!.icon}.png",
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Icon(Icons.cloud, size: 60, color: Colors.white);
                                  },
                                )
                              : const Icon(Icons.cloud, size: 60, color: Colors.white),
                        ),
                        const SizedBox(height: 20),
                        // Temperatura
                        Text(
                          "${weather!.temp.toStringAsFixed(1)} °C",
                          style: const TextStyle(
                              fontSize: 48,
                              fontWeight: FontWeight.bold,
                              color: Colors.white),
                        ),
                        const SizedBox(height: 10),
                        // Descripción
                        Text(
                          weather!.description[0].toUpperCase() +
                              weather!.description.substring(1),
                          style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w500,
                              color: Colors.white70),
                        ),
                        const SizedBox(height: 15),
                        // Ciudad fija
                        const Text(
                          "Santo Domingo, RD",
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                              color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
      ),
    );
  }
}