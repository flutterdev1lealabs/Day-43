import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  // 1. THIS is where that URL goes! 
  // Make sure it ends with /api/login/ to match your Beeceptor path
  final String _loginUrl = "https://my-flutter-auth.free.beeceptor.com/api/login/";

  Future<http.Response> login(String username, String password) async {
    // This code sends the username/password to that URL above
    return await http.post(
      Uri.parse(_loginUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"username": username, "password": password}),
    );
  }
}