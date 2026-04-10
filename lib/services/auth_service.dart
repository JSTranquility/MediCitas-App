import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../data/mock_data.dart';

class AuthService {
  static const String _userIdKey = 'user_id';
  static const String _sessionUserKey = 'session_user';
  static const String _registeredUsersKey = 'registered_users';
  static const String _userTokenKey = 'user_token';
  static const String _demoPassword = 'password';

  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  User? _currentUser;
  String? _lastError;

  User? get currentUser => _currentUser;
  String? get lastError => _lastError;

  Future<bool> login(String identifier, String password) async {
    _lastError = null;

    try {
      final normalizedIdentifier = _normalizeIdentifier(identifier);
      if (normalizedIdentifier.isEmpty || password.isEmpty) {
        _lastError = 'Completa tu usuario y contraseña';
        return false;
      }

      User? user;

      if (password == _demoPassword) {
        user = _findMockUser(normalizedIdentifier);
      }

      user ??= await _findRegisteredUser(normalizedIdentifier, password);

      if (user == null) {
        _lastError = 'Credenciales incorrectas';
        return false;
      }

      _currentUser = user;
      await _persistSession(user);

      return true;
    } catch (e) {
      _lastError = 'No se pudo iniciar sesión';
      return false;
    }
  }

  Future<bool> register({
    required String name,
    required String email,
    required String phone,
    required String cedula,
    required String password,
    UserRole role = UserRole.paciente,
  }) async {
    _lastError = null;

    try {
      final prefs = await SharedPreferences.getInstance();
      final storedUsers = _loadStoredUsers(prefs);
      final normalizedEmail = _normalizeIdentifier(email);
      final normalizedPhone = _normalizeIdentifier(phone);

      final emailExists =
          mockUsers.any(
            (user) => _normalizeIdentifier(user.email) == normalizedEmail,
          ) ||
          storedUsers.any(
            (account) =>
                _normalizeIdentifier(_readAccountField(account, 'email')) ==
                normalizedEmail,
          );

      final phoneExists =
          mockUsers.any(
            (user) => _normalizeIdentifier(user.phone) == normalizedPhone,
          ) ||
          storedUsers.any(
            (account) =>
                _normalizeIdentifier(_readAccountField(account, 'phone')) ==
                normalizedPhone,
          );

      if (emailExists) {
        _lastError = 'Ese correo ya está registrado';
        return false;
      }

      if (phoneExists) {
        _lastError = 'Ese teléfono ya está registrado';
        return false;
      }

      final newUser = User(
        id: 'user${DateTime.now().millisecondsSinceEpoch}',
        name: name,
        email: email,
        phone: phone,
        role: role,
        cedula: cedula,
      );

      _currentUser = newUser;

      storedUsers.add({'user': newUser.toJson(), 'password': password});

      await prefs.setString(_registeredUsersKey, jsonEncode(storedUsers));
      await _persistSession(newUser);

      return true;
    } catch (e) {
      _lastError = 'No se pudo completar el registro';
      return false;
    }
  }

  Future<void> logout() async {
    _currentUser = null;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userIdKey);
    await prefs.remove(_sessionUserKey);
    await _secureStorage.delete(key: _userTokenKey);
  }

  Future<bool> isLoggedIn() async {
    if (_currentUser != null) return true;

    final prefs = await SharedPreferences.getInstance();
    final storedSession = prefs.getString(_sessionUserKey);

    if (storedSession != null) {
      try {
        _currentUser = User.fromJson(
          jsonDecode(storedSession) as Map<String, dynamic>,
        );
        return true;
      } catch (_) {
        await prefs.remove(_sessionUserKey);
      }
    }

    final userId = prefs.getString(_userIdKey);
    final token = await _secureStorage.read(key: _userTokenKey);

    if (userId != null && token != null) {
      for (final user in mockUsers) {
        if (user.id == userId) {
          _currentUser = user;
          await prefs.setString(_sessionUserKey, jsonEncode(user.toJson()));
          return true;
        }
      }
    }

    return false;
  }

  User? _findMockUser(String normalizedIdentifier) {
    for (final user in mockUsers) {
      if (_matchesIdentifier(user, normalizedIdentifier)) {
        return user;
      }
    }

    return null;
  }

  Future<User?> _findRegisteredUser(
    String normalizedIdentifier,
    String password,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final storedUsers = _loadStoredUsers(prefs);

    for (final account in storedUsers) {
      final user = _userFromStoredAccount(account);
      if (user == null) {
        continue;
      }

      final storedPassword = account['password'];
      if (storedPassword != password) {
        continue;
      }

      if (_matchesIdentifier(user, normalizedIdentifier)) {
        return user;
      }
    }

    return null;
  }

  Future<void> _persistSession(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userIdKey, user.id);
    await prefs.setString(_sessionUserKey, jsonEncode(user.toJson()));
    await _secureStorage.write(
      key: _userTokenKey,
      value: 'demo_token_${user.id}',
    );
  }

  List<Map<String, dynamic>> _loadStoredUsers(SharedPreferences prefs) {
    final rawAccounts = prefs.getString(_registeredUsersKey);
    if (rawAccounts == null || rawAccounts.isEmpty) {
      return [];
    }

    try {
      final decoded = jsonDecode(rawAccounts);
      if (decoded is! List) {
        return [];
      }

      return decoded.whereType<Map>().map((account) {
        return account.map((key, value) => MapEntry(key.toString(), value));
      }).toList();
    } catch (_) {
      return [];
    }
  }

  User? _userFromStoredAccount(Map<String, dynamic> account) {
    final rawUser = account['user'];
    if (rawUser is! Map) {
      return null;
    }

    return User.fromJson(
      rawUser.map((key, value) => MapEntry(key.toString(), value)),
    );
  }

  String _readAccountField(Map<String, dynamic> account, String field) {
    final user = account['user'];
    if (user is! Map) {
      return '';
    }

    final value = user[field];
    return value is String ? value : '';
  }

  bool _matchesIdentifier(User user, String normalizedIdentifier) {
    return _normalizeIdentifier(user.email) == normalizedIdentifier ||
        _normalizeIdentifier(user.phone) == normalizedIdentifier;
  }

  String _normalizeIdentifier(String value) {
    return value
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'\s+'), '')
        .replaceAll('-', '');
  }
}
