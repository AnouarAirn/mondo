import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Barre du bas : Accueil, Favoris, Panier, Profil.
class BottomNav extends StatelessWidget {
  final int currentIndex; // onglet actif (0 = Accueil)
  final ValueChanged<int> onTap;

  const BottomNav({super.key, required this.currentIndex, required this.onTap});

  static const _items = [
    (Icons.home_outlined, 'Accueil'),
    (Icons.favorite_border, 'Favoris'),
    (Icons.shopping_cart_outlined, 'Panier'),
    (Icons.person_outline, 'Profil'),
  ];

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
              onTap: () => onTap(i),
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
