import 'package:flutter/material.dart';

import '../widgets/add_to_cart.dart';
import '../services/favorites_service.dart';
import '../theme/app_colors.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/favorite_button.dart';
import 'home_screen.dart';
import 'product_screen.dart';

/// Écran des favoris : liste des produits aimés.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final service = FavoritesService.instance;

    return Scaffold(
      bottomNavigationBar: BottomNav(currentIndex: 1),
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

            // Bouton retour + titre
            Row(
              children: [
                InkWell(
                  onTap: () {
                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
                    } else {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const HomeScreen()),
                      );
                    }
                  },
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
                const Text(
                  'Favoris',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 29),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Liste (se met à jour quand on ajoute ou retire un favori)
            ListenableBuilder(
              listenable: service,
              builder: (context, _) {
                final items = service.items;

                if (items.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.all(32),
                    child: Center(
                      child: Text(
                        'Aucun favori pour le moment',
                        style: TextStyle(
                          fontSize: 18,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ),
                  );
                }

                return Column(
                  children: [
                    for (final product in items)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 34),
                        child: GestureDetector(
                          onTap: () => openProduct(context, product),
                          child: Container(
                            height: 113,
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.black),
                            ),
                            child: Row(
                              children: [
                                // Photo
                                SizedBox(
                                  width: 140,
                                  height: 69,
                                  child: Image.asset(
                                    product.thumbnail ?? product.images.first,
                                    fit: BoxFit.contain,
                                    errorBuilder: (_, _, _) => const Icon(
                                      Icons.chair_outlined,
                                      size: 40,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 14),
                                // Nom et prix
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        product.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 18,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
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
                                // "+" (relié au panier plus tard) et coeur
                                InkWell(
                                  onTap: () => addToCart(context, product),
                                  child: InkWell(
                                    onTap: () => addToCart(context, product),
                                    child: InkWell(
                                      onTap: () => addToCart(context, product),
                                      child: InkWell(
                                        onTap: () =>
                                            addToCart(context, product),
                                        child: InkWell(
                                          onTap: () =>
                                              addToCart(context, product),
                                          child: InkWell(
                                            onTap: () =>
                                                addToCart(context, product),
                                            child: InkWell(
                                              onTap: () =>
                                                  addToCart(context, product),
                                              child: InkWell(
                                                onTap: () =>
                                                    addToCart(context, product),
                                                child: InkWell(
                                                  onTap: () => addToCart(
                                                    context,
                                                    product,
                                                  ),
                                                  child: InkWell(
                                                    onTap: () => addToCart(
                                                      context,
                                                      product,
                                                    ),
                                                    child: InkWell(
                                                      onTap: () => addToCart(
                                                        context,
                                                        product,
                                                      ),
                                                      child: InkWell(
                                                        onTap: () => addToCart(
                                                          context,
                                                          product,
                                                        ),
                                                        child: InkWell(
                                                          onTap: () =>
                                                              addToCart(
                                                                context,
                                                                product,
                                                              ),
                                                          child: InkWell(
                                                            onTap: () =>
                                                                addToCart(
                                                                  context,
                                                                  product,
                                                                ),
                                                            child: InkWell(
                                                              onTap: () =>
                                                                  addToCart(
                                                                    context,
                                                                    product,
                                                                  ),
                                                              child: InkWell(
                                                                onTap: () =>
                                                                    addToCart(
                                                                      context,
                                                                      product,
                                                                    ),
                                                                child: InkWell(
                                                                  onTap: () =>
                                                                      addToCart(
                                                                        context,
                                                                        product,
                                                                      ),
                                                                  child: InkWell(
                                                                    onTap: () =>
                                                                        addToCart(
                                                                          context,
                                                                          product,
                                                                        ),
                                                                    child: InkWell(
                                                                      onTap: () => addToCart(
                                                                        context,
                                                                        product,
                                                                      ),
                                                                      child: InkWell(
                                                                        onTap: () => addToCart(
                                                                          context,
                                                                          product,
                                                                        ),
                                                                        child: InkWell(
                                                                          onTap: () => addToCart(
                                                                            context,
                                                                            product,
                                                                          ),
                                                                          child: InkWell(
                                                                            onTap: () => addToCart(
                                                                              context,
                                                                              product,
                                                                            ),
                                                                            child: InkWell(
                                                                              onTap: () => addToCart(
                                                                                context,
                                                                                product,
                                                                              ),
                                                                              child: InkWell(
                                                                                onTap: () => addToCart(context, product),
                                                                                child: InkWell(
                                                                                  onTap: () => addToCart(context, product),
                                                                                  child: InkWell(
                                                                                    onTap: () => addToCart(context, product),
                                                                                    child: InkWell(
                                                                                      onTap: () => addToCart(context, product),
                                                                                      child: InkWell(
                                                                                        onTap: () => addToCart(context, product),
                                                                                        child: InkWell(
                                                                                          onTap: () => addToCart(context, product),
                                                                                          child: InkWell(
                                                                                            onTap: () => addToCart(context, product),
                                                                                            child: InkWell(
                                                                                              onTap: () => addToCart(context, product),
                                                                                              child: InkWell(
                                                                                                onTap: () => addToCart(context, product),
                                                                                                child: InkWell(
                                                                                                  onTap: () => addToCart(context, product),
                                                                                                  child: InkWell(
                                                                                                    onTap: () => addToCart(context, product),
                                                                                                    child: InkWell(
                                                                                                      onTap: () => addToCart(context, product),
                                                                                                      child: InkWell(
                                                                                                        onTap: () => addToCart(context, product),
                                                                                                        child: InkWell(
                                                                                                          onTap: () => addToCart(context, product),
                                                                                                          child: InkWell(
                                                                                                            onTap: () => addToCart(context, product),
                                                                                                            child: InkWell(
                                                                                                              onTap: () => addToCart(context, product),
                                                                                                              child: InkWell(onTap: () => addToCart(context, product), child: const Icon(Icons.add, size: 18)),
                                                                                                            ),
                                                                                                          ),
                                                                                                        ),
                                                                                                      ),
                                                                                                    ),
                                                                                                  ),
                                                                                                ),
                                                                                              ),
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                FavoriteButton(product: product),
                                const SizedBox(width: 6),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
