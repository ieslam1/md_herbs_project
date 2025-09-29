import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _user;
  bool _isLoggedIn = false;
  bool _isLoading = false;
  String? _error;

  UserModel? get user => _user;
  bool get isLoggedIn => _isLoggedIn;
  bool get isLoading => _isLoading;
  String? get error => _error;

  AuthProvider() {
    _loadTokenFromStorage();
  }

  Future<void> _loadTokenFromStorage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('auth_token');
      if (token != null) {
        ApiService.setToken(token);
        await _loadUserProfile();
      }
    } catch (e) {
      print('Error loading token: $e');
    }
  }

  Future<void> _saveTokenToStorage(String token) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('auth_token', token);
    } catch (e) {
      print('Error saving token: $e');
    }
  }

  Future<void> _removeTokenFromStorage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('auth_token');
    } catch (e) {
      print('Error removing token: $e');
    }
  }

  Future<void> _loadUserProfile() async {
    try {
      _user = await ApiService.getProfile();
      _isLoggedIn = _user != null;
      notifyListeners();
    } catch (e) {
      print('Error loading user profile: $e');
      _isLoggedIn = false;
    }
  }

  Future<bool> login(String email, String password) async {
    _setLoading(true);
    _setError(null);

    try {
      final result = await ApiService.login(email, password);

      if (result['success']) {
        final userData = result['data']['user'];
        final token = result['data']['tokens']['accessToken'];

        _user = UserModel.fromJson(userData);
        _isLoggedIn = true;

        await _saveTokenToStorage(token);

        _setLoading(false);
        notifyListeners();
        return true;
      } else {
        _setError(result['message']);
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setError('Login failed: $e');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> register({
    required String fullName,
    required String email,
    required String phone,
    required String password,
    String role = 'client',
  }) async {
    _setLoading(true);
    _setError(null);

    try {
      final result = await ApiService.register(
        fullName: fullName,
        email: email,
        phone: phone,
        password: password,
        role: role,
      );

      _setLoading(false);

      if (result['success']) {
        return true;
      } else {
        _setError(result['message']);
        return false;
      }
    } catch (e) {
      _setError('Registration failed: $e');
      _setLoading(false);
      return false;
    }
  }

  Future<void> logout() async {
    _user = null;
    _isLoggedIn = false;
    ApiService.clearToken();
    await _removeTokenFromStorage();
    notifyListeners();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String? error) {
    _error = error;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Mock login for demo purposes
  Future<bool> mockLogin({required String email, bool isDoctor = false}) async {
    _setLoading(true);

    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 1));

    _user = UserModel(
      id: '1',
      fullName: isDoctor ? 'Dr. Sarah Johnson' : 'John Doe',
      email: email,
      phone: '+962 7 1234 5678',
      role: isDoctor ? 'doctor' : 'client',
      isVerified: true,
      isActive: true,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      specialty: isDoctor ? 'Herbal Medicine' : null,
      experienceYears: isDoctor ? 8 : null,
      credentials: isDoctor ? 'MD, Herbalist Certification' : null,
      consultationFee: isDoctor ? 50.0 : null,
      bio: isDoctor ? 'Specialized in traditional herbal medicine with 8 years of experience.' : null,
      approvalStatus: isDoctor ? 'approved' : null,
    );

    _isLoggedIn = true;
    _setLoading(false);
    notifyListeners();
    return true;
  }
}