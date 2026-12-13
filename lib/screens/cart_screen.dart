import 'package:flutter/material.dart';

import 'payment_screen.dart';
import '../models/cart_item.dart';
import '../services/cart_service.dart';
import '../theme/app_colors.dart';
import '../utils/price_format.dart';
import '../widgets/bottom_nav.dart';

/// Écran du panier : lignes, quantités, code promo et total.
class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final _cart = CartService.instance;
  final _promoController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _promoController.text = _cart.promoCode; // reprend le code déjà saisi
  }

  @override
  void dispose() {
    _promoController.dispose();
    super.dispose();
  }

  /// Petit bouton – ou + de la quantité.
  Widget _quantityButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Icon(icon, size: 16),
      ),
    );
  }

  /// Une ligne du panier.
  Widget _row(CartItem item) {
    final product = item.product;

    return Container(
      height: 113,
      margin: const EdgeInsets.only(bottom: 34),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 140,
            height: 69,
            child: Image.asset(
              product.thumbnail ?? product.images.first,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) =>
                  const Icon(Icons.chair_outlined, size: 40),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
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
                  Text(
                    product.formattedPrice,
                    style: const TextStyle(
                      color: AppColors.border,
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                    ),
                  ),
                  const Spacer(),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _quantityButton(
                          Icons.remove,
                          () => _cart.decrease(product),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          child: Text(
                            '${item.quantity}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        _quantityButton(Icons.add, () => _cart.add(product)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNav(currentIndex: 2),
      body: SafeArea(
        // Redessine l'écran à chaque changement du panier
        child: ListenableBuilder(
          listenable: _cart,
          builder: (context, _) {
            final items = _cart.items;

            return ListView(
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
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 22,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 31),

                // Titre
                const Padding(
                  padding: EdgeInsets.only(left: 56),
                  child: Text(
                    'Panier',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 29),
                  ),
                ),
                const SizedBox(height: 21),

                // Lignes du panier
                if (items.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 40),
                    child: Center(
                      child: Text(
                        'Votre panier est vide',
                        style: TextStyle(
                          fontSize: 18,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ),
                  )
                else
                  for (final item in items) _row(item),

                // Code promo
                TextField(
                  controller: _promoController,
                  onChanged: (value) => _cart.applyPromo(value),
                  style: const TextStyle(fontSize: 15),
                  decoration: InputDecoration(
                    hintText: 'Code Promo',
                    hintStyle: const TextStyle(
                      fontWeight: FontWeight.w300,
                      fontSize: 15,
                      color: AppColors.border,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Colors.black),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Colors.black),
                    ),
                  ),
                ),
                if (_cart.discountRate > 0)
                  Padding(
                    padding: const EdgeInsets.only(left: 16, top: 6),
                    child: Text(
                      'Code appliqué : -${(_cart.discountRate * 100).round()} %',
                      style: const TextStyle(
                        color: AppColors.price,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                  ),
                const SizedBox(height: 40),

                // Total
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Row(
                    children: [
                      const Text(
                        'Total',
                        style: TextStyle(
                          fontWeight: FontWeight.w300,
                          fontSize: 30,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '${formatNumber(_cart.total)} \$',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 25,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),

                // Bouton Commander (désactivé si le panier est vide)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: ElevatedButton(
                    onPressed: items.isEmpty
                        ? null
                        : () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const PaymentScreen(),
                            ),
                          ),
                    child: const Text('Commander'),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
