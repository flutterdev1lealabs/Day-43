import 'package:flutter/material.dart';
import 'package:day43/controller/auth_controller.dart';
import 'home_view.dart'; // Import your new home screen

class LoginView extends StatelessWidget {
  final AuthController _authController = AuthController();
  final TextEditingController _userEdit = TextEditingController();
  final TextEditingController _passEdit = TextEditingController();

  LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Django Auth Login")),
      body: ListenableBuilder(
        listenable: _authController,
        builder: (context, child) {
          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                TextField(controller: _userEdit, decoration: const InputDecoration(labelText: "Username")),
                TextField(controller: _passEdit, decoration: const InputDecoration(labelText: "Password"), obscureText: true),
                const SizedBox(height: 20),

                if (_authController.errorMessage != null)
                  Text(_authController.errorMessage!, style: const TextStyle(color: Colors.red)),

                const SizedBox(height: 20),

                _authController.isLoading 
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: () async {
                        // 1. Wait for the login process to finish
                        await _authController.handleLogin(_userEdit.text, _passEdit.text);
                        
                        // 2. If login successful (currentUser exists), navigate!
                        if (_authController.currentUser != null && context.mounted) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => const HomeView()),
                          );
                        }
                      },
                      child: const Text("Login"),
                    ),
              ],
            ),
          );
        },
      ),
    );
  }
}