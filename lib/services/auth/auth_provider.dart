import 'package:flutter/material.dart';
import 'auth_service_interface.dart';
import 'mock_auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = MockAuthService();
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  AuthService get authService => _authService;

  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}
