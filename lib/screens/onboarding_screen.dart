import 'package:flutter/material.dart';

import 'home_screen.dart';

/// Écran de bienvenue avec un GIF animé en boucle.
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  'assets/images/onboarding.gif',
                  fit: BoxFit.cover,
                  gaplessPlayback: true,
                  filterQuality: FilterQuality.medium,
                  errorBuilder: (_, _, _) =>
                      Container(color: const Color(0xFFB8A99A)),
                ),
                Positioned(
                  left: 10,
                  top: 32,
                  child: Image.asset(
                    'assets/images/logo_blanc.png',
                    width: 59,
                    height: 44,
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) => const SizedBox(),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(13, 0, 13, 95),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Profitez de vos\nachats en ligne.',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 24),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Parcourez toutes les catégories et achetez les meilleurs '
                  'meubles pour la maison de vos rêves.',
                  style: TextStyle(
                    fontWeight: FontWeight.w300,
                    fontSize: 12,
                    color: Color(0xFF484848),
                  ),
                ),
                const SizedBox(height: 44),
                Center(
                  child: SizedBox(
                    width: 235,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => const HomeScreen()),
                        (route) => false,
                      ),
                      child: const Text('Commencer'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
