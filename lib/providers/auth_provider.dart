import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';
import '../models/user_model.dart';

class JagooAuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  UserModel? _userModel;
  bool _isLoading = true;
  String? _error;

  UserModel? get user => _userModel;
  bool get isLoading => _isLoading;
  String? get error => _error;

  JagooAuthProvider() {
    _authService.authStateChanges.listen((User? firebaseUser) async {
      try {
        if (firebaseUser != null) {
          _userModel = await _authService.getCurrentUser()
              .timeout(const Duration(seconds: 5), onTimeout: () => null);
        } else {
          _userModel = null;
        }
      } catch (e) {
        debugPrint('Auth listener error: $e');
      } finally {
        _isLoading = false;
        notifyListeners();
      }
    });

    // Safety timeout to ensure loading screen doesn't stay forever
    Future.delayed(const Duration(seconds: 8), () {
      if (_isLoading) {
        _isLoading = false;
        notifyListeners();
      }
    });
  }

  Future<void> signIn(String email, String password) async {
    try {
      _error = null;
      _userModel = await _authService.signIn(email, password);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> signUp(String email, String password, String name) async {
    try {
      _error = null;
      _userModel = await _authService.signUp(email, password, name);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    await _authService.signOut();
    _userModel = null;
    notifyListeners();
  }
}