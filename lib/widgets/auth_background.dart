import 'package:flutter/material.dart';

/// Fond dégradé vert des écrans de connexion et d'inscription.
class AuthBackground extends StatelessWidget {
  final Widget child;

  const AuthBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF70826A),
            Color(0xFFC1D2BA),
            Color(0xFF8A9C84),
            Color(0xFF7D8F77),
            Color(0xFF8FA189),
          ],
          stops: [0.0, 0.52, 0.70, 0.78, 1.0],
        ),
      ),
      child: child,
    );
  }
}
