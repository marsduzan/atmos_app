import 'package:flutter/material.dart';

class CiudadSearchDialog extends StatefulWidget {
  const CiudadSearchDialog({super.key});

  @override
  State<CiudadSearchDialog> createState() => _CiudadSearchDialogState();
}

class _CiudadSearchDialogState extends State<CiudadSearchDialog> {
  final TextEditingController _ciudadController = TextEditingController();

  @override
  void dispose() {
    // Se ejecuta cuando el diálogo se cierra
    _ciudadController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      title: const Text('Search City'),
      content: SizedBox(
        height: 60,
        width: 300,
        child: Center(
          child: TextField(
            controller: _ciudadController,
            decoration: const InputDecoration(
              helperText: "Type city name",
              helperStyle: TextStyle(fontSize: 12, color: Colors.black54),
              hintText: "Example: London",
              hintStyle: TextStyle(fontSize: 12, color: Colors.black54),
              fillColor: Colors.black12,
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          style: TextButton.styleFrom(foregroundColor: Colors.black),
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.amberAccent,
            foregroundColor: Colors.black,
          ),
          onPressed: () {
            final city = _ciudadController.text;
            print("Searching for: $city");
            Navigator.pop(context, city);
          },
          child: const Text('Search'),
        ),
      ],
    );
  }
}
