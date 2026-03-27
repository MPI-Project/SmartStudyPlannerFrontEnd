import 'package:flutter/material.dart';
import 'Servicii/auth_service.dart'; // Importă serviciul creat de tine

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final AuthService _authService = AuthService();

  void _testConnection() async {
    try {
      final response = await _authService.logIn(
        _emailController.text, 
        _passwordController.text
      );

      if (response.statusCode == 200) {
        _showMessage("Succes! Conectat la DB. Răspuns: ${response.body}");
      } else {
        _showMessage("Eroare Backend (${response.statusCode}): ${response.body}");
      }
    } catch (e) {
      _showMessage("Nu s-a putut contacta serverul. Verifică dacă e pornit pe 8081.");
    }
  }

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Test Conexiune API")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: _emailController, decoration: const InputDecoration(labelText: "Email")),
            TextField(controller: _passwordController, decoration: const InputDecoration(labelText: "Parolă"), obscureText: true),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _testConnection, child: const Text("Trimite date în DB")),
          ],
        ),
      ),
    );
  }
}