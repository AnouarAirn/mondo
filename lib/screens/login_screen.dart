import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../widgets/auth_background.dart';
import '../widgets/social_button.dart';
import 'onboarding_screen.dart';
import 'signup_screen.dart';

/// Écran de connexion : identifiant + mot de passe.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  static const _errorColor = Color(0xFF5A0F0F);

  final _formKey = GlobalKey<FormState>();
  final _identifier = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _identifier.dispose();
    _password.dispose();
    super.dispose();
  }

  InputDecoration _decoration(String hint, {Widget? prefix}) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(40),
      borderSide: BorderSide.none,
    );

    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 13,
        color: Color(0x9E000000),
      ),
      prefixIcon: prefix,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 17),
      enabledBorder: border,
      focusedBorder: border,
      errorBorder: border,
      focusedErrorBorder: border,
      errorStyle: const TextStyle(
        color: _errorColor,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final ok = AuthService.instance.login(_identifier.text, _password.text);

    if (!ok) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(content: Text('Identifiants incorrects')),
        );
      return;
    }

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const OnboardingScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AuthBackground(
        child: SafeArea(
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 8, 40, 24),
              children: [
                Center(
                  child: Image.asset(
                    'assets/images/logo_blanc_complet.png',
                    width: 298,
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) => const Text(
                      'MONDO',
                      style: TextStyle(fontSize: 40, color: Colors.white),
                    ),
                  ),
                ),

                const SizedBox(height: 50),

                TextFormField(
                  controller: _identifier,
                  style: const TextStyle(fontSize: 14),
                  decoration: _decoration(
                    "numéro de téléphone, nom d'utilisateur ou e-mail",
                  ),
                  validator: (value) => (value ?? '').trim().isEmpty
                      ? 'Entrez votre identifiant'
                      : null,
                ),

                const SizedBox(height: 20),

                TextFormField(
                  controller: _password,
                  obscureText: true,
                  style: const TextStyle(fontSize: 14),
                  decoration: _decoration(
                    'Mot de passe',
                    prefix: const Icon(
                      Icons.lock_outline,
                      size: 20,
                      color: Colors.black54,
                    ),
                  ),
                  validator: (value) => (value ?? '').isEmpty
                      ? 'Entrez votre mot de passe'
                      : null,
                ),

                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () => showComingSoon(context),
                    child: const Padding(
                      padding: EdgeInsets.only(top: 8, right: 8),
                      child: Text(
                        'Mot de passe oublié?',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF020E0F),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 36),

                Center(
                  child: SizedBox(
                    width: 235,
                    child: ElevatedButton(
                      onPressed: _submit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                      ),
                      child: const Text('se connecter'),
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SignupScreen()),
                  ),
                  child: const Center(
                    child: Text.rich(
                      TextSpan(
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        children: [
                          TextSpan(text: "Vous n'avez pas de compte ? "),
                          TextSpan(
                            text: 'Inscrivez-vous',
                            style: TextStyle(color: Color(0xFF0066CC)),
                          ),
                          TextSpan(text: '.'),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                Row(
                  children: const [
                    SizedBox(width: 91, child: Divider(color: Colors.black)),
                    Expanded(
                      child: Text(
                        'où connectez-vous\navec',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    SizedBox(width: 91, child: Divider(color: Colors.black)),
                  ],
                ),

                const SizedBox(height: 16),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Column(
                    children: [
                      SocialButton(
                        label: 'Se connecter avec Google',
                        leading: const GoogleMark(),
                        onTap: () => showComingSoon(context),
                      ),
                      const SizedBox(height: 12),
                      SocialButton(
                        label: 'Se connecter avec Apple',
                        dark: true,
                        leading: const Icon(Icons.apple, color: Colors.white),
                        onTap: () => showComingSoon(context),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
