import 'dart:convert';
import 'package:http/http.dart' as http;
import '../modele/subject_model.dart';

class SubjectService {
  // Folosește 10.0.2.2 pentru emulator Android
  static const String baseUrl = "http://localhost:8081/api/subjects";

  Future<bool> createSubject(int userId, Subject subject) async {
    final response = await http.post(
      Uri.parse('$baseUrl/user/$userId'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(subject.toJson()),
    );
    return response.statusCode == 200 || response.statusCode == 201;
  }

  Future<List<Subject>> getAllSubjects() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((item) => Subject.fromJson(item)).toList();
    } else {
      throw Exception("Eroare la încărcarea materiilor");
    }
  }

  Future<bool> deleteSubject(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));
    return response.statusCode == 200;
  }
}