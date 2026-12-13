import 'package:flutter/material.dart';
import 'home_screen.dart';

/// Écran affiché une fois la commande confirmée.
class ConfirmationScreen extends StatelessWidget {
  const ConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            children: [
              const SizedBox(height: 25),

              // Logo complet
              Image.asset(
                'assets/images/logo_noir_complet.png',
                width: 180,
                height: 134,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => const Text(
                  'MONDO',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 28),
                ),
              ),
              const SizedBox(height: 34),

              // Cercle vert avec coche blanche
              Container(
                width: 139,
                height: 139,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF4CE56B),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x884CE56B),
                      blurRadius: 40,
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: const Icon(Icons.check, color: Colors.white, size: 90),
              ),
              const SizedBox(height: 40),

              // Titre
              const Text(
                'commande confirmée',
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 35),
              ),
              const SizedBox(height: 18),

              // Message
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Merci! vous recevrez un courriel avec le suivi de livraison',
                    style: TextStyle(fontWeight: FontWeight.w300, fontSize: 15),
                  ),
                ),
              ),

              const Spacer(),

              // Retour à l'accueil
              ElevatedButton(
                onPressed: () => Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeScreen()),
                  (route) => false,
                ),
                child: const Text("Retour à l'accueil"),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
