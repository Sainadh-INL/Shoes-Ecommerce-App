import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  static const String _baseUrl = 'https://reqres.in/api';
  static const String _apiKey = 'free_user_3IDVTNpp9Isd5yhTR7PPGlFCOfz'; // paste your key

  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/login'),
      headers: {
        'Content-Type': 'application/json',
        'x-api-key': _apiKey, // required now
      },
      body: jsonEncode({'email': email, 'password': password}),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return {'success': true, 'token': data['token']};
    } else {
      return {'success': false, 'message': data['error'] ?? 'Login failed'};
    }
  }

  static Future<Map<String, dynamic>> register({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/register'),
      headers: {
        'Content-Type': 'application/json',
        'x-api-key': _apiKey,
      },
      body: jsonEncode({'email': email, 'password': password}),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return {'success': true, 'token': data['token']};
    } else {
      return {'success': false, 'message': data['error'] ?? 'Signup failed'};
    }
  }
}