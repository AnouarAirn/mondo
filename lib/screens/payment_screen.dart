import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/cart_service.dart';
import '../theme/app_colors.dart';
import '../widgets/bottom_nav.dart';
import 'confirmation_screen.dart';

/// Mode de paiement choisi.
enum PaymentMethod { delivery, card }

/// Écran de paiement : adresse, mode de paiement et carte (formulaire validé).
class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _address = TextEditingController(text: '2200 Rue York, Toronto');
  final _cardNumber = TextEditingController();
  final _expiry = TextEditingController();
  final _cvc = TextEditingController();

  PaymentMethod _method = PaymentMethod.delivery;

  @override
  void dispose() {
    _address.dispose();
    _cardNumber.dispose();
    _expiry.dispose();
    _cvc.dispose();
    super.dispose();
  }

  bool get _payByCard => _method == PaymentMethod.card;

  /// Style commun des champs (bordure noire, texte gris).
  InputDecoration _decoration(String hint, {double radius = 16}) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius),
      borderSide: const BorderSide(color: Colors.black),
    );
    final errorBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius),
      borderSide: const BorderSide(color: AppColors.heart),
    );
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 16,
        color: AppColors.border,
      ),
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
      enabledBorder: border,
      focusedBorder: border,
      errorBorder: errorBorder,
      focusedErrorBorder: errorBorder,
    );
  }

  /// Carte "option" avec un bouton radio personnalisé.
  Widget _option(String label, PaymentMethod value) {
    final selected = _method == value;

    return GestureDetector(
      onTap: () => setState(() => _method = value),
      child: Container(
        height: 64,
        margin: const EdgeInsets.only(top: 22),
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.black),
        ),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black, width: 1.5),
              ),
              child: selected
                  ? Center(
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFF2F4F37),
                        ),
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 28),
            Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }

  /// Valide le formulaire, vide le panier et ouvre la confirmation.
  void _confirm() {
    if (!_formKey.currentState!.validate()) return;

    CartService.instance.clear();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const ConfirmationScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNav(currentIndex: 2),
      body: SafeArea(
        child: Form(
          key: _formKey,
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

              // Retour + titre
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
                  const Text(
                    'Paiement',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 29),
                  ),
                ],
              ),
              const SizedBox(height: 38),

              // Adresse
              TextFormField(
                controller: _address,
                style: const TextStyle(fontSize: 16),
                decoration: _decoration('Adresse de livraison'),
                validator: (value) => (value == null || value.trim().length < 5)
                    ? 'Entrez une adresse valide'
                    : null,
              ),

              // Mode de paiement
              _option('Livraison à domicile', PaymentMethod.delivery),
              _option('Carte de crédit', PaymentMethod.card),
              const SizedBox(height: 22),

              // Numéro de carte
              TextFormField(
                controller: _cardNumber,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(16),
                ],
                style: const TextStyle(fontSize: 16),
                decoration: _decoration('Numéro de carte').copyWith(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 24,
                  ),
                ),
                validator: (value) {
                  if (!_payByCard) return null; // seulement si paiement par carte
                  return (value ?? '').length == 16
                      ? null
                      : 'Le numéro doit avoir 16 chiffres';
                },
              ),
              const SizedBox(height: 13),

              // Date d'expiration et CVC
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _expiry,
                      textAlign: TextAlign.center,
                      inputFormatters: [LengthLimitingTextInputFormatter(5)],
                      style: const TextStyle(fontSize: 16),
                      decoration: _decoration('MM/AA', radius: 22),
                      validator: (value) {
                        if (!_payByCard) return null;
                        final ok = RegExp(r'^(0[1-9]|1[0-2])/\d{2}$')
                            .hasMatch((value ?? '').trim());
                        return ok ? null : 'Format MM/AA';
                      },
                    ),
                  ),
                  const SizedBox(width: 60),
                  Expanded(
                    child: TextFormField(
                      controller: _cvc,
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(3),
                      ],
                      style: const TextStyle(fontSize: 16),
                      decoration: _decoration('CVC', radius: 22),
                      validator: (value) {
                        if (!_payByCard) return null;
                        return (value ?? '').length == 3 ? null : '3 chiffres';
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 42),

              // Confirmer
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: ElevatedButton(
                  onPressed: _confirm,
                  child: const Text('Confirmer'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
