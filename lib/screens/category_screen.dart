import 'package:flutter/material.dart';

import '../data/products_data.dart';
import '../models/product.dart';
import '../theme/app_colors.dart';
import '../utils/price_format.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/product_card.dart';
import 'product_screen.dart';

/// Les façons de trier la liste.
enum SortOption { none, priceAsc, priceDesc, name }

/// Écran d'une catégorie (ex. Canapés) avec tri et filtre de prix.
class CategoryScreen extends StatefulWidget {
  final String category;

  const CategoryScreen({super.key, this.category = 'Canapés'});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  static const double _maxPossible = 10000;

  SortOption _sort = SortOption.none;
  double _maxPrice = _maxPossible; // filtre : prix maximum

  String _sortLabel(SortOption option) {
    switch (option) {
      case SortOption.none:
        return 'Par défaut';
      case SortOption.priceAsc:
        return 'Prix croissant';
      case SortOption.priceDesc:
        return 'Prix décroissant';
      case SortOption.name:
        return 'Nom (A-Z)';
    }
  }

  /// Produits de la catégorie, filtrés par prix puis triés.
  List<Product> get _visible {
    final list = products
        .where((p) => p.category == widget.category && p.price <= _maxPrice)
        .toList();

    switch (_sort) {
      case SortOption.priceAsc:
        list.sort((a, b) => a.price.compareTo(b.price));
      case SortOption.priceDesc:
        list.sort((a, b) => b.price.compareTo(a.price));
      case SortOption.name:
        list.sort((a, b) => a.name.compareTo(b.name));
      case SortOption.none:
        break;
    }
    return list;
  }

  /// Feuille du bas pour choisir le tri.
  void _openSort() {
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final option in SortOption.values)
              ListTile(
                title: Text(_sortLabel(option)),
                trailing: _sort == option ? const Icon(Icons.check) : null,
                onTap: () {
                  setState(() => _sort = option);
                  Navigator.pop(sheetContext);
                },
              ),
          ],
        ),
      ),
    );
  }

  /// Feuille du bas pour choisir le prix maximum.
  void _openFilter() {
    var temp = _maxPrice;

    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, setSheet) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Prix maximum',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
                ),
                const SizedBox(height: 4),
                Text('${formatNumber(temp)} \$'),
                Slider(
                  value: temp,
                  min: 0,
                  max: _maxPossible,
                  divisions: 100,
                  activeColor: AppColors.sageDark,
                  onChanged: (value) => setSheet(() => temp = value),
                ),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          setState(() => _maxPrice = _maxPossible);
                          Navigator.pop(sheetContext);
                        },
                        child: const Text('Réinitialiser'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() => _maxPrice = temp);
                          Navigator.pop(sheetContext);
                        },
                        child: const Text('Appliquer'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Bouton pilule vert avec texte et icône (Trier / Filtres).
  Widget _pill(String label, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final list = _visible;

    return Scaffold(
      bottomNavigationBar: BottomNav(currentIndex: 0),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(12, 24, 12, 16),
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
                  widget.category,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 29,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),

            // Trier et Filtres
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Row(
                children: [
                  _pill('Trier', Icons.keyboard_arrow_down, _openSort),
                  const SizedBox(width: 10),
                  _pill('Filtres', Icons.tune, _openFilter),
                ],
              ),
            ),
            const SizedBox(height: 22),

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
