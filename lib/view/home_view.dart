import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // Go back to login screen
              Navigator.pop(context);
            },
          )
        ],
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.celebration, size: 100, color: Colors.orange),
            SizedBox(height: 20),
            Text(
              "Greetings!", // Your requested message
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            Text("You have successfully logged in."),
          ],
        ),
      ),
    );
  }
}