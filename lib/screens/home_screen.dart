import 'package:flutter/material.dart';

import '../data/products_data.dart';
import '../models/product.dart';
import '../theme/app_colors.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/product_card.dart';
import 'category_screen.dart';
import 'product_screen.dart';

/// Écran d'accueil : recherche, catégories et produits populaires.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _categories = ['Canapés', 'Chaises', 'Lampes', 'Déco'];
  static const _popularIds = [5, 2]; // Fauteuil Nawabari, Canapés Nuage

  String _query = ''; // texte tapé dans la recherche

  /// Sans recherche : les produits populaires.
  /// Avec recherche : les produits dont le nom correspond.
  List<Product> get _visible {
    if (_query.isEmpty) {
      return products.where((p) => _popularIds.contains(p.id)).toList();
    }
    return products
        .where((p) => p.name.toLowerCase().contains(_query.toLowerCase()))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final list = _visible;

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
            const SizedBox(height: 28),

            // Titre + avatar
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Découvrez les\nmeilleurs meubles',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 22),
                  ),
                ),
                ClipOval(
                  child: Image.asset(
                    'assets/images/avatar.png',
                    width: 58,
                    height: 55,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => const CircleAvatar(
                      radius: 28,
                      child: Icon(Icons.person),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 26),

            // Champ de recherche
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                onChanged: (value) => setState(() => _query = value),
                style: const TextStyle(fontSize: 19),
                decoration: InputDecoration(
                  hintText: 'Rechercher des meubles',
                  hintStyle: const TextStyle(
                    fontWeight: FontWeight.w200,
                    fontSize: 19,
                    color: AppColors.hint,
                  ),
                  prefixIcon: const Icon(Icons.search, color: Colors.black),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 18),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: const BorderSide(color: Colors.black),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Catégories
            const Text(
              'Catégories',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 22),
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 43,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                separatorBuilder: (_, _) => const SizedBox(width: 7),
                itemBuilder: (_, i) {
                  final name = _categories[i];
                  return GestureDetector(
                    // Ouvre l'écran de la catégorie choisie
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CategoryScreen(category: name),
                      ),
                    ),
                    child: Container(
                      width: 109,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.sage,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Text(
                        name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 19,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),

            // Populaire
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'Populaire',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 22),
                ),
                Padding(
                  padding: EdgeInsets.only(right: 10),
                  child: Text(
                    'Voir tout',
                    style: TextStyle(
                      color: AppColors.textMuted,
                      fontWeight: FontWeight.w700,
                      fontSize: 19,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            if (list.isEmpty)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: Text('Aucun meuble trouvé')),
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
