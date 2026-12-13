import 'package:flutter/material.dart';

import 'add_to_cart.dart';
import '../models/product.dart';
import '../theme/app_colors.dart';
import 'favorite_button.dart';

/// Carte produit : coeur, photo, indicateur, nom, prix et bouton "+".
class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback? onTap; // ouvrir la fiche produit
  final VoidCallback? onAdd; // ajouter au panier

  const ProductCard({super.key, required this.product, this.onTap, this.onAdd});

  /// Un petit trait de l'indicateur sous la photo.
  Widget _bar(Color color) => Expanded(
    child: Container(
      height: 2,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(11),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    // Petite image si elle existe, sinon la première image du produit.
    final imagePath = product.thumbnail ?? product.images.first;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.black, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Coeur en haut à droite
            Align(
              alignment: Alignment.topRight,
              child: FavoriteButton(product: product),
            ),
            // Photo du produit
            Expanded(
              child: Center(
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.contain,
                  errorBuilder: (_, _, _) => const Icon(
                    Icons.chair_outlined,
                    size: 48,
                    color: AppColors.textMuted,
                  ),
                ),
              ),
            ),
            // Indicateur (3 traits)
            Center(
              child: SizedBox(
                width: 136,
                child: Row(
                  children: [
                    _bar(const Color(0xFF595959)),
                    const SizedBox(width: 4),
                    _bar(const Color(0x3B8C8C8C)),
                    const SizedBox(width: 4),
                    _bar(const Color(0x3B8C8C8C)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            // Nom
            Text(
              product.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
            ),
            const SizedBox(height: 4),
            // Prix et bouton "+"
            Row(
              children: [
                Expanded(
                  child: Text(
                    product.formattedPrice,
                    style: const TextStyle(
                      color: AppColors.price,
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: onAdd ?? () => addToCart(context, product),
                  child: Container(
                    width: 37,
                    height: 37,
                    decoration: const BoxDecoration(
                      color: AppColors.sage,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.add, color: Colors.white, size: 24),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
