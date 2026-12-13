import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../widgets/auth_background.dart';
import '../widgets/social_button.dart';
import 'onboarding_screen.dart';

/// Écran d'inscription : formulaire validé qui crée un compte.
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  static const _errorColor = Color(0xFF5A0F0F);

  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _name = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _name.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  /// Style commun des champs.
  InputDecoration _decoration(String hint) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: const BorderSide(color: Color(0xFF9E9D9D)),
    );
    final errorBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: const BorderSide(color: _errorColor),
    );
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 14,
        color: Color(0xFF818181),
      ),
      filled: true,
      fillColor: Colors.white,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      enabledBorder: border,
      focusedBorder: border,
      errorBorder: errorBorder,
      focusedErrorBorder: errorBorder,
      errorStyle: const TextStyle(
        color: _errorColor,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  /// Petit titre au-dessus d'un champ.
  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 10, bottom: 4),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 14,
          color: Color(0x9E000000),
        ),
      ),
    );
  }

  /// Valide le formulaire, crée le compte, puis ouvre l'accueil guidé.
  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    AuthService.instance.register(
      name: _name.text,
      email: _email.text,
      password: _password.text,
    );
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
              padding: const EdgeInsets.fromLTRB(30, 8, 30, 24),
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
                const Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: Text(
                    'Faites en sorte que votre espace\nressemble à un chez-vous.',
                    style: TextStyle(
                      fontFamily: 'Baskervville',
                      fontFamilyFallback: ['Georgia', 'serif'],
                      fontSize: 24,
                      color: Colors.black,
                      height: 1.2,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Center(
                  child: Text(
                    'Créez un compte pour commencer',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                  ),
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SocialButton(
                    label: "S'inscrire avec Google",
                    leading: const GoogleMark(),
                    onTap: () => showComingSoon(context),
                  ),
                ),
                const SizedBox(height: 8),
                const Center(
                  child: Text(
                    'où',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                  ),
                ),

                _label('E-mail'),
                TextFormField(
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: _decoration('exemple@gmail.com'),
                  validator: (value) {
                    final text = (value ?? '').trim();
                    final valid = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                        .hasMatch(text);
                    if (!valid) return 'Entrez un e-mail valide';
                    if (AuthService.instance.emailExists(text)) {
                      return 'Cet e-mail est déjà utilisé';
                    }
                    return null;
                  },
                ),

                _label('Nom'),
                TextFormField(
                  controller: _name,
                  decoration: _decoration('Votre nom'),
                  validator: (value) => (value ?? '').trim().length < 2
                      ? 'Entrez votre nom'
                      : null,
                ),

                _label('Mot de passe'),
                TextFormField(
                  controller: _password,
                  obscureText: true,
                  decoration: _decoration('••••••••'),
                  validator: (value) => (value ?? '').length < 6
                      ? '6 caractères minimum'
                      : null,
                ),

                _label('Confirmez le mot de passe'),
                TextFormField(
                  controller: _confirm,
                  obscureText: true,
                  decoration: _decoration('••••••••'),
                  validator: (value) => value != _password.text
                      ? 'Les mots de passe ne correspondent pas'
                      : null,
                ),
                const SizedBox(height: 24),

                Center(
                  child: SizedBox(
                    width: 235,
                    child: ElevatedButton(
                      onPressed: _submit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                      ),
                      child: const Text("S'inscrire"),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                const Center(
                  child: Text.rich(
                    TextSpan(
                      style: TextStyle(
                        fontSize: 10,
                        color: Color(0xFF3C4043),
                        fontWeight: FontWeight.w500,
                      ),
                      children: [
                        TextSpan(text: 'En vous inscrivant, vous acceptez nos '),
                        TextSpan(
                          text: 'conditions',
                          style: TextStyle(color: Color(0xFF0066CC)),
                        ),
                        TextSpan(
                          text: ',\nnotre politique de données et notre '
                              'politique relative aux cookies.',
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 14),

                // Retour à la connexion
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Center(
                    child: Text.rich(
                      TextSpan(
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        children: [
                          TextSpan(text: 'Vous avez un compte ? '),
                          TextSpan(
                            text: 'Connectez-vous',
                            style: TextStyle(color: Color(0xFF0066CC)),
                          ),
                        ],
                      ),
                    ),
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
