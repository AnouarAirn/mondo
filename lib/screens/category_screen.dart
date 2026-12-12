import 'package:flutter/material.dart';

import '../data/products_data.dart';
import '../theme/app_colors.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/product_card.dart';
import 'product_screen.dart';

/// Écran d'une catégorie (ex. Canapés) : produits de cette catégorie.
class CategoryScreen extends StatelessWidget {
  final String category;

  const CategoryScreen({super.key, this.category = 'Canapés'});

  /// Bouton pilule vert avec texte et icône (Trier / Filtres).
  Widget _pill(String label, IconData icon) {
    return Container(
      height: 43,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.sage,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 19),
          ),
          const SizedBox(width: 10),
          Icon(icon, size: 22, color: Colors.black),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Produits de la catégorie choisie.
    final list = products.where((p) => p.category == category).toList();

    return Scaffold(
      bottomNavigationBar: BottomNav(currentIndex: 0, onTap: (i) {}),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(12, 24, 12, 16),
          children: [
            // Logo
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
            const SizedBox(height: 24),

            // Bouton retour + titre
            Row(
              children: [
                InkWell(
                  onTap: () => Navigator.pop(context),
                  customBorder: const CircleBorder(),
                  child: Container(
                    width: 37,
                    height: 37,
                    decoration: const BoxDecoration(
                      color: Color(0xFF3B3B3B),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                Text(
                  category,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 29,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),

            // Boutons Trier et Filtres
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Row(
                children: [
                  _pill('Trier', Icons.keyboard_arrow_down),
                  const SizedBox(width: 10),
                  _pill('Filtres', Icons.tune),
                ],
              ),
            ),
            const SizedBox(height: 22),

            // Liste des produits
            if (list.isEmpty)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: Text('Aucun meuble dans cette catégorie')),
              )
            else
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 0.85,
                children: [
                  for (final p in list)
                    ProductCard(
                      product: p,
                      onTap: () => openProduct(context, p),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
