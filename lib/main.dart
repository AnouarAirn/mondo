import 'package:flutter/material.dart';

import 'screens/login_screen.dart';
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
      home: const LoginScreen(),
    );
  }
}
