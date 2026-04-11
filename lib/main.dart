import 'package:flutter/material.dart';
import 'view/signup_page.dart';
import 'package:flutter_application_1/view/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Study',
      debugShowCheckedModeBanner: false, // Scoate eticheta de debug
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const WelcomePage(),
    );
  }
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Iconiță pentru aspect vizual
            const Icon(
              Icons.school_rounded,
              size: 100,
              color: Colors.deepPurple,
            ),
            const SizedBox(height: 20),
            // Titlul aplicației
            const Text(
              'Smart Study',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const Text(
              'Învață mai inteligent, nu mai mult.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 50),
            
            // Butonul de Login
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Autentificare (Login)', style: TextStyle(fontSize: 18)),
              ),
            ),
            
            const SizedBox(height: 15),
            
            // Butonul de Signup
            SizedBox(
              width: double.infinity,
              height: 55,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SignUpPage()),
                );
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.deepPurple, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Cont Nou (Sign Up)', style: TextStyle(fontSize: 18, color: Colors.deepPurple)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}