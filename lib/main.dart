import 'package:flutter/material.dart';

import 'theme/app_theme.dart';

void main() => runApp(const MondoApp());

class MondoApp extends StatelessWidget {
  const MondoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MONDO',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: ElevatedButton(
              onPressed: () {},
              child: const Text('Commencer'),
            ),
          ),
        ),
      ),
    );
  }
}
