import 'dart:convert';
import 'package:http/http.dart' as http;

// ─────────────────────────────────────────────────────────────
// TOGGLE: flip to true to skip the backend entirely.
// In mock mode, any login works.  If the email contains "worker"
// the app lands on the worker shell, otherwise on the client shell.
// To revert the whole auth flow: change main.dart home back to
// RoleSelectionScreen() — no other files need touching.
// ─────────────────────────────────────────────────────────────
const bool kUseMockAuth = false;

// Android emulator → 10.0.2.2 (host machine)
// iOS simulator   → 127.0.0.1
// Physical device → your machine's LAN IP (e.g. http://192.168.x.x:8000)
const String _baseUrl = 'http://10.0.2.2:8000';

// ── Data classes ──────────────────────────────────────────────

class AuthResult {
  final bool success;
  final String? token;
  final String? role; // 'client' | 'worker'
  final String? name;
  final String? error;

  const AuthResult({
    required this.success,
    this.token,
    this.role,
    this.name,
    this.error,
  });
}

class SignupData {
  final String name;
  final String phone;
  final String email;
  final String password;
  final String location;
  final String role; // 'client' | 'worker'

  const SignupData({
    required this.name,
    required this.phone,
    required this.email,
    required this.password,
    required this.location,
    required this.role,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'phone': phone,
        'email': email,
        'password': password,
        'location': location,
        'role': role,
      };
}

// ── Auth service ──────────────────────────────────────────────

class AuthService {
  static Future<AuthResult> login(String email, String password) async {
    if (kUseMockAuth) return _mockLogin(email);

    try {
      final res = await http
          .post(
            Uri.parse('$_baseUrl/auth/login'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'email': email, 'password': password}),
          )
          .timeout(const Duration(seconds: 10));

      final body = jsonDecode(res.body) as Map<String, dynamic>;

      if (res.statusCode == 200) {
        return AuthResult(
          success: true,
          token: body['access_token'] as String,
          role: body['role'] as String,
          name: body['name'] as String,
        );
      } else {
        return AuthResult(
          success: false,
          error: body['detail'] as String? ?? 'Login failed',
        );
      }
    } catch (_) {
      return const AuthResult(
        success: false,
        error: 'Could not reach server. Check your connection.',
      );
    }
  }

  static Future<AuthResult> signup(SignupData data) async {
    if (kUseMockAuth) return _mockSignup(data);

    try {
      final res = await http
          .post(
            Uri.parse('$_baseUrl/auth/signup'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(data.toJson()),
          )
          .timeout(const Duration(seconds: 10));

      final body = jsonDecode(res.body) as Map<String, dynamic>;

      if (res.statusCode == 201) {
        return AuthResult(
          success: true,
          token: body['access_token'] as String,
          role: body['role'] as String,
          name: body['name'] as String,
        );
      } else {
        return AuthResult(
          success: false,
          error: body['detail'] as String? ?? 'Sign up failed',
        );
      }
    } catch (_) {
      return const AuthResult(
        success: false,
        error: 'Could not reach server. Check your connection.',
      );
    }
  }

  // ── Mock helpers ──
  static AuthResult _mockLogin(String email) {
    final role = email.toLowerCase().contains('worker') ? 'worker' : 'client';
    return AuthResult(
      success: true,
      token: 'mock_token',
      role: role,
      name: role == 'worker' ? 'Mock Worker' : 'Mock Client',
    );
  }

  static AuthResult _mockSignup(SignupData data) {
    return AuthResult(
      success: true,
      token: 'mock_token',
      role: data.role,
      name: data.name,
    );
  }
}
