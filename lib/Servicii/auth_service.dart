import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  // Folosește 10.0.2.2 pentru emulator Android. Schimbă cu IP-ul tău pentru telefon real.
  static const String baseUrl = "http://localhost:8081/api/auth";

  // Metodă pentru Login
  Future<http.Response> logIn(String email, String password) async {
    final url = Uri.parse('$baseUrl/login');
    
    return await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );
  }

  // Metodă pentru SignUp - ACUM CU 4 ARGUMENTE
  Future<http.Response> signUp(String email, String password, String firstName, String lastName) async {
    final url = Uri.parse('$baseUrl/signup');
    
    return await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email,
        'password': password,
        'firstName': firstName, // Trebuie să fie identic cu variabila din User.java
        'lastName': lastName,   // Trebuie să fie identic cu variabila din User.java
        'provider': 'local',
        'isActive': true,
      }),
    );
  }
}