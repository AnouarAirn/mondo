import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
import 'widgets/phone_frame.dart';

void main() => runApp(const MondoApp());

class MondoApp extends StatelessWidget {
  const MondoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MONDO',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      builder: (context, child) => PhoneFrame(child: child!),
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
