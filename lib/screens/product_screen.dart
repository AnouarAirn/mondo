import 'package:flutter/material.dart';

import '../models/product.dart';
import '../theme/app_colors.dart';
import '../widgets/add_to_cart.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/favorite_button.dart';

/// Ouvre la fiche d'un produit (utilisé par les cartes produit).
void openProduct(BuildContext context, Product product) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => ProductScreen(product: product)),
  );
}

/// Fiche produit avec vue 360° : on glisse pour faire tourner le meuble.
class ProductScreen extends StatefulWidget {
  final Product product;

  const ProductScreen({super.key, required this.product});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  static const double _step = 60; // pixels à glisser pour changer de vue

  int _view = 0; // index de la vue affichée
  double _dragged = 0; // distance glissée depuis le dernier changement

  /// Appelée à chaque mouvement du doigt ou de la souris.
  void _onDrag(DragUpdateDetails details) {
    final count = widget.product.images.length;
    if (count < 2) return; // une seule image : rien à faire tourner

    _dragged += details.delta.dx;
    if (_dragged <= -_step) {
      setState(() => _view = (_view + 1) % count); // vue suivante
      _dragged = 0;
    } else if (_dragged >= _step) {
      setState(() => _view = (_view - 1 + count) % count); // vue précédente
      _dragged = 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      bottomNavigationBar: BottomNav(currentIndex: 0),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(12, 34, 12, 16),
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
            const SizedBox(height: 31),

            // Bouton retour
            Align(
              alignment: Alignment.centerLeft,
              child: InkWell(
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
            ),
            const SizedBox(height: 30),

            // Zone de visualisation 360°
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 7),
              child: GestureDetector(
                onHorizontalDragUpdate: _onDrag,
                child: Container(
                  height: 240,
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.black, width: 1),
                  ),
                  child: Stack(
                    children: [
                      // Image du meuble (fondu entre les vues)
                      Positioned.fill(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 28,
                          ),
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 250),
                            child: Image.asset(
                              product.images[_view],
                              key: ValueKey(_view),
                              fit: BoxFit.contain,
                              errorBuilder: (_, _, _) => const Icon(
                                Icons.chair_outlined,
                                size: 64,
                                color: AppColors.textMuted,
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Badge 360°
                      Positioned(
                        left: 7,
                        top: 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.sage,
                            borderRadius: BorderRadius.circular(22),
                          ),
                          child: const Text(
                            '360°',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),
                      // Coeur (favori)
                      Positioned(
                        right: 14,
                        top: 12,
                        child: FavoriteButton(product: product),
                      ),
                      // Bouton "+" : ajoute au panier
                      Positioned(
                        right: 10,
                        bottom: 10,
                        child: GestureDetector(
                          onTap: () => addToCart(context, product),
                          child: Container(
                            width: 37,
                            height: 37,
                            decoration: const BoxDecoration(
                              color: AppColors.sage,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.add,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 54),

            // Nom et prix
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      product.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  Text(
                    product.formattedPrice,
                    style: const TextStyle(
                      color: AppColors.price,
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // Description
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                product.description,
                style: const TextStyle(fontSize: 12, color: Color(0xFF585858)),
              ),
            ),
            const SizedBox(height: 50),

            // Bouton Ajouter au panier
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: ElevatedButton(
                onPressed: () => addToCart(context, product),
                child: const Text('Ajouter au panier'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
