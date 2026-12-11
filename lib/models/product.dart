/// Représente un meuble vendu dans l'application MONDO.
class Product {
  final int id;
  final String name;
  final double price;
  final String category; // ex. 'Canapés', 'Fauteuils'
  final String description;
  final List<String> images; // vues pour la rotation 360°

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.description,
    required this.images,
  });

  /// Prix au format du prototype : 2989 -> "2 989$".
  String get formattedPrice {
    final digits = price.toStringAsFixed(0);
    final spaced = digits.replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => ' ',
    );
    return '$spaced\$';
  }
}
