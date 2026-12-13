import 'package:flutter_test/flutter_test.dart';
import 'package:mondo/data/products_data.dart';
import 'package:mondo/services/cart_service.dart';

void main() {
  final cart = CartService.instance;

  setUp(() => cart.clear());

  test('ajouter deux fois le même produit augmente la quantité', () {
    cart.add(products.first);
    cart.add(products.first);

    expect(cart.items.length, 1);
    expect(cart.itemCount, 2);
  });

  test('le total est la somme des lignes', () {
    cart.add(products[0]);
    cart.add(products[1]);

    expect(cart.total, products[0].price + products[1].price);
  });

  test('le code MONDO10 donne 10 % de rabais', () {
    cart.add(products[0]);
    cart.applyPromo('MONDO10');

    expect(cart.total, closeTo(products[0].price * 0.9, 0.001));
  });

  test('diminuer la quantité à zéro retire la ligne', () {
    cart.add(products[0]);
    cart.decrease(products[0]);

    expect(cart.items, isEmpty);
  });
}
