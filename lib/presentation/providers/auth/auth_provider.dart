import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/constants/storage_keys.dart';
import '../../../core/utils/logger.dart';
import '../../../data/services/database/supabase_service.dart';
import 'package:get_it/get_it.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  bool _isLoading = false;
  String? _userToken;
  String? _userId;
  String? _userEmail;
  String? _userName;
  String? _userRole;
  String? _errorMessage;

  // Getters
  bool get isLoggedIn => _isLoggedIn;
  bool get isLoading => _isLoading;
  String? get userToken => _userToken;
  String? get userId => _userId;
  String? get userEmail => _userEmail;
  String? get userName => _userName;
  String? get userRole => _userRole;
  String? get errorMessage => _errorMessage;

  // Initialize auth state
  Future<void> initialize() async {
    _setLoading(true);

    try {
      final prefs = await SharedPreferences.getInstance();
      _userToken = prefs.getString(StorageKeys.accessToken);
      _userId = prefs.getString(StorageKeys.currentUser);
      _userEmail = prefs.getString(StorageKeys.userProfile);
      _userName = prefs.getString(StorageKeys.userProfile);
      _userRole = prefs.getString(StorageKeys.userRole);

      _isLoggedIn = _userToken != null && _userToken!.isNotEmpty;

      Logger.instance.auth('Auth initialized: isLoggedIn=$_isLoggedIn');
    } catch (e) {
      Logger.instance.error('Failed to initialize auth', e);
      _setError('Failed to initialize authentication');
    } finally {
      _setLoading(false);
    }
  }

  // Login
  Future<bool> login(String email, String password) async {
    _setLoading(true);
    _clearError();

    try {
      Logger.instance.auth('Attempting login for: $email');

      // Use real Supabase authentication
      final supabaseService = GetIt.instance<SupabaseService>();
      final response = await supabaseService.signIn(
        email: email,
        password: password,
      );

      if (response.user != null) {
        _userToken = response.session?.accessToken;
        _userId = response.user!.id;
        _userEmail = response.user!.email ?? email;
        _userName = response.user!.userMetadata?['name'] ?? 'User';
        _userRole = response.user!.userMetadata?['role'] ?? 'pharmacist';
        _isLoggedIn = true;

        // Save to storage
        await _saveAuthData();

        Logger.instance.auth('Login successful for: $email');
        notifyListeners();
        return true;
      } else {
        _setError('Invalid email or password');
        return false;
      }
    } catch (e) {
      Logger.instance.error('Login failed', e);
      _setError('Login failed. Please try again.');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Logout
  Future<void> logout() async {
    _setLoading(true);

    try {
      Logger.instance.auth('Logging out user: $_userEmail');

      // Use real Supabase signOut
      final supabaseService = GetIt.instance<SupabaseService>();
      await supabaseService.signOut();

      // Clear local data
      await _clearAuthData();

      _isLoggedIn = false;
      _userToken = null;
      _userId = null;
      _userEmail = null;
      _userName = null;
      _userRole = null;
      _clearError();

      Logger.instance.auth('Logout successful');
      notifyListeners();
    } catch (e) {
      Logger.instance.error('Logout failed', e);
      _setError('Logout failed. Please try again.');
    } finally {
      _setLoading(false);
    }
  }

  // Register
  Future<bool> register(
    String email,
    String password,
    String name,
    String role,
  ) async {
    _setLoading(true);
    _clearError();

    try {
      Logger.instance.auth('Attempting registration for: $email');

      // Use real Supabase authentication
      final supabaseService = GetIt.instance<SupabaseService>();
      final response = await supabaseService.signUp(
        email: email,
        password: password,
        data: {'name': name, 'role': role},
      );

      if (response.user != null) {
        _userToken = response.session?.accessToken;
        _userId = response.user!.id;
        _userEmail = response.user!.email ?? email;
        _userName = name;
        _userRole = role;
        _isLoggedIn = true;

        // Save to storage
        await _saveAuthData();

        Logger.instance.auth('Registration successful for: $email');
        notifyListeners();
        return true;
      } else {
        _setError('Please fill in all required fields');
        return false;
      }
    } catch (e) {
      Logger.instance.error('Registration failed', e);
      _setError('Registration failed. Please try again.');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Forgot password
  Future<bool> forgotPassword(String email) async {
    _setLoading(true);
    _clearError();

    try {
      Logger.instance.auth('Password reset requested for: $email');

      // Use real Supabase password reset
      final supabaseService = GetIt.instance<SupabaseService>();
      await supabaseService.resetPassword(email);

      Logger.instance.auth('Password reset email sent to: $email');
      return true;
    } catch (e) {
      Logger.instance.error('Forgot password failed', e);
      _setError('Failed to send password reset email. Please try again.');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Refresh token
  Future<bool> refreshToken() async {
    try {
      Logger.instance.auth('Refreshing token');

      // Use real Supabase token refresh
      final supabaseService = GetIt.instance<SupabaseService>();
      final response = await supabaseService.client.auth.refreshSession();

      if (response.session != null) {
        _userToken = response.session!.accessToken;
        await _saveAuthData();
        Logger.instance.auth('Token refreshed successfully');
        return true;
      }

      return false;
    } catch (e) {
      Logger.instance.error('Token refresh failed', e);
      return false;
    }
  }

  // Check if user has specific role
  bool hasRole(String role) {
    return _userRole == role;
  }

  // Check if user has any of the specified roles
  bool hasAnyRole(List<String> roles) {
    return _userRole != null && roles.contains(_userRole);
  }

  // Get user display name
  String get userDisplayName {
    return _userName ?? _userEmail ?? 'Unknown User';
  }

  // Get user initials
  String get userInitials {
    if (_userName != null && _userName!.isNotEmpty) {
      final names = _userName!.split(' ');
      if (names.length >= 2) {
        return '${names[0][0]}${names[1][0]}'.toUpperCase();
      }
      return names[0][0].toUpperCase();
    }
    if (_userEmail != null && _userEmail!.isNotEmpty) {
      return _userEmail![0].toUpperCase();
    }
    return 'U';
  }

  // Save auth data to storage
  Future<void> _saveAuthData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(StorageKeys.accessToken, _userToken ?? '');
      await prefs.setString(StorageKeys.currentUser, _userId ?? '');
      await prefs.setString(StorageKeys.userProfile, _userEmail ?? '');
      await prefs.setString(StorageKeys.userRole, _userRole ?? '');
    } catch (e) {
      Logger.instance.error('Failed to save auth data', e);
    }
  }

  // Clear auth data from storage
  Future<void> _clearAuthData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(StorageKeys.accessToken);
      await prefs.remove(StorageKeys.currentUser);
      await prefs.remove(StorageKeys.userProfile);
      await prefs.remove(StorageKeys.userRole);
    } catch (e) {
      Logger.instance.error('Failed to clear auth data', e);
    }
  }

  // Set loading state
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  // Set error message
  void _setError(String error) {
    _errorMessage = error;
    notifyListeners();
  }

  // Clear error message
  void _clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  // Clear error manually
  void clearError() {
    _clearError();
  }
}
