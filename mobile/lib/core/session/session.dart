import 'package:flutter/foundation.dart';

/// Oturum bilgisi. Şimdilik sahte: gerçek giriş (JWT, FR-04) bağlanınca
/// [signIn] API'den dönen kullanıcıyla çağrılacak.
class Session extends ChangeNotifier {
  bool _isLoggedIn = false;
  bool _isAdmin = false;

  bool get isLoggedIn => _isLoggedIn;
  bool get isAdmin => _isAdmin;

  void signIn({bool asAdmin = false}) {
    _isLoggedIn = true;
    _isAdmin = asAdmin;
    notifyListeners();
  }

  void signOut() {
    _isLoggedIn = false;
    _isAdmin = false;
    notifyListeners();
  }
}
