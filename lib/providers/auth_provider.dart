import 'package:flutter/cupertino.dart';

import '../models/user_model/user_model.dart';
import '../repository/auth_repository.dart';

class AuthProvider extends ChangeNotifier {
  final AuthRepository repo;
  UserModel? user;
  bool loading = false;
  String? error;
  bool _isEmailValid = false;
  bool _isPasswordValid = false;
  bool get isFormValid => _isEmailValid && _isPasswordValid;
  String _resetEmail = '';
  bool _isResetValidEmail = false;
  String get resetEmail => _resetEmail;
  bool get isValidEmail => _isResetValidEmail;
  AuthProvider(this.repo);
  Future<bool> login(String email, String password) async {
    loading = true;
    error = null;
    notifyListeners();

    try {
      final u = await repo.login(email, password);

      if (u != null) {
        user = u;
        loading = false;
        notifyListeners();
        return true;
      } else {
        error = 'メールアドレスまたはパスワードが間違っています';
      }
    } on AccountSuspendedException {
      error =
          'あなたのアカウントは一時的に停止されています。ご不明な点がある場合は、hello@tomaru.com までお問い合わせください。';
    } catch (e) {
      error = 'ログインに失敗しました。もう一度お試しください。';
    }

    loading = false;
    notifyListeners();
    return false;
  }
  void updateEmail(String value) {
    _resetEmail = value;
    _isResetValidEmail = _validateEmail(value);
    notifyListeners();
  }

  bool _validateEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  void updateResetEmail(String value) {
    _isResetValidEmail = value.isNotEmpty && value.contains('@');
    notifyListeners();
  }

  void updatePassword(String value) {
    _isPasswordValid = value.isNotEmpty && value.length >= 6;
    notifyListeners();
  }

  Future<bool> resetPassword(String email) async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      final ok = await repo.resetPassword(email);
      loading = false;
      notifyListeners();
      return ok;
    } catch (e) {
      error = e.toString();
      loading = false;
      notifyListeners();
      return false;
    }
  }

  void logout() {
    user = null;
    notifyListeners();
  }
}
