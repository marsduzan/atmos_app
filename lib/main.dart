import 'package:flutter/material.dart';
import 'package:atmos_app/view/home_screen.dart';
import 'package:atmos_app/data/weather_service.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const WeatherHome(),
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.amberAccent,
          primary: Colors.amberAccent,
          onPrimary: Colors.black,
        ),
        textTheme: const TextTheme(
          // Estilo para la temperatura (Display)
          displayLarge: TextStyle(
            fontFamily: 'Outfit',
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
            fontSize: 35,
          ),
          // Estilo para la ciudad (Headline)
          headlineMedium: TextStyle(
            fontFamily: 'Outfit',
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
            fontSize: 25,
          ),
          // Estilo para etiquetas (Label)
          labelMedium: TextStyle(
            fontFamily: 'Outfit',
            letterSpacing: 3,
            color: Colors.black,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
