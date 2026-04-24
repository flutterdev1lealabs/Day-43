import 'dart:convert';
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'package:day43/model/user_model.dart';

class AuthController extends ChangeNotifier {
  final AuthService _authService = AuthService();
  
  bool isLoading = false;
  String? errorMessage;
  UserModel? currentUser;

  Future<void> handleLogin(String user, String pass) async {
    isLoading = true;
    errorMessage = null; // Clear previous errors
    notifyListeners();

    try {
      // 5. Call the service and wait for response
      final response = await _authService.login(user, pass);

      // 6. Handle HTTP Status Codes
      if (response.statusCode == 200) {
        // SUCCESS: Parse token into our Model
        final data = jsonDecode(response.body);
        currentUser = UserModel.fromJson(data, user);
        print("Login Successful! Token: ${currentUser!.token}");
      } else if (response.statusCode == 401) {
        // UNAUTHORIZED: Wrong credentials
        errorMessage = "Invalid username or password.";
      } else {
        errorMessage = "Server error: ${response.statusCode}";
      }
    } catch (e) {
      errorMessage = "Connection failed. Is the server running?";
    }

    isLoading = false;
    notifyListeners(); // Refresh UI to show error or success
  }
}