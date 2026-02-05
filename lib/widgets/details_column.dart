import 'package:flutter/material.dart';

class WeatherDetail extends StatelessWidget {
  final String label;
  final String value;

  const WeatherDetail({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: text.labelMedium),
            const SizedBox(height: 5),
            Text(value, style: text.labelMedium),
          ],
        ),
        Divider(color: colors.onPrimary, thickness: 1),
        SizedBox(height: 20),
      ],
    );
  }
}
