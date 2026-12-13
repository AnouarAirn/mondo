import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/cart_service.dart';
import '../services/favorites_service.dart';
import '../theme/app_colors.dart';
import '../widgets/bottom_nav.dart';
import 'login_screen.dart';

/// Profil : infos du compte connecté et déconnexion.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  /// Une ligne d'information (titre à gauche, valeur à droite).
  Widget _infoRow(String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black),
      ),
      child: Row(
        children: [
          Text(label, style: const TextStyle(fontSize: 16)),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = AuthService.instance.currentUser;
    final name = user?.name ?? 'Invité';
    final email = user?.email ?? '';

    return Scaffold(
      bottomNavigationBar: BottomNav(currentIndex: 3),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(12, 34, 12, 16),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Image.asset(
                'assets/images/logo.png',
                height: 35,
                errorBuilder: (_, _, _) => const Text(
                  'MONDO',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 22),
                ),
              ),
            ),
            const SizedBox(height: 31),
            const Padding(
              padding: EdgeInsets.only(left: 56),
              child: Text(
                'Profil',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 29),
              ),
            ),
            const SizedBox(height: 36),

            // Avatar avec l'initiale du nom
            Center(
              child: CircleAvatar(
                radius: 48,
                backgroundColor: AppColors.sage,
                child: Text(
                  name.isEmpty ? '?' : name[0].toUpperCase(),
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Text(
                name,
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 22),
              ),
            ),
            Center(
              child: Text(
                email,
                style: const TextStyle(fontSize: 16, color: AppColors.textMuted),
              ),
            ),
            const SizedBox(height: 28),

            _infoRow('Favoris', '${FavoritesService.instance.items.length}'),
            _infoRow('Articles au panier', '${CartService.instance.itemCount}'),
            const SizedBox(height: 22),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: ElevatedButton(
                onPressed: () {
                  AuthService.instance.logout();
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (route) => false,
                  );
                },
                child: const Text('Se déconnecter'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
