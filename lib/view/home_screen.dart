import 'package:atmos_app/widgets/show_dialog.dart';
import 'package:flutter/material.dart';
import 'package:atmos_app/data/weather_service.dart';
import 'package:weather/weather.dart';
import 'package:intl/intl.dart';
import 'package:atmos_app/widgets/weather_icon.dart';
import 'package:atmos_app/widgets/details_column.dart';
import 'package:atmos_app/widgets/show_dialog.dart';

class WeatherHome extends StatefulWidget {
  const WeatherHome({super.key});

  @override
  State<WeatherHome> createState() => _WeatherHomeState();
}

class _WeatherHomeState extends State<WeatherHome> {
  final WeatherService _service = WeatherService();

  String _ciudadActual = "Miami";
  String _ultimaCiudadExitosa = "Miami";

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      body: SafeArea(
        child: FutureBuilder<Weather>(
          future: _service.fetchWeather(_ciudadActual),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      color: Colors.black,
                      size: 60,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Ups, we can't find the weather for '$_ciudadActual'.",
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        // Esto fuerza al FutureBuilder a intentarlo de nuevo
                        setState(() {
                          _ciudadActual = _ultimaCiudadExitosa;
                          // No cambia la ciudad, pero sí el estado, lo que hace que se vuelva a ejecutar el FutureBuilder
                        });
                      },
                      child: const Text(
                        "Try Again",
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                  ],
                ),
              );
            }

            final weather = snapshot.data!;

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
              child: Column(
                // Culumn padre
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // 1. BLOQUE SUPERIOR (Título y Fecha)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            weather.areaName ?? "",
                            style: Theme.of(context).textTheme.displayLarge,
                          ),
                          IconButton(
                            onPressed: () async {
                              final ciudad = await showDialog<String>(
                                context: context,
                                builder: (context) =>
                                    const CiudadSearchDialog(),
                              );

                              if (ciudad != null && ciudad.isNotEmpty) {
                                setState(() {
                                  _ultimaCiudadExitosa = _ciudadActual;
                                  _ciudadActual = ciudad;
                                });
                              }
                            },
                            icon: const Icon(Icons.search, color: Colors.black),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            DateFormat('dd/MM/yyyy').format(weather.date!),
                            style: TextStyle(
                              letterSpacing: 2,
                              color: colors.onPrimary,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            DateFormat.jm().format(weather.date!),
                            style: TextStyle(
                              letterSpacing: 2,
                              color: colors.onPrimary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  // 2. BLOQUE CENTRAL (Icono y Temperatura)
                  Column(
                    children: [
                      WeatherIcon(weather),
                      Text(
                        "${weather.temperature?.celsius?.toStringAsFixed(1)}°C",
                        style: text.headlineMedium,
                      ),
                      SizedBox(height: 10),
                      Text(
                        weather.weatherDescription?.toUpperCase() ?? "",
                        style: text.labelMedium,
                      ),
                    ],
                  ),

                  // 3. BLOQUE INFERIOR (Detalles adicionales)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        WeatherDetail(
                          label: "HUMIDITY",
                          value: "${weather.humidity}%",
                        ),
                        WeatherDetail(
                          label: "WIND SPEED",
                          value: "${weather.windSpeed} km/h",
                        ),
                        WeatherDetail(
                          label: "MAX",
                          value:
                              "${weather.tempMax?.celsius?.toStringAsFixed(1)}°C",
                        ),
                        WeatherDetail(
                          label: "MIN",
                          value:
                              "${weather.tempMin?.celsius?.toStringAsFixed(1)}°C",
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // Widget auxiliar para no repetir código en los detalles
}
