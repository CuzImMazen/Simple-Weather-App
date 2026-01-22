import 'package:flutter/material.dart';

class ErrorWeatherBody extends StatelessWidget {
  const ErrorWeatherBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'City Not Found ❌',
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
          Text(
            'Try Searching Again 🔍',
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
