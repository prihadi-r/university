import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/student.dart';
import '../models/class_model.dart';
import '../models/task_model.dart';
import '../models/tuition_model.dart';
import '../models/news_model.dart';

class ApiService {
  static const String baseUrl = 'https://your-odoo-server.com';
  static String? _apiKey;

  static Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    if (_apiKey != null) 'X-API-Key': _apiKey!,
  };

  static Future<void> saveApiKey(String key) async {
    _apiKey = key;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('api_key', key);
  }

  static Future<void> loadApiKey() async {
    final prefs = await SharedPreferences.getInstance();
    _apiKey = prefs.getString('api_key');
  }

  static Future<Map<String, dynamic>> login(
    String db, String username, String password) async {
    
    final response = await http.post(
      Uri.parse('$baseUrl/api/login'),
      body: json.encode({
        'db': db,
        'login': username,
        'password': password,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('Login failed');
    }

    return json.decode(response.body);
  }

  static Future<Student> getStudentProfile() async {
    await loadApiKey();
    if (_apiKey == null) throw Exception('Not authenticated');

    final response = await http.get(
      Uri.parse('$baseUrl/api/student/profile'),
      headers: _headers,
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load profile');
    }

    return Student.fromJson(json.decode(response.body));
  }

  static Future<List<UniversityClass>> getClasses() async {
    await loadApiKey();
    if (_apiKey == null) throw Exception('Not authenticated');

    final response = await http.get(
      Uri.parse('$baseUrl/api/classes'),
      headers: _headers,
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load classes');
    }

    final data = json.decode(response.body);
    return (data['classes'] as List)
        .map((e) => UniversityClass.fromJson(e))
        .toList();
  }

  static Future<List<Task>> getAssignments() async {
    await loadApiKey();
    if (_apiKey == null) throw Exception('Not authenticated');

    final response = await http.get(
      Uri.parse('$baseUrl/api/assignments'),
      headers: _headers,
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load assignments');
    }

    final data = json.decode(response.body);
    return (data['assignments'] as List)
        .map((e) => Task.fromJson(e))
        .toList();
  }

  static Future<Map<String, List<TuitionRecord>>> getTuitionRecords() async {
    await loadApiKey();
    if (_apiKey == null) throw Exception('Not authenticated');

    final response = await http.get(
      Uri.parse('$baseUrl/api/tuition'),
      headers: _headers,
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load tuition records');
    }

    final data = json.decode(response.body);
    return {
      'paid': (data['paid'] as List)
          .map((e) => TuitionRecord.fromJson(e, true))
          .toList(),
      'unpaid': (data['unpaid'] as List)
          .map((e) => TuitionRecord.fromJson(e, false))
          .toList(),
    };
  }

  static Future<List<News>> getNews() async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/news'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load news');
    }

    final data = json.decode(response.body);
    return (data['news'] as List)
        .map((e) => News.fromJson(e))
        .toList();
  }

  static Future<void> uploadAssignmentFile(String assignmentId, String filePath) async {
    await loadApiKey();
    if (_apiKey == null) throw Exception('Not authenticated');

    final request = http.MultipartRequest(
      'POST',
      Uri.parse('$baseUrl/api/upload/assignment'),
    );
    
    request.headers.addAll(_headers);
    request.fields['assignment_id'] = assignmentId;
    request.files.add(await http.MultipartFile.fromPath('file', filePath));

    final response = await request.send();
    
    if (response.statusCode != 200) {
      throw Exception('File upload failed');
    }
  }

  static Future<void> logout() async {
    _apiKey = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('api_key');
  }
}