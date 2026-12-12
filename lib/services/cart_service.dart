import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';
import '../models/product.dart';

/// Gère le panier (en mémoire) : ajout, quantité, suppression, total.
class CartService extends ChangeNotifier {
  CartService._(); // constructeur privé : une seule instance
  static final CartService instance = CartService._();

  final List<CartItem> _items = [];
  String _promoCode = '';
  double _discountRate = 0; // 0.10 = 10 % de rabais

  List<CartItem> get items => List.unmodifiable(_items);
  String get promoCode => _promoCode;
  double get discountRate => _discountRate;

  /// Nombre total d'articles (quantités additionnées).
  int get itemCount => _items.fold<int>(0, (sum, i) => sum + i.quantity);

  /// Total avant rabais.
  double get subtotal => _items.fold<double>(0, (sum, i) => sum + i.subtotal);

  /// Total à payer, rabais appliqué.
  double get total => subtotal * (1 - _discountRate);

  /// Ajoute un produit, ou augmente sa quantité s'il est déjà au panier.
  void add(Product product) {
    final index = _items.indexWhere((i) => i.product.id == product.id);
    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(product: product));
    }
    notifyListeners();
  }

  /// Diminue la quantité ; à zéro, le produit est retiré du panier.
  void decrease(Product product) {
    final index = _items.indexWhere((i) => i.product.id == product.id);
    if (index < 0) return;
    _items[index].quantity--;
    if (_items[index].quantity <= 0) _items.removeAt(index);
    notifyListeners();
  }

  /// Retire complètement un produit.
  void remove(Product product) {
    _items.removeWhere((i) => i.product.id == product.id);
    notifyListeners();
  }

  /// Applique un code promo. Seul MONDO10 est valide (10 % de rabais).
  bool applyPromo(String code) {
    _promoCode = code;
    _discountRate = code.trim().toUpperCase() == 'MONDO10' ? 0.10 : 0;
    notifyListeners();
    return _discountRate > 0;
  }

  /// Vide le panier (après une commande).
  void clear() {
    _items.clear();
    _promoCode = '';
    _discountRate = 0;
    notifyListeners();
  }
}
