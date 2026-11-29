import 'package:flutter/material.dart';
import '../repositories/auth_repository.dart';

class AuthViewModel extends ChangeNotifier {
  AuthViewModel({AuthRepository? authRepository})
      : _authRepository = authRepository ?? AuthRepository();

  final AuthRepository _authRepository;

  bool _isLogin = true;
  bool _obscurePassword = true;
  bool _isLoading = false;
  String? _errorMessage;
  bool _verificationEmailSent = false;

  bool get isLogin => _isLogin;
  bool get obscurePassword => _obscurePassword;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  /// true si el último registro envió el correo de confirmación.
  bool get verificationEmailSent => _verificationEmailSent;

  void toggleAuthMode(bool isLoginMode) {
    if (_isLogin != isLoginMode) {
      _isLogin = isLoginMode;
      _errorMessage = null;
      notifyListeners();
    }
  }

  void togglePasswordVisibility() {
    _obscurePassword = !_obscurePassword;
    notifyListeners();
  }

  /// Formato de correo: algo@dominio.algo, de cualquier proveedor.
  static final RegExp _emailRegExp = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');

  /// Al registrarse exige formato válido; al entrar basta con que tenga @.
  String? validateEmail(String? value) {
    final email = (value ?? '').trim().toLowerCase();
    if (email.isEmpty) return 'Ingresa tu correo';
    if (_isLogin) {
      return email.contains('@') ? null : 'Correo no válido';
    }
    if (!_emailRegExp.hasMatch(email)) {
      return 'Escribe un correo válido (ejemplo: nombre@correo.com)';
    }
    return null;
  }

  // Autenticación con Firebase Auth (retorna true si tuvo éxito).
  // Si hay error, queda disponible en [errorMessage].
  // En el registro no entra a la app: envía el correo y vuelve al login.
  Future<bool> authenticate({
    required String email,
    required String password,
    String? name,
  }) {
    _verificationEmailSent = false;
    return _run(() async {
      if (_isLogin) {
        await _authRepository.signIn(email: email, password: password);
      } else {
        await _authRepository.register(
          name: name ?? '',
          email: email,
          password: password,
        );
        _verificationEmailSent = true;
        _isLogin = true;
      }
    });
  }

  // Envía el correo de recuperación de contraseña
  Future<bool> sendPasswordReset(String email) {
    return _run(() => _authRepository.sendPasswordReset(email));
  }

  Future<void> logout() => _authRepository.signOut();

  Future<bool> _run(Future<void> Function() action) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      await action();
      return true;
    } catch (e) {
      _errorMessage = AuthRepository.messageFor(e);
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
