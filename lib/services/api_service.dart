import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:8080';

  static Future<String> register(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      body: 'email=$email&password=$password',
    );

    if (response.statusCode == 200) return 'Registered';
    return 'Error';
  }

  static Future<String> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      body: 'email=$email&password=$password',
    );

    if (response.statusCode == 200) return 'Login success';
    return 'Login failed';
  }
}