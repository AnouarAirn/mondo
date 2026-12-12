import 'package:flutter/foundation.dart';

import '../models/product.dart';

/// Gère la liste des favoris (en mémoire) et prévient les écrans
/// quand elle change.
class FavoritesService extends ChangeNotifier {
  FavoritesService._(); // constructeur privé : une seule instance
  static final FavoritesService instance = FavoritesService._();

  final List<Product> _items = [];

  /// Les produits favoris (lecture seule).
  List<Product> get items => List.unmodifiable(_items);

  bool isFavorite(Product product) => _items.any((p) => p.id == product.id);

  /// Ajoute le produit s'il n'est pas favori, le retire sinon.
  void toggle(Product product) {
    if (isFavorite(product)) {
      _items.removeWhere((p) => p.id == product.id);
    } else {
      _items.add(product);
    }
    notifyListeners(); // les écrans se redessinent
  }
}
