import 'package:flutter/material.dart';
import 'package:weather/weather.dart';

Widget WeatherIcon(Weather weather) {
  final String? iconCode = weather.weatherIcon;

  if (iconCode == null) return const SizedBox();

  return SizedBox(
    width: 120,
    height: 120,
    child: OverflowBox(
      maxWidth: 180,
      maxHeight: 180,
      child: Image.network(
        "https://openweathermap.org/img/wn/$iconCode@2x.png",

        color: Colors.black,

        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return const CircularProgressIndicator();
        },
      ),
    ),
  );
}
