import 'package:flutter/foundation.dart';

import '../models/app_user.dart';

/// Gère les comptes (en mémoire) : inscription, connexion, déconnexion.
class AuthService extends ChangeNotifier {
  AuthService._();
  static final AuthService instance = AuthService._();

  // Un compte de démonstration existe déjà.
  final List<AppUser> _users = [
    const AppUser(name: 'Démo', email: 'demo@mondo.ca', password: 'Mondo123'),
  ];
  AppUser? _currentUser;

  AppUser? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  bool emailExists(String email) =>
      _users.any((u) => u.email.toLowerCase() == email.trim().toLowerCase());

  /// Crée un compte et connecte l'utilisateur.
  void register({
    required String name,
    required String email,
    required String password,
  }) {
    final user = AppUser(
      name: name.trim(),
      email: email.trim(),
      password: password,
    );
    _users.add(user);
    _currentUser = user;
    notifyListeners();
  }

  /// Connecte avec un courriel ou un nom + mot de passe.
  /// Retourne true si les identifiants sont corrects.
  bool login(String identifier, String password) {
    final id = identifier.trim().toLowerCase();
    for (final user in _users) {
      final matches =
          user.email.toLowerCase() == id || user.name.toLowerCase() == id;
      if (matches && user.password == password) {
        _currentUser = user;
        notifyListeners();
        return true;
      }
    }
    return false;
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}
