import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:io' show Platform;

class ApiService {
  static String get _baseUrl {
    if (kIsWeb) {
      // Browser sees backend as localhost
      return "http://localhost:4500/api/todo";
    } else if (Platform.isAndroid) {
      // Android emulator uses 10.0.2.2 to talk to host
      return "http://10.0.2.2:4500/api/todo";
    } else {
      // iOS simulator, desktop Flutter
      return "http://localhost:4500/api/todo";
    }
  }

  static Future<List<dynamic>> getTodos() async {
    final res = await http.get(Uri.parse("$_baseUrl/get"));
    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    } else {
      throw Exception("Failed to fetch todos");
    }
  }

  static Future<Map<String, dynamic>> addTodo(
    String title,
    String description,
  ) async {
    final res = await http.post(
      Uri.parse("$_baseUrl/add"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "title": title,
        "description": description,
        "status": "not done",
      }),
    );
    if (res.statusCode == 201) {
      return jsonDecode(res.body);
    } else {
      throw Exception("Failed to add todo");
    }
  }

  static Future<Map<String, dynamic>> toggleStatus(String title) async {
    final res = await http.patch(Uri.parse("$_baseUrl/check/$title"));
    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    } else {
      throw Exception("Failed to change status");
    }
  }

  static Future<void> deleteTodo(String title) async {
    final res = await http.delete(Uri.parse("$_baseUrl/delete/$title"));
    if (res.statusCode != 200) {
      throw Exception("Failed to delete todo");
    }
  }
}
