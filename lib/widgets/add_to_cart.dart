import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/cart_service.dart';

/// Ajoute un produit au panier et affiche une confirmation.
void addToCart(BuildContext context, Product product) {
  CartService.instance.add(product);

  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text('${product.name} ajouté au panier'),
        duration: const Duration(seconds: 2),
      ),
    );
}
