import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/login_model.dart';

class AuthService {
  // 10.0.2.2 works on the Android emulator only.
  // On a physical device use your computer's LAN IP, e.g. http://192.168.1.5:3000/api
  static const String baseUrl = 'http://10.0.2.2:3000/api';

  Future<Map<String, dynamic>> login(LoginModel model) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/login'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(model.toJson()),
          )
          .timeout(const Duration(seconds: 15));

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return {'success': true, 'data': data};
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Invalid credentials',
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Network error: $e'};
    }
  }

  /// Test accounts:
  ///   admin / admin123, college1 / pass123,
  ///   coordinator1 / pass123, player1 / pass123
  Future<Map<String, dynamic>> mockLogin(LoginModel model) async {
    await Future.delayed(const Duration(seconds: 1));

    final accounts = <String, Map<String, dynamic>>{
      'admin': {
        'password': 'admin123',
        'data': {
          'login_id': 1,
          'username': 'admin',
          'role': 'ADMIN',
          'account_status': 'ACTIVE',
        },
      },
      'college1': {
        'password': 'pass123',
        'data': {
          'login_id': 2,
          'username': 'college1',
          'role': 'COLLEGE',
          'account_status': 'ACTIVE',
          'college_id': 101,
        },
      },
      'coordinator1': {
        'password': 'pass123',
        'data': {
          'login_id': 3,
          'username': 'coordinator1',
          'role': 'COORDINATOR',
          'account_status': 'ACTIVE',
          'college_id': 101,
        },
      },
      'player1': {
        'password': 'pass123',
        'data': {
          'login_id': 4,
          'username': 'player1',
          'role': 'PLAYER',
          'account_status': 'ACTIVE',
          'player_id': 201,
        },
      },
    };

    final account = accounts[model.username];
    if (account == null || account['password'] != model.password) {
      return {'success': false, 'message': 'Invalid username or password'};
    }

    final data = account['data'] as Map<String, dynamic>;
    if (model.role != null && data['role'] != model.role!.apiValue) {
      return {
        'success': false,
        'message': 'This account is not registered as ${model.role!.label}',
      };
    }

    return {'success': true, 'data': data};
  }

  /// Real API call (use when the backend is ready).
  Future<Map<String, dynamic>> registerCollege(
      Map<String, dynamic> body) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/colleges/register'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 15));

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return {'success': true, 'data': data};
      }
      return {
        'success': false,
        'message': data['message'] ?? 'Registration failed',
      };
    } catch (e) {
      return {'success': false, 'message': 'Network error: $e'};
    }
  }

  /// Test version. Mimics the UNIQUE rules of the COLLEGE / LOGIN tables.
  Future<Map<String, dynamic>> mockRegisterCollege(
      Map<String, dynamic> body) async {
    await Future.delayed(const Duration(seconds: 1));

    final code = body['college_code'].toString().trim().toUpperCase();
    final username = body['username'].toString().trim().toLowerCase();

    if (code == 'UOC001') {
      return {
        'success': false,
        'message': 'A college with this code is already registered',
      };
    }
    if (['admin', 'college1', 'coordinator1', 'player1'].contains(username)) {
      return {'success': false, 'message': 'This username is already taken'};
    }
    return {
      'success': true,
      'data': {'registration_status': 'PENDING'},
    };
  }
}