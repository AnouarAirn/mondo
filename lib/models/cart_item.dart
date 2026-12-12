import 'product.dart';

/// Une ligne du panier : un produit et sa quantité.
class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  /// Prix de la ligne (prix × quantité).
  double get subtotal => product.price * quantity;
}
