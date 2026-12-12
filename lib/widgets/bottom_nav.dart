import 'package:flutter/material.dart';

import '../screens/cart_screen.dart';
import '../screens/favorites_screen.dart';
import '../screens/home_screen.dart';
import '../theme/app_colors.dart';

/// Barre du bas : Accueil, Favoris, Panier, Profil.
/// Elle ouvre elle-même l'écran correspondant à l'onglet touché.
class BottomNav extends StatelessWidget {
  final int currentIndex; // onglet actif (0 = Accueil)

  const BottomNav({super.key, required this.currentIndex});

  static const _items = [
    (Icons.home_outlined, 'Accueil'),
    (Icons.favorite_border, 'Favoris'),
    (Icons.shopping_cart_outlined, 'Panier'),
    (Icons.person_outline, 'Profil'),
  ];

  /// Remplace la pile d'écrans par l'écran de l'onglet choisi.
  void _openTab(BuildContext context, int index) {
    final Widget? page = switch (index) {
      0 => const HomeScreen(),
      1 => const FavoritesScreen(),
      2 => const CartScreen(),
      _ => null, // Profil : plus tard
    };
    if (page == null) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => page),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.only(top: 12, bottom: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          for (var i = 0; i < _items.length; i++)
            InkWell(
              onTap: () => _openTab(context, i),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _items[i].$1,
                    size: 30,
                    color: i == currentIndex
                        ? AppColors.navActive
                        : Colors.black,
                  ),
                  const SizedBox(height: 2),
                  Text(_items[i].$2, style: const TextStyle(fontSize: 18)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
