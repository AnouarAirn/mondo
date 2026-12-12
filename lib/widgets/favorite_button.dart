import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/favorites_service.dart';
import '../theme/app_colors.dart';

/// Coeur qui ajoute ou retire un produit des favoris.
class FavoriteButton extends StatelessWidget {
  final Product product;
  final double size;

  const FavoriteButton({super.key, required this.product, this.size = 24});

  @override
  Widget build(BuildContext context) {
    final service = FavoritesService.instance;

    // ListenableBuilder redessine le coeur quand la liste des favoris change.
    return ListenableBuilder(
      listenable: service,
      builder: (context, _) {
        final isFav = service.isFavorite(product);
        return GestureDetector(
          onTap: () => service.toggle(product),
          child: Icon(
            isFav ? Icons.favorite : Icons.favorite_border,
            color: isFav ? AppColors.heart : Colors.black,
            size: size,
          ),
        );
      },
    );
  }
}
