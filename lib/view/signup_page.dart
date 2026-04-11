import 'package:flutter/material.dart';
import '../servicii/auth_service.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  // Am separat numele în Prenume și Nume de Familie pentru a corespunde cu DB
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  
  final AuthService _authService = AuthService();

  void _handleSignUp() async {
    // Validare de bază
    if (_firstNameController.text.isEmpty || 
        _lastNameController.text.isEmpty ||
        _emailController.text.isEmpty || 
        _passwordController.text.isEmpty) {
      _showSnackBar("Te rugăm să completezi toate câmpurile.");
      return;
    }

    try {
      // Trimitem ambele nume către serviciu
      // Notă: Va trebui să actualizezi și metoda signUp din auth_service.dart 
      // să accepte firstName și lastName.
      final response = await _authService.signUp(
        _emailController.text,
        _passwordController.text,
        _firstNameController.text,
        _lastNameController.text, // Trimitem și last name
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        _showSnackBar("Cont creat cu succes!");
        Navigator.pop(context);
      } else {
        _showSnackBar("Eroare: ${response.body}");
      }
    } catch (e) {
      _showSnackBar("Eroare de conexiune la server.");
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Creare Cont Nou")),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Câmp pentru Prenume
              TextField(
                controller: _firstNameController, 
                decoration: const InputDecoration(labelText: "Prenume (First Name)")
              ),
              const SizedBox(height: 10),
              // Câmp pentru Nume de Familie
              TextField(
                controller: _lastNameController, 
                decoration: const InputDecoration(labelText: "Nume de Familie (Last Name)")
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _emailController, 
                decoration: const InputDecoration(labelText: "Email")
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _passwordController, 
                decoration: const InputDecoration(labelText: "Parolă"), 
                obscureText: true
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: _handleSignUp,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50)
                ),
                child: const Text("Înregistrare"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}