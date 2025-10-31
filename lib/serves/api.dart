import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://192.168.31.195:5000/api/auth";

  static Future<http.Response> signup({
    required String name,
    required String email,
    required String password,
    required String gender,
    required String dateOfBirth,
  }) async {
    final url = Uri.parse('$baseUrl/signup');
    final body = jsonEncode({
      "name": name,
      "email": email,
      "password": password,
      "gender": gender,
      "date_of_birth": dateOfBirth,
    });

    return await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: body,
    );
  }
}